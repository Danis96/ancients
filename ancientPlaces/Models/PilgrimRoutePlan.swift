//
//  PilgrimRoutePlan.swift
//  ancientPlaces
//

import Foundation

/// Step costs of a route at a chosen journey length. Deterministic, so only the length is stored.
struct PilgrimRoutePlan: Hashable, Sendable {
    let route: PilgrimRoute
    let length: JourneyLength
    /// Steps per leg; `legCosts[i]` leads from waypoint `i` to `i + 1`. Sums to `totalSteps`.
    let legCosts: [Int]
    /// Steps needed to reach each waypoint, one per waypoint. The start is 0, the last is `totalSteps`.
    let cumulativeSteps: [Int]

    var totalSteps: Int { length.totalSteps }

    init(route: PilgrimRoute, length: JourneyLength) {
        self.route = route
        self.length = length
        let costs = LegCost.costs(legKm: route.legDistancesKm, totalSteps: length.totalSteps)
        legCosts = costs
        cumulativeSteps = route.waypoints.isEmpty ? [] : costs.reduce(into: [0]) { sums, cost in
            sums.append((sums.last ?? 0) + cost)
        }
    }
}
