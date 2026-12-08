//
//  MockStepServiceTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

/// The mock's own rules, so ViewModel tests can rely on them.
struct MockStepServiceTests {
    private let start = Calendar.current.startOfDay(for: Date(timeIntervalSince1970: 1_800_000_000))

    @Test func dailyStepsAreFilteredToTheRange() async throws {
        let days = (0..<5).map { DailySteps(date: start.addingTimeInterval(Double($0) * 86_400), steps: 1_000 * $0) }
        let service = MockStepService(daily: days)

        let result = try await service.dailySteps(
            from: start.addingTimeInterval(86_400 + 3_600),
            to: start.addingTimeInterval(3 * 86_400)
        )

        #expect(result.map(\.steps) == [1_000, 2_000])
    }

    @Test func unavailableThrowsAndNeedsNoPrompt() async {
        let service = MockStepService(isAvailable: false, needsPrompt: true)

        #expect(await service.needsAccessPrompt() == false)
        await #expect(throws: AppError.stepsUnavailable) {
            _ = try await service.totalSteps(from: start, to: .now)
        }
    }

    @Test func stepUpdatesYieldValuesThenThrowTheConfiguredError() async {
        let service = MockStepService(updates: [10, 20], error: .generic)
        var received: [Int] = []

        await #expect(throws: AppError.generic) {
            for try await value in service.stepUpdates(from: start) {
                received.append(value)
            }
        }
        #expect(received == [10, 20])
    }
}
