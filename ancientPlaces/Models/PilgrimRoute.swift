//
//  PilgrimRoute.swift
//  ancientPlaces
//

import Foundation

/// A route the user can walk with their steps. Has its own linear waypoint list,
/// because a `HistoricRoute` may branch into several legs.
struct PilgrimRoute: Identifiable, Hashable, Sendable {
    /// Same id as the matching `HistoricRoute`, e.g. "silkRoad".
    let id: HistoricRoute.ID
    let name: LocalizedStringResource
    /// Trade or migration, from the matching `HistoricRoute`; shown in the route card overline.
    let kind: HistoricRoute.Kind
    /// Signed years the historic route was in use (BCE negative).
    let years: ClosedRange<Int>
    /// Stops in walking order, start first.
    let waypoints: [PilgrimWaypoint]

    /// Great-circle length of each leg in km, one fewer than the waypoints.
    var legDistancesKm: [Double] {
        zip(waypoints, waypoints.dropFirst()).map { LegCost.distanceKm(from: $0.point, to: $1.point) }
    }

    /// Real great-circle length of the whole route in km. Shown as information only.
    var realDistanceKm: Double {
        legDistancesKm.reduce(0, +)
    }
}

extension PilgrimRoute {
    /// Takes id, name, kind and years from the map's route, so they never drift apart.
    init(historic: HistoricRoute, waypoints: [PilgrimWaypoint]) {
        self.init(
            id: historic.id,
            name: historic.name,
            kind: historic.kind,
            years: historic.startYear...historic.endYear,
            waypoints: waypoints
        )
    }

    static func == (lhs: PilgrimRoute, rhs: PilgrimRoute) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
