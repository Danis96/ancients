//
//  SwiftDataJourneyStore.swift
//  ancientPlaces
//

import Foundation
import SwiftData

/// `JourneyStore` on the container's main context. Returns `JourneyRecord` values only.
@MainActor
final class SwiftDataJourneyStore: JourneyStore {
    /// Kept alive here: a `ModelContext` does not retain its container, and fetching
    /// after the container is freed traps (`EXC_BREAKPOINT` in `fetch`).
    private let container: ModelContainer
    private let context: ModelContext

    init(container: ModelContainer) {
        self.container = container
        context = container.mainContext
    }

    func activeJourney() throws -> JourneyRecord? {
        try activeModel().map(Self.record)
    }

    func start(routeID: PilgrimRoute.ID, length: JourneyLength, startDate: Date) throws -> JourneyRecord {
        if let active = try activeModel() {
            active.abandonedAt = startDate
        }
        let journey = Journey(id: UUID(), routeID: routeID, lengthRaw: length.rawValue, startDate: startDate)
        context.insert(journey)
        try context.save()
        return Self.record(journey)
    }

    func markReached(waypointIDs: [PilgrimWaypoint.ID], at date: Date) throws {
        let journey = try requireActive()
        var known = Set(journey.reached.map(\.waypointID))
        var sequence = (journey.reached.map(\.sequence).max() ?? -1) + 1
        for waypointID in waypointIDs where !known.contains(waypointID) {
            let reached = ReachedWaypoint(waypointID: waypointID, reachedAt: date, sequence: sequence)
            journey.reached.append(reached)
            known.insert(waypointID)
            sequence += 1
        }
        try context.save()
    }

    func markStoryRead(waypointID: PilgrimWaypoint.ID) throws {
        let journey = try requireActive()
        guard let reached = journey.reached.first(where: { $0.waypointID == waypointID }) else {
            throw AppError.notFound
        }
        if reached.storyReadAt == nil {
            reached.storyReadAt = .now
            try context.save()
        }
    }

    func complete(at date: Date) throws {
        try requireActive().completedAt = date
        try context.save()
    }

    func abandon() throws {
        try requireActive().abandonedAt = .now
        try context.save()
    }

    func completedJourneys() throws -> [JourneyRecord] {
        let descriptor = FetchDescriptor<Journey>(
            predicate: #Predicate { $0.completedAt != nil },
            sortBy: [SortDescriptor(\.completedAt, order: .reverse)]
        )
        return try context.fetch(descriptor).map(Self.record)
    }

    // MARK: - Helpers

    private func activeModel() throws -> Journey? {
        var descriptor = FetchDescriptor<Journey>(
            predicate: #Predicate { $0.completedAt == nil && $0.abandonedAt == nil },
            sortBy: [SortDescriptor(\.startDate, order: .reverse)]
        )
        descriptor.fetchLimit = 1
        return try context.fetch(descriptor).first
    }

    private func requireActive() throws -> Journey {
        guard let journey = try activeModel() else { throw AppError.notFound }
        return journey
    }

    private static func record(_ journey: Journey) -> JourneyRecord {
        JourneyRecord(
            id: journey.id,
            routeID: journey.routeID,
            length: JourneyLength(rawValue: journey.lengthRaw) ?? .standard,
            startDate: journey.startDate,
            reached: journey.reached
                .sorted { $0.sequence < $1.sequence }
                .map { JourneyRecord.ReachedWaypoint(waypointID: $0.waypointID, reachedAt: $0.reachedAt, storyReadAt: $0.storyReadAt) },
            completedAt: journey.completedAt
        )
    }
}
