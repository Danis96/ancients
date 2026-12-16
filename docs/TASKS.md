# TASKS — Ancients v0.1

Goal: map with ancient sites → tap marker → sheet with details. Data hard-coded (mock service), later backend/Firebase. Apple-native design + subtle, purposeful animations.

Design principle: **looks like an Apple app (Maps, Weather, Photos), not AI slop.**
- ✅ System materials, system fonts (SF Pro for body; SF Pro Rounded for place names, headings, year readout, fact values and pin labels; no serif), system colors + one accent, SF Symbols, real photos carry the visuals
- ✅ Standard components: `Map`, `Marker`/`Annotation`, sheets with detents, `List`/`Section`, `Label`, `LabeledContent`, `GroupBox`
- ✅ Motion = system springs, `matchedTransitionSource`/zoom-like feel, `symbolEffect`, `contentTransition` — only where it explains state
- ❌ Purple/neon gradients, glow, glassy cards everywhere, emoji, pulsing/bouncing gimmicks, custom fonts, decorative blobs, "hero" text over gradient

Sites: Giza Pyramids, Stonehenge, Göbekli Tepe.

Follow: [CLAUDE.md](../CLAUDE.md), [ARCHITECTURE.md](../ARCHITECTURE.md), [ROUTING.md](../ROUTING.md), [LOCALIZATION.md](../LOCALIZATION.md).

---

## 0. Project setup
- [ ] Remove duplicate docs in `ancientPlaces/` (`ARCHITECTURE.md`, `ROUTING.md`, `LOCALIZATION.md`, `CLAUDE.md`); root copies are the source of truth (`ancientPlaces/ARCHITECTURE.md` differs — check diff first)
- [ ] Build settings: `SWIFT_VERSION = 6.0`, `SWIFT_STRICT_CONCURRENCY = complete`, `SWIFT_EMIT_LOC_STRINGS = YES`
- [x] Deployment target → iOS 18.0 (no iOS 26-only APIs such as Liquid Glass `glassEffect`; use `#available` if ever needed)
- [ ] Delete template `ContentView.swift`; rename `ancientPlacesApp` → `AncientPlacesApp`
- [ ] Add test target (Swift Testing) if missing

## 1. Folder structure (synchronized groups, no pbxproj edits needed)
```
ancientPlaces/
  App/            AncientPlacesApp, RootView, AppDependencies
  Core/
    Navigation/   AppRouter, NavigationState, AppTab, Route, SheetDestination, DeepLink, RouteView, SheetView
    Localization/ L10n
    DesignSystem/ Theme (colors, fonts, spacing), components
    Utilities/    LoadState, AppError
  Features/
    Map/          PlacesMapView, PlacesMapViewModel, Components/
    PlaceDetail/  PlaceDetailView, PlaceDetailViewModel, Components/
  Services/       PlaceService (+ Live hard-coded), Mocks/MockPlaceService
  Models/         Place, Era, PlaceFact
  Resources/      Localizable.xcstrings, InfoPlist.xcstrings, Assets.xcassets
ancientPlacesTests/
```

## 2. Models
- [ ] `Place: Identifiable, Hashable, Sendable` — `id: String` (slug), `name`, `subtitle`, `summary`, `coordinate` (lat/lon as `Double`, `CLLocationCoordinate2D` via computed), `country`, `era`, `builtApprox` (years BCE as Int), `facts: [PlaceFact]`, `image: PlaceImage`, `imageCredit` (photographer + license, shown in sheet)
- [ ] `PlaceImage: Hashable, Sendable` enum — `.asset(name: String)` now, `.remote(url: URL)` later for backend/Firebase; one `PlaceImageView` component renders both (`Image` / `AsyncImage` with placeholder)
- [ ] Photos: 3 hero images in `Assets.xcassets` (`place-giza`, `place-stonehenge`, `place-gobekli-tepe`), landscape, ~2000 px wide; source with free license (e.g. Wikimedia Commons, CC BY-SA) — you add them, or I leave placeholders
- [ ] `Era` enum (Neolithic, Bronze Age, Old Kingdom…) with `L10n` title
- [ ] `PlaceFact` — icon + title + value

