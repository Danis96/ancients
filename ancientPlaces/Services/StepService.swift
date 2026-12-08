//
//  StepService.swift
//  ancientPlaces
//

import Foundation
import HealthKit

/// Read-only step counts from Health. Step values are never stored by the app.
///
/// HealthKit hides read denial: a denied read looks exactly like "no steps".
/// So zero and empty results are normal values here, never errors.
protocol StepService: Sendable {
    /// False on devices without Health data (some iPads).
    var isAvailable: Bool { get }
    /// Shows the system Health prompt for reading step count. Does nothing visible if it was shown before.
    func requestAccess() async throws
    /// True while the Health prompt has not been shown yet.
    func needsAccessPrompt() async -> Bool
    /// Steps between the two dates, iPhone and Apple Watch de-duplicated.
    func totalSteps(from start: Date, to end: Date) async throws -> Int
    /// One entry per calendar day from the day of `start` up to `end`, zero-step days included.
    func dailySteps(from start: Date, to end: Date) async throws -> [DailySteps]
    /// Total steps since `start`, yielded now and again whenever Health gets new samples.
    /// Runs until the consuming task is cancelled.
    func stepUpdates(from start: Date) -> AsyncThrowingStream<Int, any Error>
}

/// HealthKit-backed steps, using the async query descriptors.
struct LiveStepService: StepService {
    private let store = HKHealthStore()

    var isAvailable: Bool { HKHealthStore.isHealthDataAvailable() }

    func requestAccess() async throws {
        guard isAvailable else { throw AppError.stepsUnavailable }
        do {
            try await store.requestAuthorization(toShare: [], read: [Self.stepType])
        } catch {
            throw Self.appError(for: error)
        }
    }

    func needsAccessPrompt() async -> Bool {
        guard isAvailable else { return false }
        do {
            return try await store.statusForAuthorizationRequest(toShare: [], read: [Self.stepType]) == .shouldRequest
        } catch {
            return false
        }
    }

    func totalSteps(from start: Date, to end: Date) async throws -> Int {
        guard isAvailable else { throw AppError.stepsUnavailable }
        guard end > start else { return 0 }
        let descriptor = HKStatisticsQueryDescriptor(
            predicate: Self.samples(from: start, to: end),
            options: .cumulativeSum
        )
        do {
            return Self.steps(in: try await descriptor.result(for: store))
        } catch let error as HKError where error.code == .errorNoData {
            return 0
        } catch {
            throw Self.appError(for: error)
        }
    }

    func dailySteps(from start: Date, to end: Date) async throws -> [DailySteps] {
        guard isAvailable else { throw AppError.stepsUnavailable }
        guard end > start else { return [] }
        let anchor = Calendar.current.startOfDay(for: start)
        let descriptor = HKStatisticsCollectionQueryDescriptor(
            predicate: Self.samples(from: start, to: end),
            options: .cumulativeSum,
            anchorDate: anchor,
            intervalComponents: DateComponents(day: 1)
        )
        do {
            let collection = try await descriptor.result(for: store)
            var days: [DailySteps] = []
            collection.enumerateStatistics(from: anchor, to: end) { statistics, _ in
                days.append(DailySteps(date: statistics.startDate, steps: Self.steps(in: statistics)))
            }
            return days
        } catch let error as HKError where error.code == .errorNoData {
            return []
        } catch {
            throw Self.appError(for: error)
        }
    }

    func stepUpdates(from start: Date) -> AsyncThrowingStream<Int, any Error> {
        let store = store
        let isAvailable = isAvailable
        return AsyncThrowingStream { continuation in
            guard isAvailable else {
                continuation.finish(throwing: AppError.stepsUnavailable)
                return
            }
            let task = Task {
                // Day buckets keep each update cheap; their sum is the journey total.
                let descriptor = HKStatisticsCollectionQueryDescriptor(
                    predicate: Self.samples(from: start, to: nil),
                    options: .cumulativeSum,
                    anchorDate: Calendar.current.startOfDay(for: start),
                    intervalComponents: DateComponents(day: 1)
                )
                do {
                    for try await result in descriptor.results(for: store) {
                        let total = result.statisticsCollection.statistics().reduce(0) { $0 + Self.steps(in: $1) }
                        continuation.yield(total)
                    }
                    continuation.finish()
                } catch is CancellationError {
                    continuation.finish()
                } catch let error as HKError where error.code == .errorNoData {
                    continuation.yield(0)
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: Self.appError(for: error))
                }
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }

    // MARK: - Helpers

    private static var stepType: HKQuantityType { HKQuantityType(.stepCount) }

    private static func samples(from start: Date, to end: Date?) -> HKSamplePredicate<HKQuantitySample> {
        .quantitySample(
            type: stepType,
            predicate: HKQuery.predicateForSamples(withStart: start, end: end, options: .strictStartDate)
        )
    }

    private static func steps(in statistics: HKStatistics?) -> Int {
        guard let sum = statistics?.sumQuantity() else { return 0 }
        return Int(sum.doubleValue(for: .count()).rounded())
    }

    /// Maps HealthKit errors to `AppError`. Cancellation passes through unchanged.
    private static func appError(for error: any Error) -> any Error {
        if error is CancellationError { return error }
        guard let healthError = error as? HKError else { return AppError(error) }
        switch healthError.code {
        case .errorHealthDataUnavailable, .errorHealthDataRestricted: return AppError.stepsUnavailable
        default: return AppError.generic
        }
    }
}
