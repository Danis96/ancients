//
//  JourneyStoreTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

/// Every test runs against the SwiftData store (in memory) and the in-memory mock, so both keep the same rules.
@MainActor
struct JourneyStoreTests {
    enum Kind: String, CaseIterable, CustomTestStringConvertible {
        case swiftData
        case inMemory

        var testDescription: String { rawValue }

        @MainActor
        func makeStore() throws -> any JourneyStore {
            switch self {
            case .swiftData: SwiftDataJourneyStore(container: try PilgrimModelContainer.make(inMemory: true))
            case .inMemory: InMemoryJourneyStore()
            }
        }
    }

    private let day0 = Date(timeIntervalSince1970: 1_800_000_000)
    private var day1: Date { day0.addingTimeInterval(86_400) }
    private var day2: Date { day0.addingTimeInterval(2 * 86_400) }

    @Test(arguments: Kind.allCases)
    func emptyStoreHasNoJourneys(kind: Kind) throws {
        let store = try kind.makeStore()

        #expect(try store.activeJourney() == nil)
        #expect(try store.completedJourneys().isEmpty)
    }

    @Test(arguments: Kind.allCases)
    func startCreatesTheActiveJourney(kind: Kind) throws {
        let store = try kind.makeStore()

        let started = try store.start(routeID: "silkRoad", length: .long, startDate: day0)
        let active = try #require(try store.activeJourney())

        #expect(active == started)
        #expect(active.routeID == "silkRoad")
        #expect(active.length == .long)
        #expect(active.startDate == day0)
        #expect(active.reached.isEmpty)
        #expect(!active.isCompleted)
    }

    @Test(arguments: Kind.allCases)
    func startingAgainKeepsOnlyOneActiveJourney(kind: Kind) throws {
        let store = try kind.makeStore()

        let first = try store.start(routeID: "silkRoad", length: .short, startDate: day0)
        let second = try store.start(routeID: "silkRoad", length: .standard, startDate: day1)

        let active = try #require(try store.activeJourney())
        #expect(active.id == second.id)
        #expect(active.id != first.id)
        #expect(try store.completedJourneys().isEmpty)
    }

    @Test(arguments: Kind.allCases)
    func markReachedKeepsOrderAndIsIdempotent(kind: Kind) throws {
        let store = try kind.makeStore()
        _ = try store.start(routeID: "silkRoad", length: .standard, startDate: day0)

        try store.markReached(waypointIDs: ["silkRoad.changan"], at: day0)
        try store.markReached(waypointIDs: ["silkRoad.lanzhou", "silkRoad.dunhuang", "silkRoad.kashgar"], at: day1)
        try store.markReached(waypointIDs: ["silkRoad.changan", "silkRoad.dunhuang"], at: day2)

        let reached = try #require(try store.activeJourney()).reached
        #expect(reached.map(\.waypointID) == ["silkRoad.changan", "silkRoad.lanzhou", "silkRoad.dunhuang", "silkRoad.kashgar"])
        #expect(reached.map(\.reachedAt) == [day0, day1, day1, day1])
        #expect(reached.allSatisfy { $0.storyReadAt == nil })
    }

    @Test(arguments: Kind.allCases)
    func markStoryReadSetsTheDateOnce(kind: Kind) throws {
        let store = try kind.makeStore()
        _ = try store.start(routeID: "silkRoad", length: .standard, startDate: day0)
        try store.markReached(waypointIDs: ["silkRoad.changan", "silkRoad.lanzhou"], at: day0)

        try store.markStoryRead(waypointID: "silkRoad.changan")
        let firstRead = try #require(try store.activeJourney()?.reached.first?.storyReadAt)
        try store.markStoryRead(waypointID: "silkRoad.changan")

        let reached = try #require(try store.activeJourney()).reached
        #expect(reached[0].storyReadAt == firstRead)
        #expect(reached[1].storyReadAt == nil)
    }

    @Test(arguments: Kind.allCases)
    func markStoryReadForAnUnreachedWaypointThrows(kind: Kind) throws {
        let store = try kind.makeStore()
        _ = try store.start(routeID: "silkRoad", length: .standard, startDate: day0)

        #expect(throws: AppError.notFound) {
            try store.markStoryRead(waypointID: "silkRoad.antioch")
        }
    }

    @Test(arguments: Kind.allCases)
    func completeMovesTheJourneyToCompleted(kind: Kind) throws {
        let store = try kind.makeStore()
        let started = try store.start(routeID: "silkRoad", length: .short, startDate: day0)
        try store.markReached(waypointIDs: ["silkRoad.changan"], at: day0)

        try store.complete(at: day2)

        #expect(try store.activeJourney() == nil)
        let completed = try store.completedJourneys()
        #expect(completed.map(\.id) == [started.id])
        #expect(completed.first?.completedAt == day2)
        #expect(completed.first?.reachedWaypointIDs == ["silkRoad.changan"])
    }

    @Test(arguments: Kind.allCases)
    func abandonEndsTheJourneyWithoutCompletingIt(kind: Kind) throws {
        let store = try kind.makeStore()
        _ = try store.start(routeID: "silkRoad", length: .short, startDate: day0)

        try store.abandon()

        #expect(try store.activeJourney() == nil)
        #expect(try store.completedJourneys().isEmpty)
    }

    @Test(arguments: Kind.allCases)
    func changesWithoutAnActiveJourneyThrowNotFound(kind: Kind) throws {
        let store = try kind.makeStore()

        #expect(throws: AppError.notFound) { try store.markReached(waypointIDs: ["silkRoad.changan"], at: day0) }
        #expect(throws: AppError.notFound) { try store.complete(at: day0) }
        #expect(throws: AppError.notFound) { try store.abandon() }
    }

    @Test(arguments: Kind.allCases)
    func completedJourneysAreNewestFirst(kind: Kind) throws {
        let store = try kind.makeStore()
        let first = try store.start(routeID: "silkRoad", length: .short, startDate: day0)
        try store.complete(at: day1)
        let second = try store.start(routeID: "silkRoad", length: .standard, startDate: day1)
        try store.complete(at: day2)
        _ = try store.start(routeID: "silkRoad", length: .long, startDate: day2)

        #expect(try store.completedJourneys().map(\.id) == [second.id, first.id])
        #expect(try store.activeJourney() != nil)
    }
}
