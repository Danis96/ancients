# Routing

All navigation goes through one global `AppRouter` (`@MainActor @Observable`), injected at the root with `.environment(router)`.

It owns:
- the selected tab
- one navigation stack (`[Route]`) per tab, so every tab keeps its own history
- the currently presented sheet and full-screen cover

```
AppRouter
├── selectedTab: AppTab
├── stacks: [AppTab: NavigationState]   // each has path: [Route]
├── sheet: SheetDestination?
└── fullScreenCover: CoverDestination?
```

## Types

```swift
enum AppTab: String, CaseIterable, Identifiable, Hashable {
    case home, search, profile
    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .home: L10n.Tab.home
        case .search: L10n.Tab.search
        case .profile: L10n.Tab.profile
        }
    }

    var icon: String {
        switch self {
        case .home: "house"
        case .search: "magnifyingglass"
        case .profile: "person"
        }
    }
}

/// Push destinations. Pass IDs, not whole models.
enum Route: Hashable, Codable {
    case itemDetail(id: Item.ID)
    case settings
    case userProfile(userID: String)
}

enum SheetDestination: Identifiable, Hashable {
    case editProfile
    case share(url: URL)
    var id: Self { self }
}

enum CoverDestination: Identifiable, Hashable {
    case onboarding
    case camera
    var id: Self { self }
}
```

Routes carry IDs rather than models, so the destination loads fresh data, routes stay `Hashable`/`Codable`, and state restoration stays possible later.

## AppRouter

```swift
import Observation

@MainActor
@Observable
final class NavigationState {
    var path: [Route] = []
}

@MainActor
@Observable
final class AppRouter {
    var selectedTab: AppTab = .home
    var sheet: SheetDestination?
    var fullScreenCover: CoverDestination?

    @ObservationIgnored
    private let stacks: [AppTab: NavigationState]

    init() {
        var stacks: [AppTab: NavigationState] = [:]
        for tab in AppTab.allCases { stacks[tab] = NavigationState() }
        self.stacks = stacks
    }

    func stack(for tab: AppTab) -> NavigationState {
        guard let stack = stacks[tab] else { preconditionFailure("No stack for \(tab)") }
        return stack
    }

    private var current: NavigationState { stack(for: selectedTab) }

    // MARK: Stack
    func push(_ route: Route) { current.path.append(route) }
    func pop() { _ = current.path.popLast() }
    func popToRoot() { current.path.removeAll() }

    // MARK: Tabs
    func select(_ tab: AppTab) {
        if tab == selectedTab {
            popToRoot()          // tapping the active tab again pops to root
        } else {
            selectedTab = tab
        }
    }

    // MARK: Modals
    func present(_ sheet: SheetDestination) { self.sheet = sheet }
    func present(_ cover: CoverDestination) { fullScreenCover = cover }
    func dismissModal() {
        sheet = nil
        fullScreenCover = nil
    }

    // MARK: Deep links
    func handle(_ url: URL) {
        guard let link = DeepLink(url: url) else { return }
        dismissModal()
        selectedTab = link.tab
        stack(for: link.tab).path = link.routes
    }
}
```

## Root view

```swift
struct RootView: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        @Bindable var router = router

        TabView(selection: $router.selectedTab) {
            ForEach(AppTab.allCases) { tab in
                Tab(value: tab) {
                    TabStack(tab: tab)
                } label: {
                    Label { Text(tab.title) } icon: { Image(systemName: tab.icon) }
                }
            }
        }
        .sheet(item: $router.sheet) { SheetView(destination: $0) }
        .fullScreenCover(item: $router.fullScreenCover) { CoverView(destination: $0) }
        .onOpenURL { router.handle($0) }
    }
}

struct TabStack: View {
    let tab: AppTab
    @Environment(AppRouter.self) private var router

    var body: some View {
        @Bindable var stack = router.stack(for: tab)

        NavigationStack(path: $stack.path) {
            tab.rootView
                .navigationDestination(for: Route.self) { RouteView(route: $0) }
        }
    }
}
```

## Destination builders

This is the only place where routes become views and where ViewModels get their dependencies.

```swift
struct RouteView: View {
    let route: Route
    @Environment(\.dependencies) private var deps

    var body: some View {
        switch route {
        case .itemDetail(let id):
            ItemDetailView(viewModel: ItemDetailViewModel(id: id, itemService: deps.itemService))
        case .settings:
            SettingsView()
        case .userProfile(let userID):
            UserProfileView(viewModel: UserProfileViewModel(userID: userID, userService: deps.userService))
        }
    }
}

extension AppTab {
    @MainActor @ViewBuilder
    var rootView: some View {
        switch self {
        case .home: HomeRootView()
        case .search: SearchRootView()
        case .profile: ProfileRootView()
        }
    }
}
```

`SheetView` and `CoverView` follow the same pattern with `switch destination`.

## Usage in views

```swift
@Environment(AppRouter.self) private var router

Button(L10n.Common.settings) { router.push(.settings) }   // push
NavigationLink(value: Route.itemDetail(id: item.id)) { ItemRow(item: item) }  // also fine
Button(L10n.Profile.edit) { router.present(.editProfile) }  // sheet
```

## Deep links

Example scheme: `myapp://item/42`, `myapp://profile/settings`

```swift
struct DeepLink {
    let tab: AppTab
    let routes: [Route]

    init?(url: URL) {
        guard url.scheme == "myapp", let host = url.host() else { return nil }
        let parts = url.pathComponents.filter { $0 != "/" }

        switch (host, parts.first) {
        case ("item", let id?):
            tab = .home
            routes = [.itemDetail(id: id)]
        case ("profile", "settings"):
            tab = .profile
            routes = [.settings]
        case ("profile", nil):
            tab = .profile
            routes = []
        default:
            return nil
        }
    }
}
```

(Adjust `Item.ID` parsing to its real type.) Universal Links use the same `DeepLink` parser: only the host check changes.

## Rules

- ✅ `router.push(...)` or `NavigationLink(value:)`
- ❌ `NavigationLink(destination:)`, because it bypasses the router and its state
- ❌ Nested `NavigationStack`s. The only stacks are the ones in `TabStack`, plus one inside a sheet if the sheet itself needs navigation (that sheet keeps its own local path)
- ❌ Local `@State var showSheet` for app-level modals. Use `router.present(...)`. Purely local, throwaway UI (an alert, a confirmation dialog) can stay local
- ViewModels never touch the router. The View calls it after a ViewModel method returns
- New screen = add a `Route` case, then the `RouteView` case. The compiler enforces the switch

## Open questions

- State restoration: `Route` is already `Codable`, so the paths can be saved to `SceneStorage` later
- Auth flow: an unauthenticated state probably replaces `TabView` at the root (`if session.isLoggedIn`) rather than living in a route
