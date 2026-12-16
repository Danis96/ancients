# Pilgrim Mode Plan

**Status:** Phases 1–5 implemented 2026-12-07 (notifications and widget planned separately, not built)

**Deviations from the plan, as built (Phase 5)**
- Three walkable routes: Silk Road (10), Tin Route (10, Cornwall → Ugarit), Austronesian (13, one linear path Taiwan → … → Samoa → Society Islands → Hawaii through map legs 0, 1, 2, 4; Madagascar, Rapa Nui and Aotearoa branches left out). Distances: 6,809 / 5,726 / 17,073 km.
- 33 English stories (97–126 words, 3 paragraphs separated by a blank line) in `L10n+PilgrimStories.swift` (Silk Road, declares `L10n.Pilgrim.Stories`) and `L10n+PilgrimStoriesSea.swift`. Sources and uncertain points: `docs/pilgrim-content-sources.md`. Waypoint names for the new routes in `L10n+Pilgrim.swift`.
- No `placeID` on any route: no catalog site is one of the stops (Knossos/Phaistos vs "south of Crete", Carnac vs Ushant, Rapa Nui on a branch).
- `PilgrimRoute` gained `kind` and `years`, set by `init(historic:waypoints:)` from the matching `HistoricRoute`. Route cards show an overline "Trade Route · c. 130 BCE – 1450 CE" (`PilgrimRoute.overline`, reuses `L10n.Life.yearRange`).
- Picker is fully data-driven; the static "Coming Soon" rows and their strings (`pilgrim.picker.comingSoon`, `…tinRoute.detail`, `…austronesian.detail`) are removed. "Story coming soon" stays as a fallback for a waypoint without a story.
- Antimeridian: `LegCost.distanceKm` and `PilgrimProgress.interpolate` already took the short way (Fiji → Tonga 812 km). New: maps draw `PilgrimRoute.mapLines` and the walked path split with `MapPoint.segments(splittingAtAntimeridian:)`; a route that crosses 180° starts framed by `RouteBounds` (unwrapped longitudes) instead of `.automatic`, which would zoom out to the whole world.
- Fix found while testing on device: `SwiftDataJourneyStore` did not retain its `ModelContainer`, so `fetch` on the main context trapped (`EXC_BREAKPOINT`) once the container was freed. The store now holds the container.
- Notifications and widget: separate plans `pilgrim-unlock-notifications-plan.md`, `pilgrim-widget-plan.md`.


**Deviations from the plan, as built (Phase 4)**
- Layout follows the mockup, not the older plan text: primer has two rows (Health, on-device) plus the length list, primary "Begin Journey" + "Not Now" (`.large` detent, not `.medium`); stats row is Walked · Done · Stops (day moved to the map capsule "Silk Road · Day N"); complete screen also has "Read the Stories Again".
- Component names differ: `RoutePickerList` (+ `RoutePickerCard`), `ActiveJourneyView` (map header, road section), `JourneyMap`, `NextStopCard`, `PilgrimStatsRow`, `WaypointRow`, `NoStepsCard`, `JourneyLengthPicker`, `PrimerFeatureRow`, `WaypointStoryPage`, `JourneyCompleteView`. The primer and story screens stay `PilgrimPrimerView` / `PilgrimStoryView`.
- No week bar chart (`WeekStepsChart`): the VM loads no daily steps; skipped rather than adding a query.
- Route card has no "Trade route · 130 BCE" overline (`PilgrimRoute` has no era/kind); "Coming soon" rows (Tin Route, Austronesian) are static in `RoutePickerList`.
- Story header is always a map of the stop: no waypoint has a `placeID`, and photos would need `PlaceService` in the story VM. "Show on Map" appears only with a `placeID` (switches to Explore + place sheet).
- Derived display values: `PilgrimStop` + `PilgrimJourneyState.stops / reachedCount / legStart / nextStopNumber / walkedPath / reachedWaypointIDsInRouteOrder`, `PilgrimPickerState.route(id:)`, `JourneyLength.title / estimatedWeeks / estimatedWeeksRange` (7,500 steps/day), `PilgrimRoute.distanceText` (road units, km or mi). `PilgrimStoryViewModel` gained `stopCount`, `stopNumbers`, `reachedDates` (active journey, else newest completed one on the route). Tests: `PilgrimDisplayTests`.
- The map is non-interactive (it scrolls with the page) and the pilgrim marker jumps, never glides, so Reduce Motion needs no branch there; the story checkmark bounces once unless Reduce Motion is on.
- Removed unused strings: `pilgrim.day`, `pilgrim.nextStop`, `pilgrim.routes.header`, `pilgrim.steps.walked`, `pilgrim.primer.health|onDevice|stories`, `pilgrim.story.reached`. `pilgrim.primer.begin` is now "Begin Journey".

