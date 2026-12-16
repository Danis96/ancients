# Deep Time Timeline Plan

**Status:** Implemented 2026-12-06 (open questions resolved with proposed defaults; optional "Abandoned c. X" quick fact not done)
**Date:** 2026-12-06

## Objective

Make the "Through Time" ruler on the map feel alive and teach more history:

1. Autoplay: sweep 10,000 BCE → now.
2. Haptics: a tick per 500-year step and a stronger tap when a site gets built.
3. Era bands: periods shaded on the ruler, current period named, jump to a period.
4. "Meanwhile…": one short world-history line for the selected year.
5. Abandonment: `abandonedYear` on `Place` and a new "abandoned" pin phase.

## Scope

- Map screen timeline (`ThroughTimePanel`, `DeepTimeRuler`, `PlaceMarker`, `PlacesMapViewModel`).
- `DeepTimeScale`, `PinPhase`, `Place`, hardcoded data, `L10n`, `Localizable.xcstrings`.
- New: period model, history-event model plus service, small panel components.
- Swift Testing tests for all logic.

## Non-goals

- No settings screen (haptics follow the system setting; no in-app toggle).
- No camera movement during autoplay.
- No backend; content stays hardcoded behind service protocols.
- No changes to the place-detail ruler beyond what model changes force (abandonment quick fact is optional, Phase 4).
- No new third-party packages (`swift-clocks` etc. would need approval → avoided).

## Current State

- `Core/Stores/TimelineStore.swift`: `@Observable`, `selectedYear: Int?` (`nil` = today), shared by map and place detail (`PlaceDetailViewModel.showInTime()` writes it).
- `Core/Utilities/DeepTimeScale.swift`: `start = -10_000`, `step = 500`, `constructionWindow = 100`, `ticks`, `fraction(of:)`, `year(atFraction:)`, `stepped(_:by:)`, `phase(builtYear:at:)`.
- `Models/PinPhase.swift`: `.standing(age:)`, `.beingBuilt`, `.future(yearsUntil:)`, `isStanding`.
- `Models/Era.swift`: per-site eras, **overlapping** and region-specific (`bronzeAge`, `oldKingdom`, `classic`, `inca`…), each with `yearRange`. Used for the place-card band (`DeepTimeRuler.band`). Not suitable as global bands.
- `Core/DesignSystem/DeepTimeRuler.swift` (189 lines): Canvas ticks, labels, thumbnails, needle. `DragGesture(minimumDistance: 0)` over the **whole ruler** → any tap already scrubs. Already has `.sensoryFeedback(.selection, trigger: needle?.year)` only while dragging.
- `Features/Map/Components/ThroughTimePanel.swift` (126): readout, subtitle (`standingCount`), "All eras" button, ruler.
- `Features/Map/PlacesMapViewModel.swift` (122): `phase(for:)`, `standingCount`, `scrub`, `step`, `showAllEras` (+ `homeRequest`).
- `Features/Map/Components/PlaceMarker.swift` (121): color photo when standing; solid gray pin when future.
- Data: `Services/HardcodedPlaceService.swift` (10 Old World sites), `Services/HardcodedPlacesAmericas.swift` (10 sites). `Place.builtYear` only.
- DI: `App/AppDependencies.swift` holds `placeService` only.

## Research Findings

**Facts (verified)**
- SwiftUI `sensoryFeedback(_:trigger:condition:)` and the closure form `sensoryFeedback(trigger:_:)` (choose feedback from old/new value) exist; iOS 17+. `SensoryFeedback.selection` = value changing; `.impact(weight:intensity:)` with `light/medium/heavy`. Covered by iOS 18 target. System haptics setting is respected by the system.
- Göbekli Tepe enclosures were deliberately backfilled; abandonment was gradual (one study: ~1,500 years), so an exact end year isn't settled. Infobox-style "c. 8000 BCE" is a single-source simplification.
- Mohenjo-daro end dates vary across sources: ~1900 BCE vs 1800–1700 BCE.

