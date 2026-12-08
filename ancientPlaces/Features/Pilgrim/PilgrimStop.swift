//
//  PilgrimStop.swift
//  ancientPlaces
//

import Foundation

/// One stop in "The Road" list and on the journey map.
struct PilgrimStop: Identifiable, Equatable, Sendable {
    enum Status: Equatable, Sendable {
        /// Stored unlock; never re-locks.
        case reached(Date)
        /// The stop being walked towards, `fraction` 0...1 through the leg.
        case next(fraction: Double)
        /// Unlocks once `previous` is reached.
        case locked(previous: PilgrimWaypoint)
    }

    let waypoint: PilgrimWaypoint
    /// 1-based position on the route.
    let number: Int
    let status: Status

    var id: PilgrimWaypoint.ID { waypoint.id }
}

extension PilgrimJourneyState {
    /// Every waypoint in route order with its state. Reached comes from the stored unlocks,
    /// so a stop stays reached even if the Health total drops.
    var stops: [PilgrimStop] {
        let dates = Dictionary(
            journey.reached.map { ($0.waypointID, $0.reachedAt) },
            uniquingKeysWith: { first, _ in first }
        )
        let nextID = progress.nextWaypoint?.id
        let waypoints = route.waypoints
        return waypoints.enumerated().map { index, waypoint in
            let status: PilgrimStop.Status
            if let date = dates[waypoint.id] {
                status = .reached(date)
            } else if waypoint.id == nextID {
                status = .next(fraction: progress.fractionInLeg)
            } else {
                status = .locked(previous: waypoints[max(index - 1, 0)])
            }
            return PilgrimStop(waypoint: waypoint, number: index + 1, status: status)
        }
    }

    /// Stored unlocks on this route.
    var reachedCount: Int {
        route.waypoints.count { reachedWaypointIDs.contains($0.id) }
    }

    /// Stored unlocks in route order, for "Read the Stories Again".
    var reachedWaypointIDsInRouteOrder: [PilgrimWaypoint.ID] {
        route.waypoints.map(\.id).filter { reachedWaypointIDs.contains($0) }
    }

    /// Waypoint the current leg starts from.
    var legStart: PilgrimWaypoint? {
        let waypoints = route.waypoints
        return waypoints.indices.contains(progress.currentLegIndex) ? waypoints[progress.currentLegIndex] : nil
    }

    /// 1-based position of the next stop. `nil` once complete.
    var nextStopNumber: Int? {
        progress.nextWaypoint == nil ? nil : progress.currentLegIndex + 2
    }

    /// The line walked so far: finished legs plus the walked part of the current leg.
    var walkedPath: [MapPoint] {
        route.waypoints.prefix(progress.currentLegIndex + 1).map(\.point) + [progress.position]
    }
}

extension PilgrimPickerState {
    /// Route of a past journey, for its name.
    func route(id: PilgrimRoute.ID) -> PilgrimRoute? {
        routes.first { $0.id == id }
    }
}
