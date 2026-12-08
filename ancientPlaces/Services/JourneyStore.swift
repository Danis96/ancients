//
//  JourneyStore.swift
//  ancientPlaces
//

import Foundation

/// Saved pilgrimages. At most one journey is active (neither completed nor abandoned).
///
/// Calls that change the active journey throw `AppError.notFound` when there is none.
@MainActor
protocol JourneyStore: AnyObject, Sendable {
    func activeJourney() throws -> JourneyRecord?
    /// Starts a new journey. An already active journey is abandoned first (kept, not deleted).
    func start(routeID: PilgrimRoute.ID, length: JourneyLength, startDate: Date) throws -> JourneyRecord
    /// Adds the waypoints to the active journey, in the given order. Already reached ones are skipped.
    func markReached(waypointIDs: [PilgrimWaypoint.ID], at date: Date) throws
    /// Records that the waypoint's story was shown. The first read date is kept.
    func markStoryRead(waypointID: PilgrimWaypoint.ID) throws
    func complete(at date: Date) throws
    func abandon() throws
    /// Newest first.
    func completedJourneys() throws -> [JourneyRecord]
}
