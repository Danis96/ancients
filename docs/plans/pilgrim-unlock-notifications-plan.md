# Pilgrim — Unlock Notifications Plan

**Status:** Not implemented (plan only). **Date:** 2026-12-07
**Parent:** [pilgrim-mode-plan.md](pilgrim-mode-plan.md), Phase 5 option

## Objective

Tell the user "You reached Dunhuang" with a local notification when their steps unlock a stop while the app is closed, so the story is waiting when they open it.

## Constraints from Apple docs

| Fact | Source | Verified |
|---|---|---|
| Background delivery needs the entitlement `com.apple.developer.healthkit.background-delivery`; without it `enableBackgroundDelivery(for:frequency:withCompletion:)` fails. | [HKHealthStore.enableBackgroundDelivery](https://developer.apple.com/documentation/healthkit/hkhealthstore/enablebackgrounddelivery(for:frequency:withcompletion:)) | ✓ search, 2026-12-07 |
| `frequency` is a maximum: the system wakes the app at most once per period. On iOS, `stepCount` is capped at **hourly**, even if `.immediate` is asked. | same page, Discussion; [Forum 823699](https://developer.apple.com/forums/thread/823699) | ✓ |
| Background delivery works with `HKObserverQuery`. The update handler must call its completion handler on **every** path; otherwise HealthKit retries with backoff and eventually stops waking the app. | [HKObserverQuery](https://developer.apple.com/documentation/healthkit/hkobserverquery), [Executing observer queries](https://developer.apple.com/documentation/healthkit/executing-observer-queries), [Forum 801627](https://developer.apple.com/forums/thread/801627) | ✓ |
| Observer queries must be set up early at launch (app delegate `didFinishLaunching`), because a background launch runs no UI. | [Executing observer queries](https://developer.apple.com/documentation/healthkit/executing-observer-queries) | ⚠ not re-read; standard guidance |
| Health data is unreadable while the device is locked. A background wake on a locked phone may get `errorDatabaseInaccessible`. | [Protecting user privacy](https://developer.apple.com/documentation/healthkit/protecting-user-privacy) | ✓ (cited in parent plan) |
| Local notifications need `UNUserNotificationCenter.requestAuthorization(options:)`; ask in context. `.provisional` delivers quietly to Notification Center without a prompt. | [Asking permission to use notifications](https://developer.apple.com/documentation/usernotifications/asking-permission-to-use-notifications), [requestAuthorization](https://developer.apple.com/documentation/usernotifications/unusernotificationcenter/requestauthorization(options:completionhandler:)) | ✓ |
| Forum reports: background delivery is unreliable on some OS versions (watchOS 26, some iOS cases), delivery only on foreground. | [Forum 856115](https://developer.apple.com/forums/thread/856115), [807215](https://developer.apple.com/forums/thread/807215) | ⚠ user reports |

**Conclusion:** notifications are best-effort, at most hourly, and may be late. The in-app arrival sheet stays the source of truth.

## Design

- Entitlement: add `com.apple.developer.healthkit.background-delivery = true` to `ancientPlaces.entitlements` (HealthKit capability → "Background Delivery" checkbox).
- `StepService` gains `func enableUnlockUpdates(handler: @Sendable () async -> Void) async throws` (live: `HKObserverQuery` on `stepCount` + `enableBackgroundDelivery(.hourly)`), and `disableUnlockUpdates()` when no journey is active (`disableBackgroundDelivery`).
- New `PilgrimUnlockMonitor` (`@MainActor`, built in `AncientPlacesApp` via `UIApplicationDelegateAdaptor` so it registers at launch): on wake → active journey → `totalSteps` → `PilgrimProgress` → new waypoints vs stored → `markReached` → schedule one local notification ("You reached Dunhuang" / "You reached 3 stops") → **always** call the completion handler (use `defer`).
- Reuse the arrival logic from `PilgrimViewModel.refresh` (extract into a pure `PilgrimArrivalCalculator` so VM and monitor share it). Unlocks stay monotonic, so a later foreground refresh finds nothing new and shows no duplicate sheet; the sheet must still show unread stories (`storyReadAt == nil`).
- Locked device: if the read fails with "database inaccessible", do nothing and still complete; the next wake or foreground catches up.
- Notification tap → `ancientplaces://pilgrim` (existing deep link) → story sheet for unread arrivals.
- Permission: ask for notifications **after** the first arrival sheet ("Notify me when I reach the next stop?"), not in the primer. Consider `.provisional` instead of a prompt.
- Settings toggle in the Pilgrim toolbar menu; off disables background delivery.
- Content: notification text uses the stop name only, never step counts (keeps health data off the lock screen).

## App Review / privacy

- 5.1.3: health data only for the fitness feature; no step counts in notification text or logs. ⚠ Reviewers may ask why background delivery is needed: the answer is "to tell the user they reached a stop".
- 4.5.4: notifications must not be used for marketing; these are user-requested, feature-only. ⚠ verify current guideline wording at submission.
- Background-delivery entitlement must also be in the provisioning profile (Xcode capability does it).

## Tests

- `PilgrimArrivalCalculatorTests`: new IDs, none, several at once, completed journey.
- `PilgrimUnlockMonitorTests` with `MockStepService` + `InMemoryJourneyStore` + a mock notification scheduler: completion called on success, error and no-journey paths; one notification for several unlocks; no notification when nothing new.
- Manual on device: walk with the app killed, check the notification within ~1 h; locked phone; Watch-only steps.

## Risks

| Risk | Mitigation |
|---|---|
| Hourly cap / OS throttling → late or no notification | Copy says nothing about timing; foreground refresh is the truth |
| Completion handler missed → system stops waking app | `defer { completion() }`, tests for every path |
| Duplicate alert + sheet | Monitor stores the unlock first; sheet only shows unread |
| App Review asks about background health use | Clear toggle, explain in review notes |

## Open questions

1. Prompt or `.provisional`?
2. One notification per stop or a daily digest?