**Conclusions**
- End years are fuzzy → model as approximate, round display like `builtYear`, set only where sources broadly agree; otherwise `nil`.
- `Task.sleep(for:)` loop driven by view `.task(id:)` fits ARCHITECTURE.md ("start async work with `.task {}`", cancel via task lifetime) and needs no `DispatchQueue`/`Timer`.
- Tap-to-jump **on** the ruler collides with the existing whole-ruler drag gesture. A separate control is needed.

**Assumptions**
- Global period bands use an Old World (Near East / Europe) scheme; the Americas keep their own `Era` on the place card. Shown as "approximate".
- "Meanwhile" content: ~25 curated events, each with a source noted in a code comment.

## Requirements

**Functional**
- F1 Play/pause button in the panel. Play from "today" or the last tick → restarts at 10,000 BCE. Advances one tick per interval; stops at "now".
- F2 Autoplay stops on: user drag/step on the ruler, "All eras", pin selection, view disappear, reaching now.
- F3 Haptic `.selection` per tick while dragging **or** playing; `.impact(weight: .medium)` when ≥1 site enters `standing`/`beingBuilt`.
- F4 Ruler shows faint shaded bands for global periods; the panel subtitle shows the current period name; a "Jump to era" menu sets the year to a period's start (snapped to a tick).
- F5 "Meanwhile…" line: the event closest to the selected year within ±250 years; hidden at "today" or when none match.
- F6 `Place.abandonedYear: Int?`. At a scrubbed year ≥ `abandonedYear` → `.abandoned(yearsAgo:)` pin: distinct from future gray, caption "abandoned N yrs ago". At "today" (`selectedYear == nil`), the pin shows as normal.

**Non-functional**
- Swift 6 strict, zero warnings, `@MainActor @Observable` VM, deps via `init`.
- Reduce Motion: no smooth needle sweep and no scale pop; state still advances (opacity only).
- VoiceOver: play button labelled and stateful (`Play timeline` / `Pause timeline`); period menu reachable; announcement when sites get built during autoplay (not every tick).
- Dynamic Type up to accessibility sizes in the panel; ruler keeps its existing `...xLarge` cap.
- All strings via `L10n` + catalog comments. Every touched file ≤500 lines. Previews incl. dark + long text.
- Apple style: system materials, SF Symbols (`play.fill`/`pause.fill`), `contentTransition(.symbolEffect(.replace))`; no glow or pulsing.

## Options Considered

### Autoplay driver
| Option | Verdict |
|---|---|
| A. `Timer.publish` / Combine | ❌ Not async/await, against golden rule 5. |
| B. `Task {}` started in VM `play()` and stored in `@ObservationIgnored` | ⚠️ Works, but VM owns the task lifetime; must cancel manually on disappear. |
| C. **VM `isPlaying` flag + view `.task(id: viewModel.isPlaying) { await viewModel.runAutoplay() }`** | ✅ The task dies with the view or when the flag flips; matches ARCHITECTURE.md. Testable: call `runAutoplay()` directly with a zero interval. |
| D. `TimelineView(.animation)` | ❌ Couples state to render frames; hard to test. |

Interval injection: `PlacesMapViewModel.init(…, autoplayInterval: Duration = .milliseconds(900))`. Tests pass `.zero`. Use a `Duration` param instead of a `Clock` existential (simpler; no extra test clock type).

### Era bands interaction
| Option | Verdict |
|---|---|
| A. Tap band on ruler | ❌ Conflicts with the whole-ruler drag; bands 700 yrs wide ≈ 20 pt (below the 44 pt target); labels don't fit. |
| B. Labelled band strip under ruler | ❌ Same width/label problem; Dynamic Type breaks it. |
| C. **Shaded bands (visual only) + current period name in subtitle + "Jump to era" `Menu`** | ✅ Accessible, native, no gesture conflict. |

### Band source
- Reuse `Era`: ❌ overlapping and regional → messy stripes.
- **New `DeepTimePeriod` enum (non-overlapping, covers −10,000…now)**: ✅.