## 3. Localization
- [ ] `Localizable.xcstrings` + `InfoPlist.xcstrings`
- [ ] `L10n` namespaces: `Common`, `Tab`, `Map`, `PlaceDetail`, `Era`, `Error`, `Places.<id>` (name/summary/facts — hard-coded content is user-facing, so it goes through L10n too; backend content later won't)
- [ ] Years via `FormatStyle` (e.g. "c. 9500 BCE" as one interpolated key)

## 4. Service layer
- [ ] `protocol PlaceService: Sendable { func fetchPlaces() async throws -> [Place]; func place(id:) async throws -> Place }`
- [ ] `HardcodedPlaceService` (struct) — 3 sites; swap for `FirebasePlaceService`/`RemotePlaceService` later without touching features
- [ ] `MockPlaceService` — configurable result (success / delay / error) for previews & tests
- [ ] `AppDependencies` (`live`, `mock`) + `@Entry var dependencies`

## 5. Navigation
- [ ] `AppRouter` per ROUTING.md
- [ ] `AppTab`: `.explore` only for now (tab bar hidden while there's one tab)
- [ ] `Route`: empty-ish placeholder (`.placeDetail(id:)` for future push)
- [ ] `SheetDestination.placeDetail(id: Place.ID)`
- [ ] `RootView` → `TabView` + `.sheet(item:)` → `SheetView`
- [ ] `DeepLink`: `ancientplaces://place/<id>` → open sheet

## 6. Feature: Map
- [ ] `PlacesMapViewModel`: `state: LoadState<[Place]>`, `selectedPlaceID`, `cameraTarget(for:)`, `load()`
- [ ] `PlacesMapView`: `Map(position:selection:)`, `.mapStyle(.standard(elevation: .realistic, pointsOfInterest: .excludingAll))`, toggle to `.hybrid` via map control
- [ ] Markers: `Annotation` with small circular photo thumbnail + white border + shadow (like Photos "Places"); selected = slightly larger
- [ ] System map controls: `MapCompass`, `MapScaleView`, `MapUserLocationButton` not needed (no location permission in v0.1)
- [ ] Tap marker → camera eases to site (`withAnimation(.smooth)`), then `router.present(.placeDetail(id:))`; sheet dismiss → camera back to overview
- [ ] Loading / error states (`ErrorView` with retry)

## 7. Feature: Place detail sheet
- [ ] `PlaceDetailViewModel(id:, placeService:)` → `LoadState<Place>`
- [ ] `presentationDetents([.medium, .large])`, `.presentationBackgroundInteraction(.enabled(upThrough: .medium))` (map stays usable behind), system drag indicator
- [ ] Layout (Apple Maps place card style, "Deep Time" design): name (SF Pro Rounded, 30 pt bold, scales with Dynamic Type) + subtitle, share + close circle buttons, quick facts Built · Age · Country with dividers, "Show in Time" / "Open in Maps", rounded photo; large detent: About, In Deep Time ruler card, comparisons to other sites, Details list, Location card (small non-interactive `Map` + coordinates + Open), photo credit
- [ ] Close button: system `xmark.circle.fill` style, top trailing
- [ ] Animations: none decorative — content appears with sheet; photo fades in when loaded; detent change handled by system

## 8. Design system
- [ ] Colors: system semantic colors (`.primary`, `.secondary`, `Color(.systemBackground)`, `.regularMaterial`); one `AccentColor` in Assets (ochre `#A0520C` light / `#F0A458` dark)
- [ ] Typography: Dynamic Type text styles only; `.fontDesign(.rounded)` for place names, section headings, the year readout, fact values and pin labels; no serif
- [ ] Spacing tokens: `Spacing.s/m/l` (8/16/24)
- [ ] Components: `PlaceMarker`, `PlaceImageView`, `FactRow`
- [ ] Respect `accessibilityReduceMotion` (instant camera jumps instead of animated)

## 9. Motion (restrained)
- [ ] Marker select/deselect: scale 1.0 → 1.2 with `.snappy`
- [ ] Camera: smooth ease to selected site; on first load one gentle ease from wide view to region fitting all 3 sites
- [ ] Nothing loops, nothing pulses

## 10. Tests (Swift Testing)
- [ ] `PlacesMapViewModelTests`: load success, failure, cancellation, selection
- [ ] `PlaceDetailViewModelTests`: load by id, unknown id → error
- [ ] `AppRouterTests`: present/dismiss sheet, deep link parsing
- [ ] `HardcodedPlaceServiceTests`: 3 places, unique ids, valid coordinates

## 11. Quality pass (Definition of done)
- [ ] Zero warnings, strict concurrency
- [ ] Every file ≤ 500 lines
- [ ] `#Preview` per view: default, dark mode, long text (pseudo-language), error state
- [ ] Dynamic Type (up to AX5) on sheet, VoiceOver labels on markers ("Stonehenge, Neolithic, England")
- [ ] Run in simulator, screenshots

## Later (not v0.1)
- Backend / Firebase (`RemotePlaceService`), caching (actor)
- Remote photos (`PlaceImage.remote`), gallery per place
- More sites, search, filter by era, timeline view
- `bs` translation

## Open questions
1. Photos: you drop 3 images into Assets, or I add named placeholders (`place-*` image sets) for you to fill?
