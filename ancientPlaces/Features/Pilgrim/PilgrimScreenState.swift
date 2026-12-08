//
//  PilgrimScreenState.swift
//  ancientPlaces
//

import Foundation

/// What the Pilgrim tab shows.
enum PilgrimScreenState: Equatable, Sendable {
    /// No active journey: pick a route.
    case picker(PilgrimPickerState)
    case active(PilgrimJourneyState)
    /// The last waypoint was just reached. Stays until the user starts another journey.
    case completed(PilgrimJourneyState)
    /// This device has no Health step data.
    case unavailable
}

struct PilgrimPickerState: Equatable, Sendable {
    let routes: [PilgrimRoute]
    /// Newest first.
    let pastJourneys: [JourneyRecord]
}

struct PilgrimJourneyState: Equatable, Sendable {
    var journey: JourneyRecord
    /// Built from the steps since `journey.startDate`. Its reached list can shrink if Health data
    /// is edited; use `reachedWaypointIDs` for what is unlocked.
    let progress: PilgrimProgress
    let todaySteps: Int
    /// 1 on the day the journey began.
    let daysOnTheRoad: Int
    /// Set only while no step has counted yet.
    let stepsHint: PilgrimStepsHint?

    var route: PilgrimRoute { progress.plan.route }
    var plan: PilgrimRoutePlan { progress.plan }
    /// Stored unlocks. They never re-lock, even if the Health total drops.
    var reachedWaypointIDs: Set<PilgrimWaypoint.ID> { journey.reachedWaypointIDs }
}

enum PilgrimStepsHint: Equatable, Sendable {
    /// The journey just began: "Start walking".
    case startWalking
    /// Still zero steps an hour after the start; Health read access may be off.
    case checkHealthAccess
}

/// Waypoints reached since the last check, to show in one story sheet.
struct PilgrimArrival: Equatable, Sendable {
    let routeID: PilgrimRoute.ID
    /// In route order.
    let waypointIDs: [PilgrimWaypoint.ID]
}
