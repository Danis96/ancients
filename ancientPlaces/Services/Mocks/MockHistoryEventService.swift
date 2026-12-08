//
//  MockHistoryEventService.swift
//  ancientPlaces
//

import Foundation

/// Configurable history events for previews and tests.
struct MockHistoryEventService: HistoryEventService {
    enum Behavior: Sendable {
        case success([HistoryEvent])
        case failure(AppError)
    }

    let behavior: Behavior
    let moments: [TimelineMoment]

    init(
        behavior: Behavior = .success(HardcodedHistoryEventService.events),
        moments: [TimelineMoment] = HardcodedHistoryEventService.moments
    ) {
        self.behavior = behavior
        self.moments = moments
    }

    func fetchEvents() async throws -> [HistoryEvent] {
        switch behavior {
        case .success(let events): return events
        case .failure(let error): throw error
        }
    }

    /// Fails together with the events.
    func fetchMoments() async throws -> [TimelineMoment] {
        if case .failure(let error) = behavior { throw error }
        return moments
    }
}
