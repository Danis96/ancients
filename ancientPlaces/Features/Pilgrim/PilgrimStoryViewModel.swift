//
//  PilgrimStoryViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

/// Story sheet for one or more reached waypoints, in route order.
@MainActor
@Observable
final class PilgrimStoryViewModel {
    let routeID: PilgrimRoute.ID
    let waypointIDs: [PilgrimWaypoint.ID]

    private(set) var state: LoadState<[PilgrimWaypoint]> = .idle
    /// Number of stops on the route, for "Stop 3 of 10". Set by `load()`.
    private(set) var stopCount = 0
    /// 1-based position of each loaded waypoint on the route.
    private(set) var stopNumbers: [PilgrimWaypoint.ID: Int] = [:]
    /// When each waypoint was reached, from the active journey or, once it is complete,
    /// the newest completed journey on this route. Missing if neither has it.
    private(set) var reachedDates: [PilgrimWaypoint.ID: Date] = [:]

    private let contentService: any PilgrimContentService
    private let journeyStore: any JourneyStore

    init(
        routeID: PilgrimRoute.ID,
        waypointIDs: [PilgrimWaypoint.ID],
        contentService: any PilgrimContentService,
        journeyStore: any JourneyStore
    ) {
        self.routeID = routeID
        self.waypointIDs = waypointIDs
        self.contentService = contentService
        self.journeyStore = journeyStore
    }

    func load() async {
        state = .loading
        do {
            let route = try await contentService.route(id: routeID)
            let wanted = Set(waypointIDs)
            let waypoints = route.waypoints.filter { wanted.contains($0.id) }
            stopCount = route.waypoints.count
            stopNumbers = Dictionary(
                route.waypoints.enumerated().map { ($1.id, $0 + 1) },
                uniquingKeysWith: { first, _ in first }
            )
            reachedDates = reachedDates(onRoute: route.id)
            state = waypoints.isEmpty ? .failed(.notFound) : .loaded(waypoints)
        } catch is CancellationError {
            // Sheet closed.
        } catch {
            state = .failed(AppError(error))
        }
    }

    /// Reached dates are display only, so a store error just leaves them out.
    private func reachedDates(onRoute routeID: PilgrimRoute.ID) -> [PilgrimWaypoint.ID: Date] {
        let active = (try? journeyStore.activeJourney()).flatMap { $0.routeID == routeID ? $0 : nil }
        let journey = active ?? (try? journeyStore.completedJourneys())?.first { $0.routeID == routeID }
        guard let journey else { return [:] }
        return Dictionary(journey.reached.map { ($0.waypointID, $0.reachedAt) }, uniquingKeysWith: { first, _ in first })
    }

    /// Records that the story was shown.
    func markRead(_ waypointID: PilgrimWaypoint.ID) {
        // Only the active journey keeps read dates; after the last stop the journey is complete and
        // the store has nothing to update (`notFound`). Read state is bookkeeping, so that is ignored.
        try? journeyStore.markStoryRead(waypointID: waypointID)
    }
}
