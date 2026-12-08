//
//  PilgrimSheetViewModelTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

/// Primer and story sheets of Pilgrim Mode.
@MainActor
struct PilgrimSheetViewModelTests {
    private let now = Date(timeIntervalSince1970: 1_800_000_000)
    private let route = HardcodedPilgrimContentService.silkRoad

    private func makePrimer(steps: MockStepService = MockStepService(), store: InMemoryJourneyStore) -> PilgrimPrimerViewModel {
        let date = now
        return PilgrimPrimerViewModel(
            routeID: route.id,
            stepService: steps,
            journeyStore: store,
            contentService: MockPilgrimContentService(),
            now: { date }
        )
    }

    // MARK: - Primer

    @Test func primerLoadsRouteWithStandardLength() async {
        let primer = makePrimer(store: InMemoryJourneyStore())

        await primer.load()

        #expect(primer.state == .loaded(route))
        #expect(primer.length == .standard)
    }

    @Test func primerBeginStartsJourneyNow() async throws {
        let store = InMemoryJourneyStore()
        let primer = makePrimer(store: store)
        primer.length = .long

        await primer.begin()

        let journey = try #require(try store.activeJourney())
        #expect(journey.startDate == now)
        #expect(journey.length == .long)
        #expect(journey.routeID == route.id)
        #expect(primer.didStart)
        #expect(primer.startError == nil)
    }

    @Test func primerBeginWithoutHealthStartsNothing() async throws {
        let store = InMemoryJourneyStore()
        let primer = makePrimer(steps: MockStepService(isAvailable: false), store: store)

        await primer.begin()

        #expect(try store.activeJourney() == nil)
        #expect(primer.startError == .stepsUnavailable)
        #expect(!primer.didStart)
    }

    @Test func primerBeginKeepsActiveJourney() async throws {
        let store = InMemoryJourneyStore()
        let existing = try store.start(routeID: route.id, length: .short, startDate: now.addingTimeInterval(-86_400))
        let primer = makePrimer(store: store)

        await primer.begin()

        #expect(try store.activeJourney() == existing)
        #expect(primer.didStart)
    }

    @Test func primerUnknownRouteFails() async {
        let primer = PilgrimPrimerViewModel(
            routeID: "nowhere",
            stepService: MockStepService(),
            journeyStore: InMemoryJourneyStore(),
            contentService: MockPilgrimContentService()
        )

        await primer.load()

        #expect(primer.state == .failed(.notFound))
    }

    // MARK: - Story

    @Test func storyListsWaypointsInRouteOrder() async {
        let ids = route.waypoints.map(\.id)
        let story = PilgrimStoryViewModel(
            routeID: route.id,
            waypointIDs: [ids[3], ids[1]],
            contentService: MockPilgrimContentService(),
            journeyStore: InMemoryJourneyStore()
        )

        await story.load()

        #expect(story.state == .loaded([route.waypoints[1], route.waypoints[3]]))
    }

    @Test func storyMarksRead() async throws {
        let store = InMemoryJourneyStore()
        _ = try store.start(routeID: route.id, length: .standard, startDate: now)
        let waypointID = route.waypoints[1].id
        try store.markReached(waypointIDs: [waypointID], at: now)
        let story = PilgrimStoryViewModel(
            routeID: route.id,
            waypointIDs: [waypointID],
            contentService: MockPilgrimContentService(),
            journeyStore: store
        )

        story.markRead(waypointID)

        #expect(try store.activeJourney()?.reached.first?.storyReadAt != nil)
    }

    @Test func storyUnknownWaypointsFail() async {
        let story = PilgrimStoryViewModel(
            routeID: route.id,
            waypointIDs: ["silkRoad.nowhere"],
            contentService: MockPilgrimContentService(),
            journeyStore: InMemoryJourneyStore()
        )

        await story.load()

        #expect(story.state == .failed(.notFound))
    }
}
