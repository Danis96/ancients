//
//  PilgrimProgress.swift
//  ancientPlaces
//

import Foundation

/// Where the pilgrim is after `walkedSteps` on a planned route. Pure, so it is cheap to rebuild on every step update.
struct PilgrimProgress: Hashable, Sendable {
    let plan: PilgrimRoutePlan
    /// Steps since the journey began, never negative.
    let walkedSteps: Int

    /// Waypoints whose cumulative cost is covered, in route order. The start is reached at 0 steps.
    let reachedWaypointIDs: [PilgrimWaypoint.ID]
    /// Leg being walked; `i` leads from waypoint `i` to `i + 1`. Stays on the last leg once complete.
    let currentLegIndex: Int
    /// 0...1 through the current leg.
    let fractionInLeg: Double
    /// Steps left to the next waypoint. 0 once complete.
    let stepsToNext: Int
    /// 0...1 of the whole journey. Format with `.percent`.
    let percentComplete: Double
    let isComplete: Bool
    /// Pilgrim marker, interpolated along the current leg.
    let position: MapPoint

    init(plan: PilgrimRoutePlan, walkedSteps: Int) {
        let steps = max(0, walkedSteps)
        let waypoints = plan.route.waypoints
        let costs = plan.legCosts
        let cumulative = plan.cumulativeSteps

        self.plan = plan
        self.walkedSteps = steps
        isComplete = steps >= plan.totalSteps
        percentComplete = plan.totalSteps > 0 ? min(1, Double(steps) / Double(plan.totalSteps)) : 1

        let reachedCount = cumulative.prefix { $0 <= steps }.count
        reachedWaypointIDs = waypoints.prefix(reachedCount).map(\.id)

        guard !costs.isEmpty else {
            currentLegIndex = 0
            fractionInLeg = 1
            stepsToNext = 0
            position = waypoints.first?.point ?? MapPoint(0, 0)
            return
        }

        let legIndex = min(max(reachedCount - 1, 0), costs.count - 1)
        currentLegIndex = legIndex
        if isComplete {
            fractionInLeg = 1
            stepsToNext = 0
        } else {
            let legCost = costs[legIndex]
            fractionInLeg = legCost > 0 ? Double(steps - cumulative[legIndex]) / Double(legCost) : 1
            stepsToNext = cumulative[legIndex + 1] - steps
        }
        position = Self.interpolate(
            from: waypoints[legIndex].point,
            to: waypoints[legIndex + 1].point,
            fraction: fractionInLeg
        )
    }

    /// Waypoint the pilgrim is walking towards. `nil` once complete.
    var nextWaypoint: PilgrimWaypoint? {
        guard !isComplete, currentLegIndex + 1 < plan.route.waypoints.count else { return nil }
        return plan.route.waypoints[currentLegIndex + 1]
    }

    /// Straight line in latitude/longitude, like the drawn route; takes the short way across the antimeridian.
    static func interpolate(from start: MapPoint, to end: MapPoint, fraction: Double) -> MapPoint {
        let latitude = start.latitude + (end.latitude - start.latitude) * fraction
        let longitude = start.longitude
            + AngleMath.signedDifference(from: start.longitude, to: end.longitude) * fraction
        return MapPoint(latitude, AngleMath.normalized(longitude + 180) - 180)
    }
}
