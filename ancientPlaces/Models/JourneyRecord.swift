//
//  JourneyRecord.swift
//  ancientPlaces
//

import Foundation

/// A started pilgrimage as stored on the device. Holds no step counts:
/// progress is recomputed from Health steps since `startDate`.
struct JourneyRecord: Identifiable, Hashable, Sendable {
    struct ReachedWaypoint: Hashable, Sendable {
        let waypointID: PilgrimWaypoint.ID
        let reachedAt: Date
        /// When the arrival story was shown. `nil` while it is still unread.
        var storyReadAt: Date? = nil
    }

    let id: UUID
    let routeID: PilgrimRoute.ID
    let length: JourneyLength
    /// The moment the user tapped Begin. Only steps after it count.
    let startDate: Date
    /// In the order they were reached. Never removed, even if Health data changes later.
    var reached: [ReachedWaypoint] = []
    var completedAt: Date? = nil

    var reachedWaypointIDs: Set<PilgrimWaypoint.ID> { Set(reached.map(\.waypointID)) }
    var isCompleted: Bool { completedAt != nil }
}