### "Meanwhile" content
| Option | Verdict |
|---|---|
| A. Computed from sites ("Giza in 440 years") | ❌ Duplicates pin captions. |
| B. **Curated `HistoryEvent` list behind `HistoryEventService`** | ✅ Real new info; same pattern as `PlaceService` (hardcoded now, backend later). |
| C. Add to `PlaceService` | ❌ Mixes concerns; grows an already large service. |

### Abandonment
- Separate `ruinYear` + `abandonedYear`: ❌ data doesn't support two dates.
- **`abandonedYear: Int?` + `PinPhase.abandoned(yearsAgo:)`**: ✅ minimal; `nil` = still in use or unknown.

## Recommended Approach

Option C for every item: VM-owned state, view-owned async lifetime, a new `DeepTimePeriod` enum, a new `HistoryEventService`, and an optional `abandonedYear`. Pure logic goes in `DeepTimeScale` and the models so it can be unit-tested.

## Architecture and Flow

```
ThroughTimePanel ──intent──▶ PlacesMapViewModel ──writes──▶ TimelineStore.selectedYear
   │  play/pause, menu             │ isPlaying, runAutoplay(), jump(to:), currentPeriod,
   │                               │ meanwhile, builtCount (for haptics)
   ▼                               ▼
DeepTimeRuler (bands, needle)   DeepTimeScale (phase w/ abandonedYear, period(at:))
PlaceMarker (abandoned style)   HistoryEventService (async fetch, hardcoded)
```

- `PlacesMapViewModel` gains:
  - `private(set) var isPlaying = false`, `func togglePlay()`, `func runAutoplay() async` (loop: `try await Task.sleep(for: interval)` → `step(by: 1)`; stop at `nil`; `CancellationError` → `isPlaying = false`).
  - `scrub`/`step(by:)` called by the user → `isPlaying = false`. Autoplay uses a private `advance()` so it doesn't stop itself.
  - `showAllEras()` and pin selection → `isPlaying = false`.
  - `currentPeriod: DeepTimePeriod?` (nil at today), `func jump(to: DeepTimePeriod)`.
  - `private(set) var events: [HistoryEvent]`, loaded in `load()` together with the places (failure of events → empty list, not a screen error).
  - `meanwhile: HistoryEvent?` computed.
  - `builtCount` = `standingCount` (existing) → haptic trigger.
- `PlacesMapView`: `.task(id: viewModel.isPlaying) { if viewModel.isPlaying { await viewModel.runAutoplay() } }`; selection change → `viewModel.stopAutoplay()`.
- `DeepTimeRuler`: new optional `periods: [DeepTimePeriod]` param (map passes `DeepTimePeriod.allCases`; place card passes none) → Canvas fills alternating `Color(.quaternarySystemFill)` rects behind the ticks. Haptic condition becomes `isDragging || isPlaying` (new `Needle.isPlaying`).
- Haptic for build events: on `ThroughTimePanel`, `.sensoryFeedback(trigger: viewModel.standingCount) { old, new in new > old ? .impact(weight: .medium) : nil }`.
- VoiceOver announcement on build during autoplay: `AccessibilityNotification.Announcement(…).post()` from the view `onChange(of: standingCount)` only when `isPlaying`.

## Data and API Changes

**`Models/DeepTimePeriod.swift` (new)**: `enum DeepTimePeriod: CaseIterable, Sendable` with `title` (L10n) and `yearRange`. Proposed, non-overlapping, Old World, approximate:

| Case | Range |
|---|---|
| `neolithic` | −10,000 … −3,301 |
| `bronzeAge` | −3,300 … −1,201 |
| `ironAge` | −1,200 … −501 |
| `classicalAntiquity` | −500 … 499 |
| `middleAges` | 500 … 1,499 |
| `modern` | 1,500 … now |

`DeepTimeScale.period(at year: Int?) -> DeepTimePeriod?`.

