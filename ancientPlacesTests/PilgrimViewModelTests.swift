//
//  PilgrimViewModelTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

@MainActor
struct PilgrimViewModelTests {
    private let start = Date(timeIntervalSince1970: 1_800_000_000)
    private let route = HardcodedPilgrimContentService.silkRoad
    private var plan: PilgrimRoutePlan { PilgrimRoutePlan(route: route, length: .standard) }
    private var ids: [PilgrimWaypoint.ID] { route.waypoints.map(\.id) }

    private var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        return calendar
    }

    private func makeViewModel(
        steps: MockStepService = MockStepService(),
        store: InMemoryJourneyStore,
        now: Date? = nil
    ) -> PilgrimViewModel {
        let date = now ?? start.addingTimeInterval(2 * 3_600)
        return PilgrimViewModel(
            stepService: steps,
            journeyStore: store,
            contentService: MockPilgrimContentService(),
            now: { date },
            calendar: calendar
        )
    }

    /// An active Standard Silk Road journey begun at `start`, start waypoint reached.
    private func storeWithJourney() -> InMemoryJourneyStore {
        let journey = JourneyRecord(
            id: UUID(),
            routeID: route.id,
            length: .standard,
            startDate: start,
            reached: [.init(waypointID: ids[0], reachedAt: start)]
        )
        return InMemoryJourneyStore(journeys: [journey])
    }

    private func activeState(_ viewModel: PilgrimViewModel) -> PilgrimJourneyState? {
        guard case .loaded(.active(let journey)) = viewModel.state else { return nil }
        return journey
    }

    // MARK: - Picker

    @Test func noJourneyShowsPickerWithEveryRoute() async {
        let viewModel = makeViewModel(store: InMemoryJourneyStore())

        await viewModel.load()

        let routes = HardcodedPilgrimContentService.routes
        #expect(routes.map(\.id) == ["silkRoad", "tinRoute", "austronesian"])
        #expect(viewModel.state == .loaded(.picker(PilgrimPickerState(routes: routes, pastJourneys: []))))
        #expect(viewModel.activeJourneyID == nil)
    }

    @Test func beginningInPrimerMakesActiveJourneyFromNow() async throws {
        let store = InMemoryJourneyStore()
        let now = start
        let primer = PilgrimPrimerViewModel(
            routeID: route.id,
            stepService: MockStepService(),
            journeyStore: store,
            contentService: MockPilgrimContentService(),
            now: { now }
        )
        primer.length = .short

        await primer.begin()
        let viewModel = makeViewModel(store: store, now: now)
        await viewModel.load()

        #expect(primer.didStart)
        let journey = try #require(activeState(viewModel))
        #expect(journey.journey.startDate == now)
        #expect(journey.journey.length == .short)
        // The start counts as reached at Begin, without an arrival sheet.
        #expect(journey.reachedWaypointIDs == [ids[0]])
        #expect(viewModel.pendingArrival == nil)
        #expect(journey.daysOnTheRoad == 1)
        #expect(journey.stepsHint == .startWalking)
    }

    // MARK: - Unlocks

    @Test func newUnlocksAreStoredOnce() async throws {
        let store = storeWithJourney()
        let viewModel = makeViewModel(steps: MockStepService(total: plan.cumulativeSteps[1]), store: store)

        await viewModel.load()
        #expect(viewModel.pendingArrival == PilgrimArrival(routeID: route.id, waypointIDs: [ids[1]]))
        viewModel.arrivalPresented()
        let firstReached = try #require(try store.activeJourney()).reached

        await viewModel.refresh()

        #expect(viewModel.pendingArrival == nil)
        #expect(try store.activeJourney()?.reached == firstReached)
        #expect(firstReached.map(\.waypointID) == [ids[0], ids[1]])
    }

    @Test func multipleUnlocksPresentOneSheetInRouteOrder() async throws {
        let store = storeWithJourney()
        let viewModel = makeViewModel(steps: MockStepService(total: plan.cumulativeSteps[3] + 10), store: store)

        await viewModel.load()

        #expect(viewModel.pendingArrival == PilgrimArrival(routeID: route.id, waypointIDs: [ids[1], ids[2], ids[3]]))
        #expect(try store.activeJourney()?.reached.map(\.waypointID) == Array(ids[0...3]))
        let journey = try #require(activeState(viewModel))
        #expect(journey.progress.nextWaypoint?.id == ids[4])
        #expect(journey.stepsHint == nil)
    }

    @Test func unpresentedArrivalsAreMergedIntoOneSheet() async {
        let steps = MockStepService(total: plan.cumulativeSteps[1], updates: [plan.cumulativeSteps[2]])
        let viewModel = makeViewModel(steps: steps, store: storeWithJourney())

        await viewModel.load()
        // More steps arrive before the first sheet was shown.
        await viewModel.observeSteps()

        #expect(viewModel.pendingArrival == PilgrimArrival(routeID: route.id, waypointIDs: [ids[1], ids[2]]))
    }

    @Test func droppingTotalKeepsUnlocks() async throws {
        let store = storeWithJourney()
        let before = makeViewModel(steps: MockStepService(total: plan.cumulativeSteps[2]), store: store)
        await before.load()

        // Health data deleted: the total falls back to zero.
        let after = makeViewModel(steps: MockStepService(total: 0), store: store)
        await after.load()

        let journey = try #require(activeState(after))
        #expect(journey.reachedWaypointIDs == Set(ids[0...2]))
        #expect(journey.progress.walkedSteps == 0)
        #expect(after.pendingArrival == nil)
        #expect(try store.activeJourney()?.reached.count == 3)
    }

    @Test func reachingTheEndCompletesTheJourney() async throws {
        let store = storeWithJourney()
        let viewModel = makeViewModel(steps: MockStepService(total: plan.totalSteps), store: store)

        await viewModel.load()

        guard case .loaded(.completed(let journey)) = viewModel.state else {
            Issue.record("Expected completed, got \(viewModel.state)")
            return
        }
        #expect(journey.journey.completedAt != nil)
        #expect(journey.reachedWaypointIDs == Set(ids))
        #expect(viewModel.pendingArrival?.waypointIDs == Array(ids.dropFirst()))
        #expect(try store.activeJourney() == nil)
        #expect(try store.completedJourneys().count == 1)

        // The summary stays on refresh, then the picker lists the finished journey.
        await viewModel.refresh()
        #expect(viewModel.activeJourneyID == nil)
        guard case .loaded(.completed) = viewModel.state else {
            Issue.record("Refresh left the summary")
            return
        }
        await viewModel.startAnotherJourney()
        guard case .loaded(.picker(let picker)) = viewModel.state else {
            Issue.record("Expected picker, got \(viewModel.state)")
            return
        }
        #expect(picker.pastJourneys.count == 1)
    }

    @Test func observingStepsUnlocksAndCompletes() async throws {
        let store = storeWithJourney()
        let updates = [0, plan.cumulativeSteps[1], plan.totalSteps]
        let viewModel = makeViewModel(steps: MockStepService(updates: updates), store: store)

        await viewModel.load()
        await viewModel.observeSteps()

        guard case .loaded(.completed) = viewModel.state else {
            Issue.record("Expected completed, got \(viewModel.state)")
            return
        }
        #expect(try store.completedJourneys().first?.reached.map(\.waypointID) == ids)
    }

    // MARK: - Errors and empty states

    @Test func unavailableHealthShowsUnavailable() async {
        let viewModel = makeViewModel(steps: MockStepService(isAvailable: false), store: storeWithJourney())

        await viewModel.load()

        #expect(viewModel.state == .loaded(.unavailable))
    }

    @Test func stepServiceErrorShowsError() async {
        let viewModel = makeViewModel(steps: MockStepService(error: .generic), store: storeWithJourney())

        await viewModel.load()

        #expect(viewModel.state == .failed(.generic))
    }

    @Test func zeroStepsIsNotAnError() async throws {
        let store = storeWithJourney()
        let justStarted = makeViewModel(store: store, now: start.addingTimeInterval(30 * 60))
        let anHourLater = makeViewModel(store: store, now: start.addingTimeInterval(PilgrimViewModel.healthHintDelay))

        await justStarted.load()
        await anHourLater.load()

        #expect(try #require(activeState(justStarted)).stepsHint == .startWalking)
        #expect(try #require(activeState(anHourLater)).stepsHint == .checkHealthAccess)
    }

    @Test func daysOnTheRoadCountsCalendarDays() async throws {
        let viewModel = makeViewModel(store: storeWithJourney(), now: start.addingTimeInterval(3 * 86_400))

        await viewModel.load()

        #expect(try #require(activeState(viewModel)).daysOnTheRoad == 4)
    }

    // MARK: - Abandon and deep link

    @Test func abandonGoesBackToPicker() async throws {
        let store = storeWithJourney()
        let viewModel = makeViewModel(store: store)
        await viewModel.load()

        await viewModel.abandon()

        #expect(try store.activeJourney() == nil)
        guard case .loaded(.picker) = viewModel.state else {
            Issue.record("Expected picker, got \(viewModel.state)")
            return
        }
    }

    @Test func deepLinkOpensPrimerOnlyWithoutActiveJourney() async {
        let picker = makeViewModel(store: InMemoryJourneyStore())
        let active = makeViewModel(store: storeWithJourney())
        await picker.load()
        await active.load()

        #expect(picker.primerRouteID(forDeepLink: route.id) == route.id)
        #expect(picker.primerRouteID(forDeepLink: "nowhere") == nil)
        #expect(active.primerRouteID(forDeepLink: route.id) == nil)
    }
}
