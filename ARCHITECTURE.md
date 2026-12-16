# Architecture

MVVM on top of the Observation framework (`@Observable`), iOS 18+, Swift 6.

```
┌──────────────┐   intent    ┌──────────────┐   async calls   ┌──────────────┐
│     View     │ ──────────▶ │  ViewModel   │ ──────────────▶ │   Services   │
│  (SwiftUI)   │ ◀────────── │ @Observable  │ ◀────────────── │ (protocols)  │
└──────────────┘   state     └──────────────┘    models       └──────────────┘
       │                                                              │
       │ navigation                                                   ▼
       ▼                                                     Networking / Persistence
   AppRouter
```

## Folder structure

```
App/
  MyApp.swift                 // @main, builds AppDependencies + AppRouter, injects them
  RootView.swift              // TabView + global sheets/covers (see ROUTING.md)
  AppDependencies.swift       // live + mock dependency containers
Core/
  Navigation/                 // AppRouter, Route, AppTab, SheetDestination, DeepLink
  Localization/               // L10n.swift
  Networking/                 // APIClient, Endpoint, NetworkError
  Persistence/
  DesignSystem/               // colors, typography, reusable components
  Extensions/
  Utilities/                  // LoadState, AppError, etc.
Features/
  Home/
    HomeView.swift
    HomeViewModel.swift
    Components/               // views used only by this feature
  ItemDetail/
  Settings/
Services/
  ItemService.swift           // protocol + Live implementation
  Mocks/                      // mock implementations for previews and tests
Models/                       // plain Sendable value types (struct/enum)
Resources/
  Localizable.xcstrings
  InfoPlist.xcstrings
  Assets.xcassets
Tests/
```

Rules:
- One feature = one folder. A feature never imports another feature's ViewModel. Shared UI goes into `DesignSystem/`, shared logic into `Services/`.
- One primary type per file, and the file is named after it.

## Layers

| Layer | Responsibility | May depend on |
|---|---|---|
| View | Layout, bindings, forwarding intents, calling `AppRouter` | ViewModel, DesignSystem, L10n, AppRouter |
| ViewModel | Screen state, user actions, calling services | Services (protocols), Models |
| Service | Business logic, data access | Networking, Persistence, Models |
| Model | Data | Nothing |

## ViewModel rules

- `@MainActor @Observable final class`
- Dependencies come in through `init` as protocols, never as singletons
- Expose state as `private(set) var`; change it only through methods
- Async work is `async` methods called from the view's `.task {}` (cancelled automatically when the view disappears)
- No navigation inside ViewModels: return a result or set state, and the View calls `AppRouter`
- Avoid `import SwiftUI` in ViewModels. Use `Foundation` + `Observation`

```swift
import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {
    private(set) var state: LoadState<[Item]> = .idle

    private let itemService: any ItemService

    init(itemService: any ItemService) {
        self.itemService = itemService
    }

    func load() async {
        state = .loading
        do {
            state = .loaded(try await itemService.fetchItems())
        } catch is CancellationError {
            // view disappeared, ignore
        } catch {
            state = .failed(AppError(error))
        }
    }
}
```

```swift
struct HomeView: View {
    @State private var viewModel: HomeViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .navigationTitle(Text(L10n.Home.title))
            .task { await viewModel.load() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .loaded(let items):
            List(items) { item in
                Button(item.name) { router.push(.itemDetail(id: item.id)) }
            }
        case .failed(let error):
            ErrorView(error: error) { Task { await viewModel.load() } }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(viewModel: HomeViewModel(itemService: MockItemService()))
    }
    .environment(AppRouter())
}
```

> `State(initialValue:)` keeps only the first instance, but the init expression runs again every time the parent re-renders. Keep ViewModel `init`s cheap (no work, no I/O).

## Shared state types

```swift
enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(AppError)
}
```

`AppError` is an enum that conforms to `LocalizedError`. Its `errorDescription` comes from `L10n`, so error messages are localized too. Map raw errors (URLError, DecodingError...) to `AppError` in the service or ViewModel and never show `error.localizedDescription` from the system directly.

## State & Observation

Only the Observation framework (`@Observable`) is used.

❌ Do not use: `ObservableObject`, `@Published`, `@StateObject`, `@ObservedObject`, `@EnvironmentObject`

### Where state lives

| What | How |
|---|---|
| ViewModel owned by a screen | `@State private var viewModel` (created in `RouteView`, see ROUTING.md) |
| Local, purely visual UI state (expanded, focused, animation flag) | `@State private var` in the View |
| Object received from a parent that the child needs to bind to | `@Bindable var viewModel` |
| Object received from a parent, read only | `let viewModel` |
| App-wide shared objects (`AppRouter`, `SessionStore`) | `.environment(object)` + `@Environment(Type.self)` |
| Dependencies (services) | `@Environment(\.dependencies)` |
| Small persisted user settings | `@AppStorage` |

A child view never wraps an object it received in `@State`. `@State` means "I own and create this".