**`Models/HistoryEvent.swift` (new)**: `struct HistoryEvent: Identifiable, Sendable { id: String; year: Int; text: LocalizedStringResource }`.
**`Services/HistoryEventService.swift` (new)**: `protocol HistoryEventService: Sendable { func fetchEvents() async throws -> [HistoryEvent] }`, `HardcodedHistoryEventService` (struct). **`Services/Mocks/MockHistoryEventService.swift`**. `AppDependencies` gets `historyEventService`. `PlacesMapViewModel.init` gets the new dependency; update the creation site (route destination / RootView) and previews.
`DeepTimeScale.event(near year: Int?, in events: [HistoryEvent], window: Int = 250) -> HistoryEvent?`: nearest by distance; ties → earlier event.

**`Place`**: add `var abandonedYear: Int? = nil` (default keeps all existing initializers compiling).
**`PinPhase`**: add `.abandoned(yearsAgo: Int)`. `isStanding` → false for abandoned? **No**: add `isBuilt` (standing/beingBuilt/abandoned) vs `isInUse`. `PlaceMarker` switches on the phase. Subtitle "X of Y places standing" keeps counting standing + being built (abandoned excluded); wording kept.
**`DeepTimeScale.phase(builtYear:abandonedYear:at:)`**: abandoned check only when `year != nil`, and only if `year >= abandonedYear`.

**Initial `abandonedYear` data (approximate; verify before merge, one source comment each):**

| Site | Proposed | Confidence |
|---|---|---|
| goboklitepe | −8,000 | low: gradual abandonment |
| mohenjodaro | −1,800 | medium: sources range from −1,900 to −1,700 |
| ur, knossos, jericho, caral, teotihuacan, chaco, cahokia, tiwanaku, chavin, laventa, machupicchu | to research | n/a |
| giza, stonehenge, djoser, newgrange, ggantija, nazca, chichenitza | `nil` unless a clear end of use exists | n/a |

## UI and UX Changes

Panel layout (top → bottom):
```
Through Time                         [▶︎] [All eras]
3000 BCE
Bronze Age · 4 of 20 places standing
Meanwhile: Writing appears in Sumer.          (footnote, ≤2 lines)
|░░░░░░░|▒▒▒▒|░░|▒▒▒|░░░|▒|   ruler with faint bands
```
- Play button: 44×44 circle, `tertiarySystemFill`, `play.fill` ↔ `pause.fill` with `.contentTransition(.symbolEffect(.replace))`. Label is `L10n.Timeline.play`/`pause`.
- "Jump to era": a `Menu` on the period name in the subtitle (styled as a plain button with `chevron.up.chevron.down`) listing `DeepTimePeriod.allCases`.
- Needle during autoplay: `.animation(.linear(duration: interval))` for a smooth glide; Reduce Motion → `nil` (jumps).
- Abandoned pin: color photo at `saturation(0.5)`, `opacity(0.75)`, white border 2 pt, small `building.columns` badge at the bottom trailing. Caption is `L10n.Timeline.abandonedYearsAgo(n)`. VoiceOver value uses the same caption.
- New strings (all with comments): `timeline.play`, `timeline.pause`, `timeline.jumpToEra`, `timeline.meanwhile` ("Meanwhile: %@"), `timeline.pin.abandoned` ("abandoned %lld yrs ago"), `period.*` titles ×6, `history.<id>` ×~25, `placeDetail.abandoned` (if the quick fact is added).

## Implementation Phases

### Phase 1: Periods + bands + jump
- [ ] Add `Models/DeepTimePeriod.swift` with ranges and L10n titles (`Core/Localization/L10n+Timeline.swift` or new `L10n+Periods.swift`).
- [ ] `DeepTimeScale.period(at:)` and a snapped `startTick(of:)`.
- [ ] `DeepTimeRuler`: `periods` param; shaded rects drawn in the existing Canvas before the ticks.
- [ ] VM: `currentPeriod`, `jump(to:)`.
- [ ] `ThroughTimePanel`: subtitle prefixed with the period; the period becomes a `Menu`. Extract `Components/TimelineSubtitle.swift` if the panel goes over ~200 lines.
- Files: `DeepTimeScale.swift`, `DeepTimeRuler.swift`, `ThroughTimePanel.swift`, `PlacesMapViewModel.swift`, `L10n+Timeline.swift`, `Localizable.xcstrings`.
- Accept: bands are visible in light and dark; the menu jumps the needle; VoiceOver reads "Bronze Age"; tests pass.

