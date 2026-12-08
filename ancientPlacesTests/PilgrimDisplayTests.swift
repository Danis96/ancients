//
//  PilgrimDisplayTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

/// Derived values the Pilgrim views show: stops, leg, walked line, length estimates, story dates.
@MainActor
struct PilgrimDisplayTests {
    private let now = Date(timeIntervalSince1970: 1_800_000_000)
    private let route = HardcodedPilgrimContentService.silkRoad

    private func state(steps: Int, reached: [PilgrimWaypoint.ID]) -> PilgrimJourneyState {
        let plan = PilgrimRoutePlan(route: route, length: .standard)
        let journey = JourneyRecord(
            id: UUID(),
            routeID: route.id,
            length: .standard,
            startDate: now,
            reached: reached.enumerated().map { index, id in
                .init(waypointID: id, reachedAt: now.addingTimeInterval(Double(index) * 86_400))
            }
        )
        return PilgrimJourneyState(
            journey: journey,
            progress: PilgrimProgress(plan: plan, walkedSteps: steps),
            todaySteps: 0,
            daysOnTheRoad: 1,
            stepsHint: nil
        )
    }

    /// Steps halfway through the third leg (Dunhuang → Kashgar).
    private var midThirdLeg: Int {
        let cumulative = PilgrimRoutePlan(route: route, length: .standard).cumulativeSteps
        return (cumulative[2] + cumulative[3]) / 2
    }

    @Test func stopsAreReachedNextAndLocked() {
        let ids = route.waypoints.map(\.id)
        let journey = state(steps: midThirdLeg, reached: Array(ids.prefix(3)))

        let stops = journey.stops

        #expect(stops.count == route.waypoints.count)
        #expect(stops[0].status == .reached(now))
        #expect(stops[2].status == .reached(now.addingTimeInterval(2 * 86_400)))
        guard case .next(let fraction) = stops[3].status else {
            Issue.record("Kashgar should be next")
            return
        }
        #expect(abs(fraction - 0.5) < 0.01)
        #expect(stops[4].status == .locked(previous: route.waypoints[3]))
        #expect(stops.map(\.number) == Array(1...route.waypoints.count))
        #expect(journey.reachedCount == 3)
        #expect(journey.nextStopNumber == 4)
        #expect(journey.legStart == route.waypoints[2])
    }

    @Test func storedUnlockStaysReachedWhenStepsDrop() {
        let ids = route.waypoints.map(\.id)
        let journey = state(steps: 0, reached: Array(ids.prefix(3)))

        #expect(journey.stops[2].status == .reached(now.addingTimeInterval(2 * 86_400)))
        #expect(journey.reachedCount == 3)
        #expect(journey.reachedWaypointIDsInRouteOrder == Array(ids.prefix(3)))
    }

    @Test func walkedPathEndsAtPilgrim() {
        let ids = route.waypoints.map(\.id)
        let journey = state(steps: midThirdLeg, reached: Array(ids.prefix(3)))

        let path = journey.walkedPath

        #expect(path.count == 4)
        #expect(Array(path.prefix(3)) == route.waypoints.prefix(3).map(\.point))
        #expect(path.last == journey.progress.position)
    }

    @Test func completeJourneyHasNoNextStop() {
        let journey = state(steps: JourneyLength.standard.totalSteps, reached: route.waypoints.map(\.id))

        #expect(journey.nextStopNumber == nil)
        #expect(journey.stops.allSatisfy { if case .reached = $0.status { true } else { false } })
    }

    @Test func pickerFindsRouteOfPastJourney() {
        let picker = PilgrimPickerState(routes: [route], pastJourneys: [])

        #expect(picker.route(id: route.id) == route)
        #expect(picker.route(id: "nowhere") == nil)
    }

    @Test func routeOverlineNamesKindAndYears() {
        #expect(String(localized: HardcodedPilgrimContentService.silkRoad.overline) == "Trade Route · c. 130 BCE – 1450 CE")
        #expect(String(localized: HardcodedPilgrimContentService.tinRoute.overline) == "Trade Route · c. 2500–800 BCE")
        #expect(String(localized: HardcodedPilgrimContentService.austronesian.overline) == "Migration Route · c. 2500 BCE – 1500 CE")
    }

    @Test func onlyTheAustronesianRouteIsSplitAtTheAntimeridian() {
        #expect(HardcodedPilgrimContentService.silkRoad.mapLines.count == 1)
        #expect(HardcodedPilgrimContentService.tinRoute.mapLines.count == 1)
        #expect(HardcodedPilgrimContentService.austronesian.mapLines.count == 2)
    }

    @Test func lengthEstimatesWeeks() {
        #expect(JourneyLength.short.estimatedWeeks == 2)
        #expect(JourneyLength.standard.estimatedWeeks == 4)
        #expect(JourneyLength.long.estimatedWeeks == 8)
        #expect(JourneyLength.estimatedWeeksRange == 2...8)
    }

    // MARK: - Story sheet

    @Test func storyKnowsStopNumbersAndReachedDates() async throws {
        let store = InMemoryJourneyStore()
        _ = try store.start(routeID: route.id, length: .standard, startDate: now)
        let dunhuang = route.waypoints[2].id
        try store.markReached(waypointIDs: [dunhuang], at: now)
        let story = PilgrimStoryViewModel(
            routeID: route.id,
            waypointIDs: [dunhuang],
            contentService: MockPilgrimContentService(),
            journeyStore: store
        )

        await story.load()

        #expect(story.stopCount == 10)
        #expect(story.stopNumbers[dunhuang] == 3)
        #expect(story.reachedDates[dunhuang] == now)
    }

    @Test func storyReadsDatesFromCompletedJourney() async throws {
        let store = InMemoryJourneyStore()
        _ = try store.start(routeID: route.id, length: .standard, startDate: now)
        let antioch = try #require(route.waypoints.last).id
        try store.markReached(waypointIDs: [antioch], at: now)
        try store.complete(at: now)
        let story = PilgrimStoryViewModel(
            routeID: route.id,
            waypointIDs: [antioch],
            contentService: MockPilgrimContentService(),
            journeyStore: store
        )

        await story.load()

        #expect(story.reachedDates[antioch] == now)
    }
}
