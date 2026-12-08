//
//  AppError.swift
//  ancientPlaces
//

import Foundation

enum AppError: LocalizedError, Equatable, Sendable {
    case network
    case notFound
    /// The device has no Health step data (`HKHealthStore.isHealthDataAvailable()` is false, or Health is restricted).
    case stepsUnavailable
    case generic

    /// Maps any raw error to an `AppError`.
    init(_ error: any Error) {
        if let appError = error as? AppError {
            self = appError
        } else if error is URLError {
            self = .network
        } else {
            self = .generic
        }
    }

    var errorDescription: String? {
        switch self {
        case .network: String(localized: L10n.Error.network)
        case .notFound: String(localized: L10n.Error.notFound)
        case .stepsUnavailable: String(localized: L10n.Error.stepsUnavailable)
        case .generic: String(localized: L10n.Error.generic)
        }
    }
}