**Deviations from the plan, as built (Phase 3)**
- ViewModels never touch `AppRouter` (ROUTING.md). `PilgrimViewModel` exposes `pendingArrival: PilgrimArrival?` (route id + new waypoint ids in route order); `PilgrimView` presents `.pilgrimStory(routeID:waypointIDs:)` and calls `arrivalPresented()`. Arrivals not yet shown are merged, so several unlocks make one sheet. The start waypoint is stored silently on the first refresh (no arrival sheet).
- Begin lives in `PilgrimPrimerViewModel.begin()` (requestAccess → `journeyStore.start(startDate: now())`), not in `PilgrimViewModel.startJourney`: the primer is a router sheet built in `SheetView`, which can't reach the tab's ViewModel. `begin` never replaces an active journey. The tab refreshes when the sheet closes.
- Story read state is recorded by `PilgrimStoryViewModel.markRead(_:)` (row appears), not `PilgrimViewModel.markStoryRead`. Errors are ignored there: after the last stop the journey is complete and the store throws `notFound`.
- `PilgrimScreenState`: `.picker(PilgrimPickerState)` (routes + past journeys), `.active` / `.completed(PilgrimJourneyState)` (journey record, progress, today's steps, days on the road, `stepsHint`), `.unavailable`. `.completed` stays through refreshes until `startAnotherJourney()`. Unlocked = stored `journey.reachedWaypointIDs`, never `progress.reachedWaypointIDs`.
- `stepsHint`: `nil` once a step counted; `.startWalking` under 1 h after Begin; `.checkHealthAccess` after (`PilgrimViewModel.healthHintDelay`). `AppError.stepsUnavailable` from Health → `.unavailable`, other errors → `.failed`.
- Deep link `ancientplaces://pilgrim/<routeID>` sets `AppRouter.pendingPilgrimRouteID` (via `DeepLink.pilgrimRouteID`) instead of a sheet; the tab clears it and opens the primer only from the picker (`primerRouteID(forDeepLink:)`), because the router can't know whether a journey is active.
- `PilgrimView` runs one `.task(id:)` keyed on scene phase, sheet up/down, pending deep link and active journey id: load → deep-linked primer → `observeSteps()`. `PlacesMapView.sheetChanged` ignores the Pilgrim sheets.
- Placeholder views (`PilgrimView`, `PilgrimPrimerView`, `PilgrimStoryView`) are plain `List`/`Form`; Phase 4 replaces them. `JourneyLength.title` lives in `PilgrimPrimerView.swift`.

**Deviations from the plan, as built (Phase 2)**
- New `AppError.stepsUnavailable` (+ `error.stepsUnavailable` string) instead of `.unavailable` / `.underlying`. HealthKit `errorHealthDataUnavailable` / `Restricted` → `.stepsUnavailable`; other HK errors → `.generic`; `errorNoData` → 0 steps / empty days, never an error. Cancellation passes through.
- `stepUpdates` sums day buckets of a long-running `HKStatisticsCollectionQueryDescriptor` (anchored at the start day); `totalSteps` uses one `HKStatisticsQueryDescriptor` sum. Sample predicate uses `.strictStartDate`.
- SwiftData code lives in `ancientPlaces/Persistence/` (not `Core/Persistence/`). `PilgrimModelContainer.make(inMemory:)` builds the local-only container (store name "Pilgrim", `cloudKitDatabase: .none`, `PilgrimMigrationPlan` with no stages).
- `Journey` also stores `id: UUID` (= `JourneyRecord.id`). `ReachedWaypoint` also stores `sequence: Int` and an inverse `journey`, because to-many relationships are unordered and several waypoints can share one `reachedAt`.
- `JourneyStore` is `@MainActor protocol JourneyStore: AnyObject, Sendable` so `AppDependencies` stays `Sendable`. `start` abandons an already active journey (kept, not deleted) to keep "one active". `markReached` / `markStoryRead` / `complete` / `abandon` without an active journey (or an unreached waypoint for `markStoryRead`) throw `AppError.notFound`. `markStoryRead` keeps the first read date.
- `AppDependencies.live` is now `static func live(journeyStore:)`; `AncientPlacesApp.init` builds the container once. If it fails, it logs (no step data) and falls back to `InMemoryJourneyStore` instead of crashing. `InMemoryJourneyStore` has a `nonisolated init(journeys:)` so `.mock` stays a `static let`.
- `MockStepService` is a plain configurable struct (`isAvailable`, `needsPrompt`, `total`, `daily`, `updates`, `error`); `stepUpdates` yields `updates` then throws `error` if set.

**Deviations from the plan, as built (Phase 1)**
- Content service is `HardcodedPilgrimContentService` (protocol `PilgrimContentService` + `MockPilgrimContentService`), not `HardcodedPilgrimContent`.
- `PilgrimWaypoint.story` is `LocalizedStringResource?`, `nil` for now (stories deferred). `cumulativeSteps` lives only on `PilgrimRoutePlan`, not on the waypoint.
- No Silk Road waypoint has a `placeID`: the catalog has no site at any of the 10 cities (nearest: Terracotta Army ≈ 35 km from Chang'an, Babylon ≈ 60 km from Ctesiphon — not linked).
- The start waypoint counts as reached at 0 steps (`cumulativeSteps[0] == 0`), so its story is available from day 1.
- `PilgrimProgress.percentComplete` is a 0…1 fraction (format with `.percent`); also exposes `nextWaypoint`.
- Silk Road leg costs (rounding remainder on the last leg): Short 7,000–17,500 · Standard 15,500 (Palmyra → Antioch) – 34,500 (Dunhuang → Kashgar) · Long 30,000–69,000.
- `JourneyRecord` also carries `id: UUID` and `storyReadAt` per reached waypoint, ready for Phase 2/3.
- `PilgrimWaypoint` / `PilgrimRoute` are equal and hashed by `id` (`LocalizedStringResource` is not `Hashable`).

**Date:** 2026-12-07

## Objective

Let the user walk a `HistoricRoute` with their real steps. Each leg of the route costs a number of steps; finishing a leg unlocks the next waypoint's story. Steps the user takes anyway (phone + Apple Watch) move a pilgrim along the Silk Road, so there is a reason to open the app every day.

## Scope

- Step reading from HealthKit (read-only, `stepCount`), behind a `StepService` protocol.
- Journey progress stored locally with SwiftData, behind a `JourneyStore` protocol.
- Pilgrim content: waypoints with name, coordinate, optional linked `Place.ID` and a short story, per route. v1 ships the **Silk Road** only.
- A Pilgrim screen: route picker, permission primer, active journey (map + progress + waypoint list), waypoint story sheet, journey complete state.
- Routing: new tab, sheet destinations, deep link `ancientplaces://pilgrim[/<routeID>]`.
- HealthKit capability, entitlement, `NSHealthShareUsageDescription` in `InfoPlist.xcstrings`.
- L10n, previews, Swift Testing tests.

## Non-goals

- Live GPS tracking or "walk at the real site". Steps come from HealthKit only (see Research: `LocationService` is not needed).
- Writing anything to HealthKit (no workouts, no share permission).
- Notifications, widgets, Live Activities, HealthKit background delivery (Phase 5, later).
- iCloud / CloudKit sync of progress (App Review 5.1.3(ii), see Security).
- Leaderboards, social, streak punishments.

## Current State

- `Models/HistoricRoute.swift`: `id` slug, `name`, `kind`, `legs: [Leg]` (each `startYear` + `points: [MapPoint]`), `endYear`. Waypoint names exist only as code comments.
- `Services/MapLayerService.swift`: `HardcodedMapLayerService.routes = [silkRoad, tinRoute, austronesian]`. Silk Road = 10 points, Chang'an → Antioch, one leg.
- `Services/LocationService.swift`: one-off when-in-use fix with `CLLocationUpdate.liveUpdates()`. Used by Search "Nearby".
- `App/AppDependencies.swift`: `live` / `mock` service bundle in `@Entry var dependencies`.
- `Core/Navigation/AppTab.swift`: only `.explore`; `RootView` hides the tab bar while there is one tab.
- `Core/Navigation/SheetDestination.swift`, `DeepLink.swift`, `SheetView.swift`: sheet-first navigation over the map.
- Persistence: none yet. `ARCHITECTURE.md` → "Structured local data: SwiftData (behind a service protocol, never used directly in views)".
- Build: `GENERATE_INFOPLIST_FILE = YES` + `Config/Info-URLTypes.plist`; `NSLocationWhenInUseUsageDescription` set via `INFOPLIST_KEY_*`. No entitlements file yet. iOS 18.0, Swift 6.
- Tests: `ancientPlacesTests/`, Swift Testing, one file per ViewModel/model (e.g. `MapLayerTests.swift`).

## Research Findings

**Facts**
- HealthKit has async query descriptors. `HKStatisticsCollectionQueryDescriptor` supports a one-shot `result(for:)` and a long-running `results(for:)` that keeps delivering updates while the store changes. Statistics queries with `.cumulativeSum` de-duplicate overlapping iPhone + Apple Watch samples. [Apple: Running queries with Swift concurrency], [Apple: Executing statistics collection queries].
- **Read authorization is hidden.** HealthKit never says a read was denied; a denied query looks like "no data". `authorizationStatus(for:)` reports *share* (write) status only. A second `requestAuthorization` call shows no prompt. [Apple: Authorizing access to health data], [Apple: HKAuthorizationStatus].
- `getRequestStatusForAuthorization(toShare:read:)` tells whether a prompt *would* be shown (`.shouldRequest` / `.unnecessary`); usable to decide whether to show the primer. [Apple: HKHealthStore].
- HealthKit needs the HealthKit capability (entitlement `com.apple.developer.healthkit`) and a read purpose string `NSHealthShareUsageDescription`. [Apple: Configuring HealthKit access].
- HealthKit data is unreadable while the device is locked; the app may not read in background. [Apple: Protecting user privacy].
- App Review: HealthKit use must be for health/fitness and clear in UI and marketing; health data may not be used for ads/data mining (5.1.3(i)) and personal health information may not be stored in iCloud (5.1.3(ii)). [App Review Guidelines], [Forum 838022], [Forum 844150].
- `HKHealthStore.isHealthDataAvailable()` must be checked (false on devices without Health).
- CoreMotion `CMPedometer` needs only `NSMotionUsageDescription`, but keeps ~7 days of history and counts phone steps only (no Watch). [Apple: CMPedometer], [Expo pedometer docs].
- Developer forum reports intermittent empty results from `HKStatisticsCollectionQueryDescriptor` on iOS 27 for some ranges. [Forum 838450]

**Conclusions**
- **HealthKit, not CMPedometer.** A journey lasts weeks; the 7-day CMPedometer window would lose steps if the app is not opened weekly, and misses Watch-only walks.
- **Never store step counts.** Progress = HealthKit sum from `journey.startDate` to now, recomputed on open. SwiftData stores only the journey (route, start date, unlocked waypoints with dates). No health data at rest in the app → simpler privacy story, nothing to sync, matches ARCHITECTURE's "don't store what can be computed".
- **Unlocks are monotonic.** Once a waypoint is unlocked it stays unlocked (stored), even if Health data is later deleted or edited. The pilgrim position can move back; stories never re-lock.
- **`LocationService` is not needed.** The pitch mentions it, but steps carry no location and a pilgrim position is computed along the route. Adding location would add a second permission for no gain. Rejected for v1.
- **Denied = "no steps yet".** UI must treat zero steps as an empty state with a "Check Health access" hint (Settings › Health › Data Access & Devices), never an error.
- Real scale is impossible: Chang'an → Antioch ≈ 6,800 km ≈ 8.9 M steps. Steps must be scaled (see Requirements and "Route length").
- Pure distance-proportional legs are very uneven: on the Silk Road, Dunhuang → Kashgar is 23.4 % of the route and Palmyra → Antioch 3.9 % (6×). Unlocks would come in long droughts then bursts, which hurts the daily habit. Blending distance with an equal share fixes it (see "Route length").

**Assumptions**
- Most users have Health step data (iPhone counts steps by default).
- One active journey at a time is enough for v1.

### Route length

Measured from the waypoints in `MapLayerService.swift` (great-circle, R = 6,371 km; ~1,312 steps/km):

| Route | Real distance | Real steps | Stops |
|---|---|---|---|
| Silk Road (Chang'an → Antioch) | 6,809 km | ≈ 8.9 M | 10 |
| Tin Route (Cornwall → Ugarit) | 5,726 km | ≈ 7.5 M | 10 |
| Austronesian (Taiwan → Samoa → Hawaii, one linear path) | 17,073 km | ≈ 22 M | 13 |

Silk Road legs: Chang'an→Lanzhou 506 km (7.4 %) · →Dunhuang 921 (13.5 %) · →Kashgar 1,594 (23.4 %) · →Samarkand 774 (11.4 %) · →Merv 470 (6.9 %) · →Rhagae 987 (14.5 %) · →Ctesiphon 688 (10.1 %) · →Palmyra 605 (8.9 %) · →Antioch 265 (3.9 %).

**Journey lengths** (same for every route; the route's real distance is shown as information, the scale differs per route):

| Length | Total steps | ≈ Days at 7,500/day | Silk Road scale (1 step ≈) |
|---|---|---|---|
| Short | 100,000 | 14 | 68 m |
| Standard (default) | 200,000 | 27 | 34 m |
| Long | 400,000 | 54 | 17 m |

**Leg cost** = `total × (0.5 × 1/legCount + 0.5 × legKm/routeKm)`. Silk Road, Standard: shortest leg (Palmyra → Antioch) ≈ 15,000 steps (2 days), longest (Dunhuang → Kashgar) ≈ 34,500 (4–5 days), instead of 7,800 vs 46,800 with pure distance. A new stop roughly every 2–5 days.

Why fixed lengths, not a scale per km: with a km scale the Austronesian route would be 2.5× the Silk Road for the same choice. Fixed lengths keep every route finishable on a predictable schedule; adding a route is only new content (waypoints + stories), no tuning.

## Requirements

**Functional**
- R1: Pick a route, see real distance (km, computed), waypoint count. Then pick a journey length (Short / Standard / Long); each shows total steps and estimated days at 7,500 steps/day.
- R2: Start a journey → primer → HealthKit read prompt (once). Start date = the moment the user taps Begin (`Date.now`). Only steps after that count (decided 2026-12-07). Day 1 starts at 0, so the first screen shows "0 steps — start walking", not an empty/error state.
- R3: Total steps come from the chosen `JourneyLength`, the same for every route. Leg cost = blended share (see "Route length"), rounded to 500, at least 5,000; the last leg takes the rounding remainder so legs sum exactly to the total.
- R4: Show today's steps, total journey steps, steps to next waypoint, % done, days on the road.
- R5: When total ≥ cumulative cost of a waypoint, unlock it (store date) and present its story once.
- R6: Several waypoints can unlock at once (user did not open the app for days) → one "You reached 3 places" summary, stories read in order.
- R7: Arriving at the last waypoint completes the journey (store `completedAt`), shows summary, allows starting another.
- R8: Abandon journey (destructive, confirmation dialog).
- R9: Live update while the screen is open (long-running HealthKit query); refresh on `scenePhase == .active`.

**Non-functional**
- Swift 6 strict concurrency, zero warnings; files ≤ 500 lines.
- All text via `L10n`; numbers via `FormatStyle` (`.number`, `.percent`), plurals for steps/days.
- Dynamic Type up to AX5, VoiceOver labels for map, progress, locked waypoints.
- Reduce Motion: no pilgrim-marker glide; jump.
- Works offline; no network.

## Options Considered

**A. HealthKit statistics + SwiftData journey (recommended)**
- Pros: full history, Watch steps, de-duplicated, async API, no health data stored.
- Cons: entitlement, App Review scrutiny, hidden denial state.
- Accepted.

**B. CMPedometer + SwiftData daily snapshots**
- Pros: lighter permission, no entitlement.
- Cons: 7-day window forces storing daily step snapshots (health data at rest), phone-only, gaps if app not opened weekly.
- Rejected.

**C. Both (HealthKit, CMPedometer fallback)**
- Cons: two permission flows, two code paths, double counting risk. Little gain: devices without Health have no step counter worth using.
- Rejected.

**Progress storage: UserDefaults vs SwiftData**
- `@AppStorage` would fit one journey, but history of completed journeys and per-waypoint unlock dates are relational. SwiftData is already the documented choice for structured data. Accepted SwiftData, local store only (`ModelConfiguration(cloudKitDatabase: .none)`).

**Entry point: new tab vs sheet from map**
- Sheet: no app chrome change, but a daily habit needs a stable home and the journey map competes with the main map sheet stack.
- Tab: second tab "Pilgrim" makes the tab bar visible (currently hidden). **Accepted (decided 2026-12-07).**

## Recommended Approach

Option A. HealthKit read-only `stepCount` through `StepService`; journey state in SwiftData through `JourneyStore`; pure `PilgrimProgress` calculator turns (route plan, total steps, stored unlocks) into display state; `PilgrimViewModel` glues them. New `pilgrim` tab.

## Architecture and Flow

```
PilgrimView ──intent──▶ PilgrimViewModel (@MainActor @Observable)
                          │  ├─ StepService      (HealthKit, Sendable)
                          │  ├─ JourneyStore     (@MainActor, SwiftData)
                          │  └─ PilgrimContentService (hardcoded waypoints/stories)
                          ▼
                    PilgrimProgress (pure struct: legs, position, unlocks)
```

- **`PilgrimRoute`** (content model): `id` (= `HistoricRoute.ID`), `waypoints: [PilgrimWaypoint]` in walking order. Its own **linear** waypoint list, not derived from `HistoricRoute.legs` (Austronesian branches into several legs; a pilgrimage needs one path). `realDistanceKm` is computed from waypoints (great-circle), never hard-coded.
- **`JourneyLength`** (enum, `Codable`): `.short` 100,000 · `.standard` 200,000 · `.long` 400,000 steps. Same for all routes.
- **`PilgrimRoutePlan`** (pure, built from `PilgrimRoute` + `JourneyLength`): `totalSteps`, `legCosts: [Int]`, `cumulativeSteps: [Int]` per waypoint. Deterministic, so only the length is stored, never the costs.
- **`PilgrimWaypoint`** (model): `id` (e.g. `"silkRoad.dunhuang"`), `name`, `story: LocalizedStringResource`, `point: MapPoint`, `placeID: Place.ID?`, `cumulativeSteps: Int` (computed by the plan).
- **`PilgrimProgress`** (pure): input plan + `walkedSteps` → `currentLegIndex`, `fractionInLeg`, `stepsToNext`, `percent`, `position: MapPoint` (interpolated along the leg), `reachedWaypointIDs`. Fully unit-testable.
- **`StepService`**:
  - `var isAvailable: Bool`
  - `func requestAccess() async throws` (read `stepCount`, share none)
  - `func needsAccessPrompt() async -> Bool` (`getRequestStatusForAuthorization`)
  - `func totalSteps(from: Date, to: Date) async throws -> Int`
  - `func dailySteps(from: Date, to: Date) async throws -> [DailySteps]` (for "today" and a small 7-day bar chart)
  - `func stepUpdates(from: Date) -> AsyncThrowingStream<Int, Error>` (wraps `results(for:)`)
  - `LiveStepService` holds one `HKHealthStore`; `MockStepService` with configurable totals/errors/denied.
- **`JourneyStore`** (`@MainActor` protocol): `activeJourney() throws -> JourneyRecord?`, `start(routeID:startDate:)`, `markReached(waypointIDs:at:)`, `markStoryRead(waypointID:)`, `complete(at:)`, `abandon()`, `completedJourneys()`. Returns plain `Sendable` value structs (`JourneyRecord`), never `@Model` objects, so views and ViewModels stay SwiftData-free.
  - `SwiftDataJourneyStore` uses `ModelContainer.mainContext`. `InMemoryJourneyStore` for previews/tests.
- **SwiftData models** (`Persistence/`): `@Model final class Journey { routeID, lengthRaw (JourneyLength), startDate, completedAt?, abandonedAt?, @Relationship(deleteRule: .cascade) reached: [ReachedWaypoint] }`, `@Model final class ReachedWaypoint { waypointID, reachedAt, storyReadAt? }`.
- **Flow on open / foreground**: VM loads active journey → `totalSteps(from: startDate, to: now)` → `PilgrimProgress` → diff reached vs stored → `markReached(newIDs)` → if any unread story, `router.present(.pilgrimArrival(ids))`. Then subscribe to `stepUpdates` while visible (`.task`, cancelled on disappear).
- **ModelContainer** is created once in `AncientPlacesApp` and passed into `AppDependencies.live` (store needs it); `mock` uses in-memory.

## Data and API Changes

- New models: `Models/PilgrimWaypoint.swift`, `Models/PilgrimRoute.swift`, `Models/JourneyLength.swift`, `Models/PilgrimRoutePlan.swift`, `Models/JourneyRecord.swift`, `Models/DailySteps.swift`.
- New pure logic: `Core/Pilgrim/PilgrimProgress.swift`, `Core/Pilgrim/LegCost.swift` (great-circle distance → steps; reuse/extend `AngleMath`).
- New services: `Services/StepService.swift` (+ `LiveStepService`), `Services/JourneyStore.swift`, `Services/PilgrimContentService.swift` (Silk Road waypoints, `HardcodedPilgrimContent`), `Services/Mocks/MockStepService.swift`, `Services/Mocks/InMemoryJourneyStore.swift`, `Services/Mocks/MockPilgrimContentService.swift`.
- New persistence: `Persistence/JourneyModels.swift` (`@Model` classes), `Persistence/SwiftDataJourneyStore.swift`.
- Silk Road waypoints (10, from existing points): Chang'an, Lanzhou, Dunhuang, Kashgar, Samarkand, Merv, Rhagae, Ctesiphon, Palmyra, Antioch. Link `placeID` where a matching `Place` exists (check `HardcodedPlaces*`).
- Errors: HealthKit errors map to `AppError` (`.unavailable`, `.underlying`); zero steps is not an error.

## UI and UX Changes

Apple-native (Fitness / Maps feel), no gradients or glow; per `docs/TASKS.md` design principle. Mockup (5 screens, clickable): https://claude.ai/artifact/FQMqKjS3nmE3Bv235NHVRC

1. **Pilgrim tab — no journey (route picker)**
   Large title "Pilgrim". Intro line. One card per route: small non-interactive `Map` with route polyline, name (SF Pro Rounded), "10 stops · 6,800 km". Silk Road enabled; others "Coming soon" (secondary, disabled). Past journeys section if any. Tapping a route opens the primer, which holds the length picker (3 rows: Short / Standard / Long with steps and days; Standard preselected).
2. **Primer sheet** (`.medium` detent): `figure.walk` symbol, "Walk the Silk Road", 3 rows (`heart.text.square` "Reads your step count from Health", `lock` "Steps stay on this iPhone", `map` "Each stop unlocks a story"). Primary "Continue" → system Health prompt → journey created.
3. **Active journey**
   - Top: `Map` (hybrid/standard muted) with full route grey, walked part accent `MapPolyline`, waypoint `Annotation`s (filled = reached, outlined = locked), pilgrim marker (`figure.walk` in a circle). Camera fits current leg.
   - Card "Next stop": "Dunhuang", linear `ProgressView` for current leg, "3,240 steps to go", today's steps.
   - Stats row (`LabeledContent`-style, 3 columns): Walked · Done % · Day N.
   - "This week" mini bar chart (Swift Charts `BarMark`, 7 days) — optional, Phase 4.
   - Waypoint list: reached (checkmark, date, tap → story), next (progress), locked (`lock.fill`, secondary, "Reach Kashgar to unlock").
   - Toolbar menu: "Abandon Journey" (destructive, `confirmationDialog`).
4. **Arrival / story sheet** (`.large`): site photo if `placeID` has one, else map snapshot; "Stop 3 of 10" overline; name; reached date; story (2–4 paragraphs); "Show on Map" (switches to explore + place sheet) if `placeID`. Multiple arrivals: paged `TabView(.page)` with "Next stop" button. `symbolEffect(.bounce)` once on the checkmark only; respects Reduce Motion.
5. **Journey complete**: large checkmark seal, total steps, days, "Start a new journey".
6. **Empty steps state** (journey active, still 0 steps 1 h+ after start; before that, show "Start walking" only): inline card "No steps yet. If you walked today, check Health access: Settings › Health › Data Access & Devices › Ancients." No deep link to Health permissions exists; offer `UIApplication.openSettingsURLString` only if useful.
7. **Unavailable** (`isHealthDataAvailable == false`, e.g. some iPads): `ContentUnavailableView` "Pilgrim needs step data from an iPhone."

Accessibility: map gets one combined label ("Silk Road. Walked 42 percent, between Dunhuang and Kashgar."); progress `accessibilityValue`; locked rows read "Locked. Reach Kashgar to unlock."

Localization (new `L10n.Pilgrim` namespace in `Core/Localization/L10n+Pilgrim.swift`, stories in `L10n+PilgrimStories.swift`): plurals for "%lld steps", "%lld days", "%lld stops"; `InfoPlist.xcstrings` gets `NSHealthShareUsageDescription`: "Pilgrim Mode reads your step count to move you along historic routes. Your steps stay on your device."

## Implementation Phases

### Phase 1 — Core logic (no UI, no HealthKit)
- [x] `PilgrimWaypoint`, `PilgrimRoute`, `JourneyLength`, `PilgrimRoutePlan`, `JourneyRecord`, `DailySteps` models
- [x] `LegCost`: great-circle km per leg, blended share (50 % equal + 50 % distance), scale to `totalSteps`, round 500, min 5,000, remainder on the last leg so the sum equals `totalSteps`
- [x] `PilgrimProgress`: leg index, fraction, position interpolation, reached IDs, `stepsToNext`, completion
- [x] `HardcodedPilgrimContent` Silk Road: 10 waypoints, names + story keys (stories can be placeholders in this phase)
- New files: `Models/Pilgrim*.swift`, `Core/Pilgrim/*.swift`, `Services/PilgrimContentService.swift`
- Acceptance: tests `PilgrimProgressTests`, `LegCostTests` pass; leg sum == total; 0 steps → leg 0; total ≥ max → complete; exact boundary unlocks.

### Phase 2 — Services + persistence + config
- [x] HealthKit capability in target → `ancientPlaces/ancientPlaces.entitlements` with `com.apple.developer.healthkit = true` (`com.apple.developer.healthkit.access` empty array; no clinical records)
- [x] `INFOPLIST_KEY_NSHealthShareUsageDescription` in `project.pbxproj` + translation in `InfoPlist.xcstrings`
- [x] `StepService` + `LiveStepService` (`HKStatisticsQueryDescriptor` for totals, `HKStatisticsCollectionQueryDescriptor` day buckets, `results(for:)` stream) + `MockStepService`
- [x] SwiftData `Journey`, `ReachedWaypoint`; `SwiftDataJourneyStore`; `InMemoryJourneyStore`
- [x] `ModelContainer` in `AncientPlacesApp`; `AppDependencies` gets `stepService`, `journeyStore`, `pilgrimContentService` (live/mock)
- Affected: `App/AppDependencies.swift`, `App/AncientPlacesApp.swift`, `ancientPlaces.xcodeproj/project.pbxproj`, `Resources/InfoPlist.xcstrings`
- Acceptance: builds zero warnings; `JourneyStoreTests` (in-memory SwiftData `ModelConfiguration(isStoredInMemoryOnly: true)`) pass: start, mark reached idempotent, complete, abandon.

### Phase 3 — ViewModel + routing
- [x] `PilgrimViewModel`: `state: LoadState<PilgrimScreenState>` (`.picker`, `.active`, `.completed`, `.unavailable`), `load()`, `refresh()`, `observeSteps()`, `abandon()`; start in `PilgrimPrimerViewModel`, story read in `PilgrimStoryViewModel` (see deviations)
- [x] `AppTab.pilgrim` (`figure.walk`), remove tab-bar hiding in `RootView` (now two tabs), `TabRootView` case
- [x] `SheetDestination.pilgrimPrimer(routeID:)`, `.pilgrimStory(routeID:waypointIDs:)`; `SheetView` cases
- [x] `DeepLink`: `ancientplaces://pilgrim[/<routeID>]` → tab `.pilgrim`
- Affected: `Core/Navigation/AppTab.swift`, `SheetDestination.swift`, `SheetView.swift`, `DeepLink.swift`, `App/RootView.swift`
- Acceptance: `PilgrimViewModelTests` (mock services): new unlocks stored once; multi-unlock presents one sheet with ordered IDs; denied/zero → empty state not error; unavailable → `.unavailable`; `AppRouterTests` + deep link test updated.

### Phase 4 — UI
- [x] `Features/Pilgrim/PilgrimView.swift` (state switch)
- [x] `Components/`: `RoutePickerCard`, `JourneyMap`, `NextStopCard`, `PilgrimStatsRow`, `WaypointRow`, `WaypointStoryPage`, `JourneyCompleteView`, `NoStepsCard` (names and the skipped `WeekStepsChart`: see Phase 4 deviations)
- [x] `L10n+Pilgrim.swift`, strings in `Localizable.xcstrings` with comments
- [x] Previews per view: mock, long text (AX5), dark
- Acceptance: Definition of done in `CLAUDE.md`; VoiceOver labels; Reduce Motion.

### Phase 5 — Content + polish
- [x] Write 10 Silk Road stories (2–4 short paragraphs, sourced), link `placeID`s (none match; see deviations)
- [x] Optional: local notification on unlock — separate plan written: [pilgrim-unlock-notifications-plan.md](pilgrim-unlock-notifications-plan.md) (not built)
- [x] Optional: widget "Next stop" — separate plan written: [pilgrim-widget-plan.md](pilgrim-widget-plan.md) (not built)
- [x] Tin Route, Austronesian content (routes, names, stories, sources), antimeridian-safe maps

## Testing Strategy

- Unit: `LegCostTests`, `PilgrimProgressTests` (boundaries, rounding, interpolation at antimeridian-free Silk Road, complete), `HardcodedPilgrimContentTests` (IDs unique, coordinates match `HistoricRoute` points, every `placeID` exists).
- Store: `JourneyStoreTests` with in-memory SwiftData.
- ViewModel: `PilgrimViewModelTests` with `MockStepService` (values, throws, stream yields) and `InMemoryJourneyStore`.
- Routing: deep link + `AppRouterTests`.
- Manual (user, on device — HealthKit has limited Simulator data): grant / deny flow, Watch steps counted once, steps edited/deleted in Health → position moves back but unlocks stay, locked device foregrounding, midnight rollover, time-zone travel.
- Regression: map tab unchanged when tab bar appears (safe area, timeline panel).

## Security and Privacy

- Read-only `stepCount`; request nothing else.
- No step values persisted; only route id, dates, waypoint ids.
- SwiftData store local only (`cloudKitDatabase: .none`) — 5.1.3(ii).
- No analytics/logging of step counts (none exist today; keep it so).
- Privacy manifest / App Store privacy label: "Health & Fitness — not collected" (data never leaves device). Verify wording at submission.
- App Store description and UI must name the fitness purpose ("walk historic routes with your steps").

## Migration and Rollout

- First SwiftData use: no migration. Define `VersionedSchema` `PilgrimSchemaV1` now so later changes have a migration plan.
- Ship behind the tab directly (no remote flags in app). Removing the feature = removing the tab; store can stay.
- TestFlight: check App Review accepts HealthKit with clear fitness framing.

## Risks and Mitigations

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| App Review rejects HealthKit for a "history" app | Medium | High | Fitness purpose explicit in primer, tab name, App Store text; read-only, minimal type |
| User denied read → silent zero | Medium | Medium | Empty-state card with Settings path; never show error |
| Route too long → users quit | Medium | Medium | User picks length; Standard ≈ 4 weeks; Short ≈ 2 weeks |
| Story content effort (10 × 2–4 paragraphs + translations) | High | Medium | Ship Phase 1–4 with short stories; expand later |
| iOS 27 collection-query empty ranges | Low | Medium | Totals via `HKStatisticsQueryDescriptor` (single sum), collection only for the week chart |
| Tab bar appearance shifts map layout | Medium | Low | Check timeline panel / sheet detents in previews |
| `@Model` types leaking into views (Swift 6 Sendable errors) | Medium | Low | Store returns value structs only |

## Open Questions

Decided 2026-12-07: entry point = new **Pilgrim tab**; steps count only from the moment the user starts the journey.

Decided 2026-12-07: user picks the journey length; the route's total must be known up front; Silk Road first, more routes later.

1. ~~Who writes the stories, and in which languages for v1?~~ Written in Phase 5, English only (the catalog is English-only).

## Sources

(accessed 2026-12-07)
- [Apple: Running queries with Swift concurrency](https://developer.apple.com/documentation/healthkit/running-queries-with-swift-concurrency) — `result(for:)` vs long-running `results(for:)`
- [Apple: Executing statistics collection queries](https://developer.apple.com/documentation/healthkit/executing-statistics-collection-queries) — daily step buckets
- [Apple: HKStatisticsQueryDescriptor](https://developer.apple.com/documentation/healthkit/hkstatisticsquerydescriptor) — single sum query
- [Apple: HKStatisticsCollectionQueryDescriptor init](https://developer.apple.com/documentation/healthkit/hkstatisticscollectionquerydescriptor/init(predicate:options:anchordate:intervalcomponents:))
- [Apple: Authorizing access to health data](https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data) — read denial hidden
- [Apple: HKAuthorizationStatus](https://developer.apple.com/documentation/healthkit/hkauthorizationstatus) — share status only
- [Apple: HKHealthStore](https://developer.apple.com/documentation/healthkit/hkhealthstore)
- [Apple: Configuring HealthKit access](https://developer.apple.com/documentation/xcode/configuring-healthkit-access) — capability, entitlement, purpose strings
- [Apple: Protecting user privacy (HealthKit)](https://developer.apple.com/documentation/healthkit/protecting-user-privacy) — purpose rules, locked-device reads
- [Apple: App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/) — 5.1.3 health data
- [Apple Forums 838022](https://developer.apple.com/forums/thread/838022), [844150](https://developer.apple.com/forums/thread/844150) — 5.1.3 discussion
- [Apple Forums 838450](https://developer.apple.com/forums/thread/838450) — iOS 27 collection query issue report
- [Apple: CMPedometer](https://developer.apple.com/documentation/coremotion/cmpedometer), [Expo Pedometer docs](https://docs.expo.dev/versions/latest/sdk/pedometer/) — 7-day history limit