### Phase 2: Autoplay
- [ ] VM: `isPlaying`, `togglePlay()`, `stopAutoplay()`, `runAutoplay()`, `autoplayInterval` init param; user `scrub`/`step` stop playback.
- [ ] New `Features/Map/Components/TimelinePlayButton.swift`.
- [ ] `PlacesMapView`: `.task(id:)` driver; stop on pin selection.
- [ ] `DeepTimeRuler.Needle`: `isPlaying`; linear glide unless Reduce Motion.
- Accept: plays from 10,000 BCE to now in ~22 s and stops at now. Dragging, "All eras" or tapping a pin stops it. Leaving the screen cancels it.

### Phase 3: Haptics
- [ ] Ruler selection haptic when `isDragging || needle.isPlaying`.
- [ ] Panel `.impact(weight: .medium)` when `standingCount` increases.
- [ ] VoiceOver announcement of the newly built site names during autoplay (VM exposes `newlyBuilt(from:to:) -> [Place]`).
- Accept: feel check on device (user). No haptic when standingCount decreases.

### Phase 4: Abandonment
- [ ] `Place.abandonedYear`, `PinPhase.abandoned`, `DeepTimeScale.phase(builtYear:abandonedYear:at:)`; update all callers (`PlacesMapViewModel.phase(for:)`, `PlaceDetailViewModel`, `PlaceQuickFacts` if it switches on the phase).
- [ ] `PlaceMarker` abandoned style + caption; keep the file ≤500 lines (extract `PlaceMarkerPhoto` if needed).
- [ ] Data: fill researched `abandonedYear` values with a source comment each.
- [ ] Optional: "Abandoned c. X" in `PlaceQuickFacts`.
- Accept: at 1000 BCE, Göbekli Tepe shows as abandoned; at today it looks normal; `HardcodedPlaceServiceTests` asserts `abandonedYear > builtYear` for every site.

### Phase 5: Meanwhile
- [ ] `HistoryEvent`, `HistoryEventService`, `HardcodedHistoryEventService` (~25 events, ≥1 per 500-yr tick where possible), mock, `AppDependencies`.
- [ ] VM loads events in `load()` (failure → `[]`); `meanwhile` computed via `DeepTimeScale.event(near:in:)`.
- [ ] New `Features/Map/Components/MeanwhileLine.swift` (footnote, secondary, `lineLimit(2)`, `.contentTransition(.opacity)`).
- [ ] L10n `L10n+History.swift` + catalog entries.
- Accept: at 3000 BCE shows an event; at today hidden; long text wraps to 2 lines at accessibility sizes.

Order rationale: 1 is pure logic and needs no deps; 2 needs the panel layout from 1; 3 builds on 2's `isPlaying`; 4 and 5 are independent model/content work.

## Testing Strategy

New/changed Swift Testing suites:
- `DeepTimeScaleTests`: `period(at:)` for each boundary (−10,000, −3,301/−3,300, nil → nil); periods cover −10,000…now with no gap or overlap; `phase` with `abandonedYear` (before, at, after, nil year); `event(near:)` nearest, tie, outside window, empty list.
- `PlacesMapViewModelTests`:
  - `runAutoplay` with `.zero` interval from today → ends at `nil`, `isPlaying == false`, passes every tick (record via `withObservationTracking` or check the final state + count).
  - Autoplay from mid-timeline continues from there; from the last tick it restarts at −10,000.
  - `scrub`/`step`/`showAllEras`/`stopAutoplay` set `isPlaying = false`.
  - Cancellation: cancel the task running `runAutoplay` → `isPlaying == false`, no crash.
  - `jump(to:)` sets the snapped start tick; `currentPeriod` follows `selectedYear`.
  - `meanwhile` nil at today; events load failure doesn't fail places.
