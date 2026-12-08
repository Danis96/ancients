//
//  InMemoryJourneyStore.swift
//  ancientPlaces
//

import Foundation

/// `JourneyStore` kept in memory, for previews and tests. Same rules as `SwiftDataJourneyStore`.
@MainActor
final class InMemoryJourneyStore: JourneyStore {
    private struct Entry {
        var record: JourneyRecord
        var abandonedAt: Date?

        var isActive: Bool { record.completedAt == nil && abandonedAt == nil }
    }

    private var entries: [Entry]

    /// Seeds the store, e.g. with an active journey for a preview.
    nonisolated init(journeys: [JourneyRecord] = []) {
        entries = journeys.map { Entry(record: $0) }
    }

    func activeJourney() throws -> JourneyRecord? {
        activeIndex.map { entries[$0].record }
    }

    func start(routeID: PilgrimRoute.ID, length: JourneyLength, startDate: Date) throws -> JourneyRecord {
        if let index = activeIndex {
            entries[index].abandonedAt = startDate
        }
        let record = JourneyRecord(id: UUID(), routeID: routeID, length: length, startDate: startDate)
        entries.append(Entry(record: record))
        return record
    }

    func markReached(waypointIDs: [PilgrimWaypoint.ID], at date: Date) throws {
        let index = try requireActiveIndex()
        var known = entries[index].record.reachedWaypointIDs
        for waypointID in waypointIDs where !known.contains(waypointID) {
            entries[index].record.reached.append(.init(waypointID: waypointID, reachedAt: date))
            known.insert(waypointID)
        }
    }

    func markStoryRead(waypointID: PilgrimWaypoint.ID) throws {
        let index = try requireActiveIndex()
        guard let reachedIndex = entries[index].record.reached.firstIndex(where: { $0.waypointID == waypointID }) else {
            throw AppError.notFound
        }
        if entries[index].record.reached[reachedIndex].storyReadAt == nil {
            entries[index].record.reached[reachedIndex].storyReadAt = .now
        }
    }

    func complete(at date: Date) throws {
        entries[try requireActiveIndex()].record.completedAt = date
    }

    func abandon() throws {
        entries[try requireActiveIndex()].abandonedAt = .now
    }

    func completedJourneys() throws -> [JourneyRecord] {
        entries
            .map(\.record)
            .filter(\.isCompleted)
            .sorted { ($0.completedAt ?? .distantPast) > ($1.completedAt ?? .distantPast) }
    }

    // MARK: - Helpers

    /// Newest active journey, like the SwiftData store's fetch.
    private var activeIndex: Int? {
        entries.indices
            .filter { entries[$0].isActive }
            .max { entries[$0].record.startDate < entries[$1].record.startDate }
    }

    private func requireActiveIndex() throws -> Int {
        guard let index = activeIndex else { throw AppError.notFound }
        return index
    }
}
