//
//  PilgrimViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

/// Pilgrim tab: route picker, active journey and unlocks.
///
/// Steps are never stored: progress is recomputed from the Health total since the journey began.
/// Reached waypoints are stored once and never re-lock. New arrivals are exposed in `pendingArrival`;
/// the view presents the story sheet through `AppRouter` and calls `arrivalPresented()`.
@MainActor
@Observable
final class PilgrimViewModel {
    /// Zero steps for this long after Begin shows the Health access hint instead of "Start walking".
    static let healthHintDelay: TimeInterval = 60 * 60

    private(set) var state: LoadState<PilgrimScreenState> = .idle
    /// Waypoints reached since the last check that still need their story sheet.
    private(set) var pendingArrival: PilgrimArrival?

    private let stepService: any StepService
    private let journeyStore: any JourneyStore
    private let contentService: any PilgrimContentService
    private let now: @Sendable () -> Date
    private let calendar: Calendar

    init(
        stepService: any StepService,
        journeyStore: any JourneyStore,
        contentService: any PilgrimContentService,
        now: @escaping @Sendable () -> Date = { .now },
        calendar: Calendar = .current
    ) {
        self.stepService = stepService
        self.journeyStore = journeyStore
        self.contentService = contentService
        self.now = now
        self.calendar = calendar
    }

    /// The active journey's id, to restart step observation when it changes.
    var activeJourneyID: JourneyRecord.ID? {
        guard case .loaded(.active(let journey)) = state else { return nil }
        return journey.journey.id
    }

    // MARK: - Intents

    /// First load: shows a spinner unless something is already on screen.
    func load() async {
        switch state {
        case .idle, .failed: state = .loading
        case .loading, .loaded: break
        }
        await refresh()
    }

    /// Re-reads the journey and the Health total, stores new unlocks. On appear and on foreground.
    func refresh() async {
        guard stepService.isAvailable else {
            state = .loaded(.unavailable)
            return
        }
        // The summary stays until the user asks for the picker.
        if case .loaded(.completed) = state { return }
        do {
            guard let journey = try journeyStore.activeJourney() else {
                state = .loaded(.picker(try await pickerState()))
                return
            }
            let route = try await contentService.route(id: journey.routeID)
            let total = try await stepService.totalSteps(from: journey.startDate, to: now())
            let today = try await todaySteps(since: journey.startDate)
            try apply(total: total, todaySteps: today, route: route, journeyID: journey.id)
        } catch {
            fail(error)
        }
    }

    /// Follows the Health total while the screen is visible. Returns when the task is cancelled,
    /// the journey completes, or the stream ends.
    func observeSteps() async {
        guard case .loaded(.active(let current)) = state else { return }
        let journeyID = current.journey.id
        let route = current.route
        let startDate = current.journey.startDate
        do {
            for try await total in stepService.stepUpdates(from: startDate) {
                let today = try await todaySteps(since: startDate)
                try apply(total: total, todaySteps: today, route: route, journeyID: journeyID)
                guard activeJourneyID == journeyID else { return }
            }
        } catch {
            fail(error)
        }
    }

    /// Ends the active journey (kept in the store, not deleted) and goes back to the picker.
    func abandon() async {
        do {
            try journeyStore.abandon()
            pendingArrival = nil
            await refresh()
        } catch {
            fail(error)
        }
    }

    /// Leaves the completed summary for the route picker.
    func startAnotherJourney() async {
        if case .loaded(.completed) = state {
            state = .loading
        }
        await refresh()
    }

    /// The story sheet for `pendingArrival` is on screen.
    func arrivalPresented() {
        pendingArrival = nil
    }

    /// The route to open the primer for after `ancientplaces://pilgrim/<routeID>`.
    /// `nil` while a journey is active (starting one would abandon it) or for an unknown route.
    func primerRouteID(forDeepLink routeID: PilgrimRoute.ID) -> PilgrimRoute.ID? {
        guard case .loaded(.picker(let picker)) = state,
              picker.routes.contains(where: { $0.id == routeID }) else { return nil }
        return routeID
    }

    // MARK: - Unlocks

    /// Turns a Health total into progress, stores new unlocks once and completes the journey at the end.
    /// Synchronous on the main actor, so two refreshes can't store the same unlock twice.
    private func apply(total: Int, todaySteps: Int, route: PilgrimRoute, journeyID: JourneyRecord.ID) throws {
        // Abandoned or replaced while Health was answering: nothing to update.
        guard var journey = try journeyStore.activeJourney(), journey.id == journeyID else { return }

        let date = now()
        let plan = PilgrimRoutePlan(route: route, length: journey.length)
        let progress = PilgrimProgress(plan: plan, walkedSteps: total)
        let stored = journey.reachedWaypointIDs
        let newIDs = progress.reachedWaypointIDs.filter { !stored.contains($0) }

        if !newIDs.isEmpty {
            try journeyStore.markReached(waypointIDs: newIDs, at: date)
            journey = try journeyStore.activeJourney() ?? journey
            queueArrival(newIDs, route: route)
        }
        if progress.isComplete {
            try journeyStore.complete(at: date)
            journey.completedAt = date
        }

        let screen = PilgrimJourneyState(
            journey: journey,
            progress: progress,
            todaySteps: todaySteps,
            daysOnTheRoad: daysOnTheRoad(since: journey.startDate, at: date),
            stepsHint: stepsHint(total: total, startDate: journey.startDate, at: date)
        )
        state = .loaded(progress.isComplete ? .completed(screen) : .active(screen))
    }

    /// Adds newly reached waypoints to the sheet still waiting to be shown, so several unlocks
    /// make one sheet. The start waypoint is reached at Begin and needs no arrival sheet.
    private func queueArrival(_ newIDs: [PilgrimWaypoint.ID], route: PilgrimRoute) {
        let arrivals = newIDs.filter { $0 != route.waypoints.first?.id }
        guard !arrivals.isEmpty else { return }
        let waiting = pendingArrival?.routeID == route.id ? pendingArrival?.waypointIDs ?? [] : []
        pendingArrival = PilgrimArrival(routeID: route.id, waypointIDs: waiting + arrivals)
    }

    // MARK: - Helpers

    private func pickerState() async throws -> PilgrimPickerState {
        PilgrimPickerState(
            routes: try await contentService.fetchRoutes(),
            pastJourneys: try journeyStore.completedJourneys()
        )
    }

    /// Steps since midnight, or since Begin on the first day.
    private func todaySteps(since startDate: Date) async throws -> Int {
        let date = now()
        let from = max(calendar.startOfDay(for: date), startDate)
        return try await stepService.totalSteps(from: from, to: date)
    }

    private func daysOnTheRoad(since startDate: Date, at date: Date) -> Int {
        let days = calendar.dateComponents(
            [.day],
            from: calendar.startOfDay(for: startDate),
            to: calendar.startOfDay(for: date)
        ).day ?? 0
        return max(days, 0) + 1
    }

    private func stepsHint(total: Int, startDate: Date, at date: Date) -> PilgrimStepsHint? {
        guard total == 0 else { return nil }
        return date.timeIntervalSince(startDate) >= Self.healthHintDelay ? .checkHealthAccess : .startWalking
    }

    /// Zero steps is never an error. Missing Health data is its own state; cancellation is ignored.
    private func fail(_ error: any Error) {
        if error is CancellationError || Task.isCancelled { return }
        let appError = AppError(error)
        state = appError == .stepsUnavailable ? .loaded(.unavailable) : .failed(appError)
    }
}
