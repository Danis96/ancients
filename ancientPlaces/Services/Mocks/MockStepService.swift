//
//  MockStepService.swift
//  ancientPlaces
//

import Foundation

/// Configurable steps for previews and tests. Defaults: available, prompt already shown, no steps.
struct MockStepService: StepService {
    var isAvailable = true
    var needsPrompt = false
    /// Returned by `totalSteps` for any range.
    var total = 0
    /// Returned by `dailySteps`, filtered to the requested range.
    var daily: [DailySteps] = []
    /// Yielded in order by `stepUpdates`, which then finishes.
    var updates: [Int] = []
    /// Thrown by every throwing call when set; `stepUpdates` throws it after yielding `updates`.
    var error: AppError?

    func requestAccess() async throws {
        try check()
    }

    func needsAccessPrompt() async -> Bool {
        isAvailable && needsPrompt
    }

    func totalSteps(from start: Date, to end: Date) async throws -> Int {
        try check()
        return total
    }

    func dailySteps(from start: Date, to end: Date) async throws -> [DailySteps] {
        try check()
        let firstDay = Calendar.current.startOfDay(for: start)
        return daily.filter { $0.date >= firstDay && $0.date < end }
    }

    func stepUpdates(from start: Date) -> AsyncThrowingStream<Int, any Error> {
        AsyncThrowingStream { continuation in
            guard isAvailable else {
                continuation.finish(throwing: AppError.stepsUnavailable)
                return
            }
            for value in updates {
                continuation.yield(value)
            }
            continuation.finish(throwing: error)
        }
    }

    private func check() throws {
        guard isAvailable else { throw AppError.stepsUnavailable }
        if let error { throw error }
    }
}