### Bindings

```swift
// Owner: @State already gives bindings
struct EditProfileView: View {
    @State private var viewModel: EditProfileViewModel

    var body: some View {
        Form {
            TextField(text: $viewModel.name) { Text(L10n.Profile.name) }
            NameHint(viewModel: viewModel)
        }
    }
}

// Child: @Bindable when it needs bindings
struct NameHint: View {
    @Bindable var viewModel: EditProfileViewModel

    var body: some View {
        Toggle(isOn: $viewModel.isPublic) { Text(L10n.Profile.publicProfile) }
    }
}

// Environment object: local @Bindable inside body
@Environment(AppRouter.self) private var router
var body: some View {
    @Bindable var router = router
    // $router.sheet ...
}
```

### Derived state is computed

Don't store a value that can be computed from other state, because two variables that have to be kept in sync will drift apart.

```swift
@MainActor
@Observable
final class EditProfileViewModel {
    var name: String
    var isPublic: Bool
    private let original: Profile

    var hasChanges: Bool { name != original.name || isPublic != original.isPublic }
    var canSave: Bool { hasChanges && !name.trimmingCharacters(in: .whitespaces).isEmpty }
    // ...
}
```

Computed properties are tracked automatically, because Observation sees the stored properties they read.

### `@ObservationIgnored`

Use it for `var`s that must not trigger UI updates: running tasks, caches, debounce timers. (`let` properties are never tracked, so they need no annotation.)

```swift
@ObservationIgnored private var searchTask: Task<Void, Never>?
@ObservationIgnored private var cache: [Item.ID: Item] = [:]
```

### Shared state between screens

State used by several screens (logged-in user, cart, favorites) lives in one `@Observable` store, injected through the environment. ViewModels never keep their own copy of it.

```swift
@MainActor
@Observable
final class SessionStore {
    private(set) var currentUser: User?
    var isLoggedIn: Bool { currentUser != nil }

    func signIn(_ user: User) { currentUser = user }
    func signOut() { currentUser = nil }
}
```

When a ViewModel needs it, it receives the store through `init` (from `RouteView`), not by reading the environment.

### Performance

- A view re-renders only when a property it actually reads in `body` changes. Pass subviews only the values they need (`ItemRow(item: item)`), not the whole ViewModel
- Never create an `@Observable` object inside `body`
- Keep `body` free of work: no sorting, filtering or formatting of large collections. Do it in the ViewModel and store or compute the result there

## Dependency injection

One container, built in `MyApp`, passed through the environment. Features take what they need from it when they build their ViewModel (in the route destination, see ROUTING.md).

```swift
struct AppDependencies: Sendable {
    let itemService: any ItemService
    let userService: any UserService

    static let live = AppDependencies(
        itemService: LiveItemService(api: LiveAPIClient()),
        userService: LiveUserService()
    )

    static let mock = AppDependencies(
        itemService: MockItemService(),
        userService: MockUserService()
    )
}

extension EnvironmentValues {
    @Entry var dependencies: AppDependencies = .mock
}
```

```swift
@main
struct MyApp: App {
    @State private var router = AppRouter()
    private let dependencies = AppDependencies.live

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(router)
                .environment(\.dependencies, dependencies)
        }
    }
}
```

The default is `.mock`, so previews work without any setup and the live app always injects `.live` explicitly.

## Services

```swift
protocol ItemService: Sendable {
    func fetchItems() async throws -> [Item]
    func item(id: Item.ID) async throws -> Item
}
```

- Protocols are `Sendable`. Implementations are `struct`s (stateless) or `actor`s (when they hold mutable state such as a cache).
- Every service has a `Mock...` implementation in `Services/Mocks/`.

## Concurrency (Swift 6)

- Strict concurrency is `complete` and the build has zero warnings
- UI types (Views, ViewModels, AppRouter) are `@MainActor`
- Models are `Sendable` value types (`struct`/`enum`)
- Mutable shared state lives in an `actor`
- Start async work with `.task {}` in views, not `Task {}` in `init` or `onAppear`
- Use `Task {}` only for user actions (button taps), and handle `CancellationError`
- No `DispatchQueue`, `@unchecked Sendable` or `nonisolated(unsafe)` without a comment explaining why

## Networking (outline)

```swift
protocol APIClient: Sendable {
    func send<Response: Decodable & Sendable>(_ endpoint: Endpoint<Response>) async throws -> Response
}
```

`Endpoint<Response>` describes the path, method, query, body and response type. `LiveAPIClient` uses `URLSession` async APIs and a shared `JSONDecoder`.

## Persistence

To be decided per feature:
- Small user settings: `@AppStorage` / `UserDefaults`
- Structured local data: SwiftData (behind a service protocol, never used directly in views)
- Secrets and tokens: Keychain

## Testing

- Swift Testing (`@Test`, `#expect`) for ViewModels and services
- ViewModels are tested with mock services: call a method, then assert `state`
- UI tests only for critical flows
