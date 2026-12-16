# Shadow Clock Plan

**Status:** Implemented 2026-12-07 (Phases 1–3b; Phase 4 open)

**Deviations from the plan, as built**
- User-facing name is "Sun Path": `SheetDestination.sunPath(placeID:)`, `Features/SunPath/`, `L10n.SunPath`.
- Entry point is a `PlaceSunPathRow` card under "About", not a third `PlaceActions` button (three buttons don't fit side by side, so they would always stack).
- `GeoMath` was dropped: the rays are drawn on screen (`SunRayLayer`), so no geographic endpoints are needed. `AngleMath` covers the angle helpers.
- The time scrubber covers the full 24 h, like the Weather app. Play Day runs from 30 min before sunrise to 30 min after sunset.
- Snapping uses a time window (10 min) instead of 1° of azimuth.
- Reduce Motion: season and year changes jump instead of sweeping. Play Day still runs; its motion is slow and user-started.
- 120 Hz: `CADisableMinimumFrameDurationOnPhone` was added to `Config/Info-URLTypes.plist`, which is merged into the generated plist.
**Date:** 2026-12-07

## Objective

Let the user stand at a site in its own time. They pick a season and scrub through the day. A satellite map shows where the sun rises, where it sets and where it is now, drawn as rays from the site. Sites with a known alignment (Stonehenge, Newgrange) also show the monument's axis, so the alignment is *proven*, not just claimed in a fact row.

## Scope

- A pure-Swift solar model: obliquity for deep dates, declination, and sun azimuth/altitude by local solar time, plus sunrise/sunset azimuth.
- A new optional `SolarAlignment` on `Place`, filled for a small, sourced set of sites.
- A new sheet `ShadowClockView` with its ViewModel, map rays, a season picker, a time-of-day scrubber, a year readout and an "off the axis by X°" readout.
- An entry point from the place detail (`PlaceActions`).
- L10n strings, Swift Testing tests and previews.

## Non-goals

- Shadows cast in 3D or terrain-accurate horizons (no DEM). A per-site horizon altitude constant is allowed.
- Moon or star alignments, and lunar standstills.
- Calendar dates for BCE years (see Research: the user picks seasons, not dates).
- Current-time and "today" sun tracking via location.
- Third-party astronomy packages.

## Current State

- `Models/Place.swift`: `latitude`, `longitude`, `builtYear` (signed, BCE negative), optional `peakYears`, `abandonedYear`. Has no alignment data.
- Alignment is only described in text: the Stonehenge summary (`L10n+Places.swift:30`), the Newgrange summary and `deepTimeNote` (`:85`, `:93`), the Abu Simbel "Sun alignment" fact (`L10n+PlacesAfricaOceania.swift:33`) and the Chichén Itzá equinox fact (`L10n+PlacesAmericas.swift:46`).
- Navigation: `Core/Navigation/SheetDestination.swift` cases carry `placeID` so Back returns to the place (`peopleDetail`, `religionDetail`). `SheetView.swift` builds ViewModels from `dependencies`.
- `Features/PlaceDetail/Components/PlaceActions.swift`: "Show in Time" and "Open in Maps", inside a `ViewThatFits`.
- `Core/Stores/TimelineStore.swift`: `selectedYear: Int?` is shared app-wide.
- Map overlays already exist (`Features/Map/Components/MapLayerContent.swift`, `HistoricRoute.lines`) using `MapPolyline` and `MapPoint`.
- Tests: `ancientPlacesTests/` uses Swift Testing, one file per ViewModel or model.

## Research Findings

**Facts**
- Laskar's (1986) obliquity polynomial, as given in Meeus *Astronomical Algorithms* eq. 22.3, takes `U = T/100` (T = Julian centuries from J2000). It is valid for |U| < 1, i.e. ±10,000 years around 2000 CE. Accuracy is ~0.02″ over 1,000 years and a few arcseconds at the limits. [Wikipedia: Axial tilt], [NASA CIPS obliq.pro].
- At 2000 CE obliquity ≈ 23.439°. Around 2500 BCE it is ≈ 23.9°, so solstice sunrise azimuths shift by roughly 0.5–1° at British latitudes. That is the effect worth showing.
- Newgrange: the lower limb of the sun leaves the roof-box at azimuth 137°42′ ± 5′ as seen from the chamber (Ray 1989, *Nature* 337). Once the obliquity change is applied, the alignment is within ~0.5° at construction. [Ray 1989], [newgrange.com].
- Stonehenge: the axis points to midsummer sunrise (NE) and midwinter sunset (SW). Ruggles notes that sightlines are precise to ~0.5° and relate to the first or last gleam, not the sun's centre. Historic England's reconstruction uses 2500 BC sun positions plus terrain. [Historic England], [RAS Stonehenge PDF].
- SwiftUI `MapPolyline` (iOS 17+) is `MapContent` inside `Map { }` and is styled with `.stroke`/`.strokeStyle`. That covers iOS 18. [Apple MapPolyline], [WWDC23 10043].

**Conclusions**
- **Precession is not needed.** It moves the *calendar date* of a solstice, but not the solstice sun's azimuth. Azimuth depends only on latitude, declination (from obliquity and solar longitude) and the horizon. This corrects the original pitch ("precession correction").
- **Use seasons, not dates.** If the season is set by solar ecliptic longitude λ (0° = March equinox, 90° = June solstice …), there is no proleptic-calendar problem in 2500 BCE. Declination is δ = asin(sin ε · sin λ).
- **Use local apparent solar time, not clock time.** Hour angle H = 15° · (t − 12h). There are no time zones and no equation of time, and it matches how the monuments were built.
- Sunrise/sunset azimuth: cos A = (sin δ − sin h₀ sin φ) / (cos h₀ cos φ), with h₀ = −0.833° (refraction plus semidiameter) plus the site's horizon altitude.
- Sites older than ~8000 BCE (Göbekli Tepe, Jericho, Lepenski Vir era) are outside the polynomial's range. Clamp to the edge and label the result "approximate".

**Assumptions**
- Stonehenge axis azimuth ≈ 49.9° (NE) / 229.9° (SW) and horizon altitude ≈ 0.5°. **Check against Ruggles / Historic England before shipping.** The search did not return a clean figure.
- v1 alignment set: Stonehenge (June sunrise / Dec sunset) and Newgrange (Dec sunrise, 137.7°). Others (Abu Simbel, Chichén Itzá, Karnak, Machu Picchu Torreón) only once sourced. Until then they still get sun rays but no axis.

## Requirements

Functional
- Opens for **any** place. The axis line and offset readout appear only when `place.solarAlignment != nil`.
- The year defaults to `TimelineStore.selectedYear` if it is set, else `place.builtYear`. It can be changed with a stepper ("Built" / "Today" shortcuts).
- Season picker: March equinox, June solstice, September equinox, December solstice. It defaults to the alignment's season.
- The time scrubber runs from sunrise to sunset of the chosen day. It shows sun altitude, azimuth and local solar time.
- Readout: "Sun rises 0.4° left of the axis" when there is an alignment. A haptic (`.sensoryFeedback(.alignment, …)`) fires when the current sun azimuth crosses the axis within 0.5°.
- Handles "sun never rises" and "never sets" (|cos A| > 1). No current site triggers this, but the math must not produce NaN.

Non-functional
- Pure math is in a `Sendable` value type with no MapKit or SwiftUI imports, so it is fully unit-testable.
- Every file is ≤ 500 lines. `SheetView.swift` (75) grows by ~10.
- Apple-native look: `.imagery` map style, a thin system-orange sun ray, a dashed secondary-label axis, SF Symbols `sun.horizon`, `sunrise`, `sunset`. No glow and no gradients ([[design-apple-style]]).
- VoiceOver: the map is `accessibilityHidden`, and the readouts carry the information as text. The slider has `accessibilityValue` ("14:20 solar time, sun 32° high, south-west").

## Options Considered

1. **Pure-Swift simplified model (λ-based, Laskar obliquity).** Accepted. It is small (~150 lines), exact enough (≤0.1° versus the ~0.5° archaeological precision), testable, and needs no dependency.
2. **Full VSOP87 / NOAA SPA port.** Rejected. SPA is designed for −2000…6000 CE, and VSOP87 accuracy falls off over millennia. It adds 1000+ lines of coefficients for precision the use case cannot benefit from.
3. **Third-party package (e.g. SwiftAA).** Rejected. It needs approval (CLAUDE.md), adds a dependency risk, and still has the calendar problem for deep dates.
4. **Hard-coded azimuths per site and season.** Rejected. Scrubbing and the year change would not work, and it proves nothing.

## Recommended Approach

Option 1. Use a season set by solar longitude, local apparent solar time and Laskar obliquity, clamped to ±10,000 years. Draw rays with `MapPolyline` from the site to a point ~1.5 km away along the azimuth (great-circle destination formula), in a new full-height sheet.

## Architecture and Flow

```
PlaceActions ──"Sun Alignment"──▶ router.present(.shadowClock(placeID:))
SheetView ─▶ ShadowClockView(viewModel: ShadowClockViewModel(placeID, placeService, timeline))
ShadowClockViewModel (@MainActor @Observable)
  state: place, year, season, solarTime, loadState
  cached: dayModel: SolarDayModel (rebuilt on year/season change only: sunrise/sunset, 97-point arc, axis)
  per-frame derived: sun: SunPosition, axisOffset: Double?, isAligned: Bool
  uses ▶ SolarCalculator (pure, Sendable, static) ▶ Obliquity.laskar(year:)
  uses ▶ GeoMath.destination(from:azimuth:distance:) ▶ ray endpoints [MapPoint]
ShadowClockView ─▶ Components/ShadowClockMap (MapReader + SunRayLayer Canvas overlay)
                ─▶ Components/SunArcCard (drag scrubber), ShadowClockControls (season, year, play), AlignmentReadout, SunReadout
                ─▶ DayPlayer (TimelineView(.animation) driver, view-local @State)
```

- The calculator needs no DI because it is deterministic math. The ViewModel calls it directly, and tests cover it directly.
- Back: the toolbar's back button calls `router.present(.placeDetail(id:))`, the same pattern as `peopleDetail(placeID:)`.
- Deep link (optional, Phase 4): `ancientplaces://shadowclock/<placeID>`.

## Data and API Changes

- New `Models/SolarAlignment.swift`:
  - `struct SolarAlignment: Sendable, Hashable { let event: SolarEvent; let axisAzimuth: Double; let horizonAltitude: Double; let note: LocalizedStringResource }`
  - `enum SolarEvent: Sendable, CaseIterable { case marchEquinox, juneSolstice, septemberEquinox, decemberSolstice }`, each with `longitude` (0/90/180/270) and a `rising`/`setting` flag in the alignment.
  - Stonehenge needs two alignments → use `solarAlignments: [SolarAlignment]` (default `[]`) on `Place`, not an optional.
- `Models/Place.swift`: add `var solarAlignments: [SolarAlignment] = []` (+1 line, no init churn because it has a default).
- New `Core/Astronomy/Obliquity.swift`: `static func degrees(atYear:) -> (value: Double, isClamped: Bool)`. Converts the signed app year to astronomical numbering (BCE year −N → −N+1) and then to U.
- New `Core/Astronomy/SolarCalculator.swift`: `declination(longitude:obliquity:)`, `position(latitude:declination:hourAngle:) -> SunPosition(azimuth, altitude)`, `day(latitude:declination:horizon:) -> SolarDay` (enum: `.normal(sunrise, sunset, riseAz, setAz)`, `.polarDay`, `.polarNight`).
- New `Core/Astronomy/GeoMath.swift`: destination point on the sphere. It returns `MapPoint`.
- Data: `Services/HardcodedPlaceService.swift` (Stonehenge, Newgrange) gets `solarAlignments`. Each value has a source comment.

## UI and UX Changes

Goal: it should feel like a first-party Apple app (Weather's sun card plus Maps imagery), run at 120 Hz while scrubbing, and have no stutter when the season or year changes.

### Layout (`.large` detent, `interactiveDismissDisabled`, close + back buttons in the toolbar)
1. **Map hero (top ~55%)**: imagery `Map`, centred on the site, `interactionModes: [.pan, .zoom, .rotate]` (no pitch, see Ray layer).
2. **Sun arc card**: a Weather-style arc of the day's sun path across a horizon line, with a sun dot you can drag. Sunrise and sunset times sit at the ends. This is the main scrubber: drag the dot or the whole card.
3. **Controls card**: a segmented season `Picker`; the year row "2500 BCE" with a `−`/`+` stepper (±100 years, long-press repeats), plus a "Built" capsule button; a ▶︎ "Play Day" button.
4. **Readout**: `AlignmentReadout` "Midsummer sunrise · 0.4° from the axis", and below it a `LabeledContent` grid (solar time · altitude · direction). Footnote in `.footnote` `.secondary`.

### Ray layer: drawn on top of the map, not as `MapPolyline` (key smoothness decision)
- `MapPolyline` coordinates are re-diffed by MapKit on every change. Updating them 120×/s while scrubbing risks hitches, and the rays can't be animated.
- Instead: `MapReader { proxy in Map {…} .overlay { SunRayLayer } }`. `proxy.convert(site.coordinate, to: .local)` gives the site's screen point, and `onMapCameraChange(frequency: .continuous)` gives `camera.heading`.
- Because pitch is off, the map is a top-down projection, so a ray's on-screen angle = azimuth − heading. `SunRayLayer` is a `Canvas` drawing from the site point: sunrise and sunset rays, the current sun ray, the dashed axis, and a small sun glyph at the tip. It costs a few path strokes per frame.
- Angles are `Animatable` (`animatableData`), so season and year changes **sweep** the rays with `.smooth` springs instead of jumping. Interpolate along the shortest arc (wrap at 360°).
- The ray length is in points (~40% of the map's short side), so it reads well at any zoom.

### Motion
- **Scrub**: direct manipulation, no animation, 1:1 with the finger. On release, if the sun is within 1° of the axis, snap the sun onto the axis with `.snappy` and fire `.sensoryFeedback(.alignment)`. This is the "aha" moment.
- **Play Day**: `TimelineView(.animation)` drives solar time from sunrise to sunset over ~8 s with ease-in-out. Tapping it again pauses it. It stops automatically at the alignment moment, with a 0.6 s hold and a haptic, then continues.
- **Season change**: the arc path morphs (an animatable `Shape` with sampled points as `AnimatableVector`, or a cross-fade if that's simpler), the rays sweep, and the sun keeps its relative position in the day.
- **Year change**: the readout uses `contentTransition(.numericText(value:))` and the rays sweep by the small obliquity delta. That shows deep time changing the sky.
- **Light**: a map dimming overlay (`Color.black.opacity`) tied to sun altitude: 0 by day, ~0.35 at civil twilight. It is subtle, purposeful and system-like. No gradients and no glow.
- **Symbols**: `sunrise`/`sunset`/`sun.max` with `.contentTransition(.symbolEffect(.replace))` when the sun crosses the horizon.
- **Reduce Motion**: no sweep or morph (instant), Play Day jumps in steps of 1 h, haptics are kept.

### Performance rules
- The ViewModel caches a `SolarDayModel` per (year, season, site): sunrise, sunset, the arc sampled at 97 points, and the axis. It is rebuilt only when those inputs change (`didSet`), never per frame.
- Per frame, only `SolarCalculator.position(…)` runs (a few trig calls, < 1 µs).
- Observation is split so that a scrub does not re-render the whole sheet. `solarTime` is read only by `SunRayLayer`, `SunArcCard` and `SunReadout` (small leaf views). The controls card and map content don't read it.
- `Map` content stays static (one `Annotation` for the site). Nothing in the `Map { }` builder depends on time.
- 120 Hz: by default iPhone caps custom animations at 60 Hz. Add `CADisableMinimumFrameDurationOnPhone = YES` to the Info.plist (the project uses a generated plist, so add a small `Info.plist` or check whether an `INFOPLIST_KEY_` exists; **verify**).

### Accessibility and text
- The map and ray layer are `accessibilityHidden`. The sun arc is `accessibilityRepresentation { Slider }` with the value "14:20 solar time, sun 32° high, south-west", plus `accessibilityAdjustableAction` stepping 15 min.
- The alignment moment posts `AccessibilityNotification.Announcement`.
- Dynamic Type: the cards stack, the arc keeps a fixed aspect, and the readout grid uses `ViewThatFits` (row → column).
- States: loading (`ProgressView`), error (`ErrorView`), polar day or night (the arc card shows a text line and the rays are hidden).
- Localization: `Core/Localization/L10n+ShadowClock.swift`. Degrees use `.number.precision(.fractionLength(1))` + "°", compass words go through L10n (16-point), and the year uses the existing formatter in `L10n+Time.swift`.

## Implementation Phases

### Phase 1: Astronomy core (no UI)
- [ ] `Core/Astronomy/Obliquity.swift`: Laskar polynomial with clamping and year conversion.
- [ ] `Core/Astronomy/SolarCalculator.swift`: declination, position, day, with `SolarDay` and `SunPosition` types.
- [ ] `Core/Astronomy/GeoMath.swift`: destination point.
- [ ] `ancientPlacesTests/SolarCalculatorTests.swift`, `ObliquityTests.swift`, `GeoMathTests.swift`.
- Acceptance: the tests below pass, and the build has 0 warnings.

### Phase 2: Model and data
- [ ] `Models/SolarAlignment.swift`; add `solarAlignments` to `Place.swift`.
- [ ] Fill Stonehenge and Newgrange in `HardcodedPlaceService.swift` after checking the azimuths against the sources.
- [ ] Add a test to `HardcodedPlaceServiceTests.swift`: alignment azimuths are in 0..<360, and the computed solstice azimuth at `builtYear` is within 1.5° of the axis for both sites.
- Acceptance: the data test passes. This is the "proof" test.

### Phase 3: Feature screen (static first)
- [ ] `SheetDestination.shadowClock(placeID: Place.ID)`, plus the `SheetView` case.
- [ ] `Features/ShadowClock/ShadowClockViewModel.swift` (with the `SolarDayModel` cache), `ShadowClockView.swift`.
- [ ] `Components/ShadowClockMap.swift` (MapReader, heading tracking) + `Components/SunRayLayer.swift` (Canvas, animatable angles).
- [ ] `Components/SunArcCard.swift` (arc + drag), `ShadowClockControls.swift`, `AlignmentReadout.swift`, `SunReadout.swift`.
- [ ] `PlaceActions` button plus `PlaceDetailViewModel.openShadowClock()` (via the router), and update `PlaceDetailViewModelTests`.
- [ ] `L10n+ShadowClock.swift` and `.xcstrings` entries.
- [ ] Previews: Stonehenge, Newgrange, a place without an alignment (Giza), dark mode, `accessibility3`.
- [ ] `ancientPlacesTests/ShadowClockViewModelTests.swift`.
- Acceptance: the build passes with 0 warnings; the rays point the right way at heading 0 and after the map is rotated.

### Phase 3b: Motion polish
- [ ] Animatable ray angles with shortest-arc interpolation; season and year sweep.
- [ ] Arc morph on season change.
- [ ] `DayPlayer` (Play Day) with a pause at the alignment moment.
- [ ] Snap-to-axis on release, plus `.alignment` haptic and VoiceOver announcement.
- [ ] Altitude-based dimming, symbol replace transitions, Reduce Motion branches.
- [ ] 120 Hz Info.plist key (verify the build setting route).
- Acceptance (user, on device): the scrub follows the finger with no visible lag; Instruments shows no hitches while scrubbing or playing; Reduce Motion is honoured.

### Phase 4 (optional)
- [ ] Deep link `shadowclock/<id>` in `DeepLink.swift`, plus `AppRouterTests`.
- [ ] More sourced alignments (Abu Simbel, Chichén Itzá, Karnak, Machu Picchu).

## Testing Strategy

- `ObliquityTests`: year 2000 → 23.4393° ± 0.001; −2500 → 23.9° ± 0.05; −12000 → clamped, `isClamped == true`; BCE year conversion (−1 → astronomical 0).
- `SolarCalculatorTests`:
  - Equator, equinox: sunrise azimuth 90° ± 0.9 (refraction), sunset 270°, noon altitude ≈ 90°.
  - Declination at λ=90° equals ε. At λ=0 it equals 0.
  - Stonehenge latitude 51.18°, year 2000, June solstice: sunrise azimuth 49.26° ± 0.1 (flat horizon, h₀ = −0.833°; hand-checked). At −2500 with ε ≈ 23.93° → ≈ 48.3° flat, ≈ 49.1° with a 0.5° horizon; noon altitude ≈ 62.3°.
  - Latitude 70°, June → `.polarDay`; December → `.polarNight`, with no NaN.
  - Azimuth is always normalised to 0..<360.
- `GeoMathTests`: 1 km due north increases latitude by ≈ 0.008993°; azimuth 90° at the equator keeps latitude.
- `ShadowClockViewModelTests`: the default year comes from the timeline or `builtYear`; the default season comes from the alignment; the slider is clamped to sunrise…sunset; `axisOffset` is nil without an alignment; an unknown placeID → error state; `dayModel` is rebuilt on a year/season change and **not** on a solarTime change; `snapIfNearAxis()` snaps within 1° and not beyond.
- `AngleMathTests`: shortest-arc interpolation 350°→10° goes through 0°, not 180°; screen angle = azimuth − heading, normalised.
- Manual (user runs): ray directions look right on imagery for Stonehenge (the Avenue runs NE), VoiceOver reads the slider value, large-text layout, dark mode.
- Regression: `PlaceActions` layout at large sizes; existing `SheetView` cases are unchanged.

## Security and Privacy

None. The feature uses no location, no network and no user data.

## Migration and Rollout

The `Place` field is additive with a default, so there is no migration and existing data compiles unchanged. There is no feature flag. Roll back by removing the `PlaceActions` button.

## Risks and Mitigations

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Wrong axis azimuth in the data → the app "disproves" a famous alignment | Med | High | Phase 2 proof test plus a source comment per value; ship only Stonehenge and Newgrange first |
| Flat-horizon assumption shifts the sunrise azimuth by ~0.5–1° | High | Med | Per-site `horizonAltitude`; footnote in the UI |
| Users expect calendar dates | Med | Low | The season picker labels say "June solstice" and so on; the footnote explains solar time |
| Imagery ray is too short or long at different zoom levels | Med | Low | Fixed ~1.5 km length with the initial span tuned; the user can zoom |
| Göbekli Tepe outside the polynomial range | High | Low | Clamp plus an "approximate" label |
| Overlay drifts from the map during a fling or zoom (camera updates lag one frame) | Med | Med | `onMapCameraChange(frequency: .continuous)`; if it still lags, fall back to `MapPolyline` for the static rays and keep the overlay only for the moving sun ray |
| Arc morph is complex for little gain | Med | Low | Cross-fade fallback |
| 120 Hz key isn't settable through generated-plist build settings | Med | Low | Add a minimal `Info.plist` merged with the generated one |
| Binding crash with isolated closures (Swift 6.2.4) | Low | Med | Inline `Binding(get:set:)` in views, no helper ([[swift-binding-compiler-crash]]) |

## Open Questions

1. Should the button show for **every** place (sun rays only) or only for places with an alignment? Recommended: every place, because it's fun anywhere. The axis appears only where sourced.
2. Name: "Shadow Clock" (internal) versus the user-facing "Sun Alignment" or "Sun Path"?

## Sources

(accessed 2026-12-07)
- [Axial tilt: Wikipedia](https://www.wikipedia.org/wiki/Obliquity): Laskar polynomial accuracy and range.
- [NASA CIPS obliq.pro](https://cdaweb.gsfc.nasa.gov/pub/data/aim/cips/documentation/software/common/msgp4/obliq.pro): Laskar via Meeus, |T| ≤ 10 millennia.
- [Debian pluto-lunar obliqui2.cpp](https://sources.debian.org/src/pluto-lunar/0.0~git20180825.e34c1d1-1/obliqui2.cpp): alternative long-range obliquity (fallback reference).
- [Ray 1989, Nature 337: Newgrange winter solstice](https://ui.adsabs.harvard.edu/abs/1989Natur.337..343R/abstract): 137°42′ azimuth, the obliquity effect.
- [newgrange.com: solstice phenomenon](https://newgrange.com/stonelight20.htm): summary of Ray's figures.
- [Historic England: astronomical research at Stonehenge](https://cms.historicengland.org.uk/whats-new/research/astronomical-research-at-stonehenge): 2500 BC reconstruction with terrain.
- [RAS: Stonehenge PDF](https://www.ras.ac.uk/sites/default/files/2018-06/Stonehenge.LowRes.pdf): Ruggles on solstitial alignment precision.
- [Apple: MapPolyline](https://developer.apple.com/documentation/mapkit/mappolyline), [Apple: MapContent](https://developer.apple.com/documentation/mapkit/mapcontent), [WWDC23 Meet MapKit for SwiftUI](https://developer.apple.com/wwdc23/10043).
- Meeus, *Astronomical Algorithms* 2nd ed., ch. 13 (az/alt), ch. 15 (rise/set, h₀ = −0.833°), ch. 22 (eq. 22.3). Book; not accessed online. **Check the coefficients against it.**

## Addendum: Then and Today (implemented 2026-12-07)

The difference between deep time and today (~1°) was invisible on the map, so the screen now compares the two directly.
- A `Compare with Today` toggle replaces the `Today` button. It is disabled when the chosen year is the current year.
- The map draws today's rays as dotted orange "ghost" lines with ring tips. They fade in and out through `SunRayLayer.todayOpacity`, which is animatable.
- The `HorizonCard` / `HorizonRuler` zooms in on the horizon around the sightline (or plain sunrise when there is no axis). It shows the axis, the sun in the chosen year (filled), and the sun today (ring). The scale adapts smoothly so both fit. Bearings grow to the right, as seen facing the horizon.
- The shift text reads e.g. "Since 3200 BCE, the sunrise point has moved 1.4° north." plus "From the axis: 0.1° then, 1.4° today".
- The ViewModel gains `comparesToday`, `canCompare`, `isComparing`, `todayDeclination` and `horizonFocus: HorizonFocus`. `showToday()` was removed.
- Numbers: Newgrange 137.8° (3200 BCE) → 136.4° (today), 1.4° north. Stonehenge midsummer sunrise 49.3° → 50.5°, 1.1° south.
