//
//  PilgrimPrimerViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

/// Primer sheet: explains Health access, lets the user pick a length, then begins the journey.
/// Counting starts at the moment of Begin, not at the start of the day.
@MainActor
@Observable
final class PilgrimPrimerViewModel {
    let routeID: PilgrimRoute.ID
    var length: JourneyLength = .standard

    private(set) var state: LoadState<PilgrimRoute> = .idle
    private(set) var isStarting = false
    private(set) var startError: AppError?
    /// The journey exists; the view dismisses the sheet.
    private(set) var didStart = false

    private let stepService: any StepService
    private let journeyStore: any JourneyStore
    private let contentService: any PilgrimContentService
    private let now: @Sendable () -> Date

    init(
        routeID: PilgrimRoute.ID,
        stepService: any StepService,
        journeyStore: any JourneyStore,
        contentService: any PilgrimContentService,
        now: @escaping @Sendable () -> Date = { .now }
    ) {
        self.routeID = routeID
        self.stepService = stepService
        self.journeyStore = journeyStore
        self.contentService = contentService
        self.now = now
    }

    func load() async {
        state = .loading
        do {
            state = .loaded(try await contentService.route(id: routeID))
        } catch is CancellationError {
            // Sheet closed.
        } catch {
            state = .failed(AppError(error))
        }
    }

    /// Asks for Health read access, then starts the journey. A journey that is already active
    /// is left alone (starting would abandon it), so the sheet just closes.
    func begin() async {
        guard !isStarting else { return }
        isStarting = true
        startError = nil
        defer { isStarting = false }
        do {
            try await stepService.requestAccess()
            if try journeyStore.activeJourney() == nil {
                _ = try journeyStore.start(routeID: routeID, length: length, startDate: now())
            }
            didStart = true
        } catch is CancellationError {
            // Sheet closed.
        } catch {
            startError = AppError(error)
        }
    }
}
