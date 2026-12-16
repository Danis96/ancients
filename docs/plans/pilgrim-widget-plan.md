# Pilgrim — "Next Stop" Widget Plan

**Status:** Not implemented (plan only). **Date:** 2026-12-07
**Parent:** [pilgrim-mode-plan.md](pilgrim-mode-plan.md), Phase 5 option

## Objective

A Home Screen / Lock Screen widget: route name, next stop ("Kashgar"), progress through the current leg, steps to go. Tap opens the Pilgrim tab.

## Constraints

| Fact | Source | Verified |
|---|---|---|
| A widget extension cannot show the HealthKit permission prompt; requesting from the extension fails (HK error 111). Authorization is granted to the app. | [Forum 653814](https://developer.apple.com/forums/thread/653814), [Authorizing access to health data](https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data) | ⚠ forum report + docs; not tested |
| Reading HealthKit from a widget extension is reported as unreliable; Lock Screen widgets run while the device is locked, when Health data is unreadable. | [Forum 780673](https://developer.apple.com/forums/thread/780673), [Forum 756794](https://developer.apple.com/forums/thread/756794), [Protecting user privacy](https://developer.apple.com/documentation/healthkit/protecting-user-privacy) | ⚠ forum reports |
| App and extension share on-device data through an **App Group** container. | [Configuring app groups](https://developer.apple.com/documentation/xcode/configuring-app-groups), [Forum 651458 (DTS)](https://developer.apple.com/forums/thread/651458) | ✓ search |
| SwiftData can open a store in an App Group: `ModelConfiguration(groupContainer: .identifier("group…"))`. | [ModelConfiguration](https://developer.apple.com/documentation/swiftdata/modelconfiguration) | ⚠ not re-read |
| Widgets update from a timeline; the app can ask for a reload with `WidgetCenter.shared.reloadTimelines(ofKind:)`. Reloads are budgeted by the system. | [Keeping a widget up to date](https://developer.apple.com/documentation/widgetkit/keeping-a-widget-up-to-date) | ⚠ not re-read |

**Conclusion:** the widget never reads HealthKit. The app writes a small snapshot; the widget only shows it.

## Design

- **App Group** `group.<bundle-id>.pilgrim` on app + widget targets.
- **Snapshot, not steps-at-rest:** `PilgrimWidgetSnapshot: Codable { routeName, nextStopName, nextStopNumber, stopCount, legFraction, updatedAt }` as JSON in the group container. ⚠ `legFraction` is derived from steps; it is still health-derived data. Keep only the fraction and stop names (no step counts, no daily totals) and the file with `.completeUntilFirstUserAuthentication` protection. Decide whether "steps to go" is shown; if yes, it is a step count at rest and the parent plan's "never store steps" rule must be revised (open question).
- Journey store stays in the app's own container (no migration). Moving the SwiftData store to the group would let the widget read stops, but adds a store migration for little gain: rejected.
- Writer: `PilgrimViewModel.refresh` (and the notification monitor, if built) writes the snapshot and calls `WidgetCenter.shared.reloadTimelines(ofKind: "PilgrimNextStop")`. Abandon/complete clears it.
- Widget: `StaticConfiguration`, families `.systemSmall`, `.accessoryRectangular`, `.accessoryCircular` (progress ring). Timeline: one entry, `.never` policy (the app pushes reloads). Empty state: "Begin a journey".
- `widgetURL(ancientplaces://pilgrim)` — existing deep link.
- Strings: widget target gets its own `Localizable.xcstrings` (or a shared localization package); keep `L10n` style.
- Freshness: show "Updated 2 h ago" style relative date when `updatedAt` is older than a few hours, since the widget only knows the last app refresh. With background delivery (notifications plan) the snapshot updates up to hourly.

## Tests

- `PilgrimWidgetSnapshotTests`: built from `PilgrimJourneyState`; nil for picker/completed; Codable round-trip.
- Writer test with an injected `SnapshotWriter` mock: refresh writes, abandon clears.
- Widget previews for each family, empty state, AX sizes, dark.

## App Review / privacy

- 5.1.3: health-derived values on the Lock Screen are visible to anyone holding the phone. ⚠ Default to stop name + ring only; step count off.
- Privacy manifest: the group file is on-device only; nothing collected.

## Risks

| Risk | Mitigation |
|---|---|
| Stale widget if the app is not opened | Relative "updated" date; pair with background delivery |
| Reload budget exhausted | Reload only when the next stop or leg fraction changes by ≥ 5 % |
| Health-derived data at rest | Fraction only, file protection, no step counts by default |

## Open questions

1. Show "steps to go" (stores a step count) or only the ring?
2. Ship together with unlock notifications (needed for freshness) or alone?