- `HardcodedPlaceServiceTests`: `abandonedYear` > `builtYear`; ids unique.
- New `HardcodedHistoryEventServiceTests`: years within the ruler range, ids unique, sorted.
- `TimelineLocalizationTests`: new keys resolve (follow the existing pattern).
- Manual (user, device): haptics feel, Reduce Motion, VoiceOver flow, dark mode, accessibility text sizes.
- Regression risk: the `phase` signature change touches the place detail; the ruler is shared with the place card (bands must default off there).

## Security and Privacy

No user data, network or permissions are involved. Haptics follow the system setting. Nothing to log.

## Migration and Rollout

- `abandonedYear` defaults to `nil`, so there's no data migration. The new `PlacesMapViewModel.init` param has a default interval; the new service is added to `AppDependencies.live/mock`.
- Ship each phase as its own commit; each one builds with zero warnings.

## Risks and Mitigations

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Inaccurate end dates or events | Med | High (credibility) | Source comment per value; `nil` when unsure; "approximate" wording; user review before merge |
| Old World periods mislead for Americas sites | Med | Med | Label as approximate; keep regional `Era` on place cards; Open Q1 |
| Too many haptics while playing | Med | Low | Selection only per tick (0.9 s apart); impact only on build |
| Autoplay fights user input | Low | Med | Any user input stops playback first |
| Panel too tall at accessibility sizes, covers map | Med | Med | Meanwhile `lineLimit(2)`; hide meanwhile at ≥ `.accessibility3`, or allow the panel to scroll |
| `ThroughTimePanel` grows past the limit | Low | Low | Extract `TimelinePlayButton`, `MeanwhileLine`, `TimelineSubtitle` |

## Open Questions

1. Period scheme: OK with an Old World scheme (Neolithic → Modern), or show no period name when the camera is over the Americas?
2. Abandoned pins at "today": normal (proposed), or show ruins everywhere?
3. Autoplay speed: resolved, 900 ms per 500 years (~22 s total).
4. Who verifies event and end-date content: you, or should I research each with sources in a follow-up?

## Sources

- Apple, SwiftUI `SensoryFeedback`: https://developer.apple.com/documentation/swiftui/sensoryfeedback (accessed 2026-12-06)
- Apple, `sensoryFeedback(_:trigger:condition:)`: https://developer.apple.com/documentation/swiftui/view/sensoryfeedback(_:trigger:condition:) (accessed 2026-12-06)
- Apple, `SensoryFeedback.impact(weight:intensity:)`: https://developer.apple.com/documentation/swiftui/sensoryfeedback/impact(weight:intensity:) (accessed 2026-12-06)
- Use Your Loaf, SwiftUI Sensory Feedback (variants overview): https://useyourloaf.com/blog/swiftui-sensory-feedback/ (accessed 2026-12-06)
- DAI "Tepe Telegrams", Göbekli Tepe backfilling: https://www.dainst.blog/the-tepe-telegrams/ (accessed 2026-12-06)
- Wikipedia, Göbekli Tepe (abandoned c. 8000 BCE, secondary): https://en.wikipedia.org/wiki/G%C3%B6bekli_Tepe (accessed 2026-12-06)
- Britannica, Indus civilization (c. 2500–1700 BCE): https://www.britannica.com/topic/Indus-civilization (accessed 2026-12-06)
- Harappa.com, Mohenjo-daro radiocarbon (final occupation 2200–1900 BCE in HR area): https://www.harappa.com/content/ancient-indus-valley-metropolis-1 (accessed 2026-12-06)
- World History Encyclopedia, Indus Valley: https://www.worldhistory.org/Indus_Valley/ (accessed 2026-12-06)
