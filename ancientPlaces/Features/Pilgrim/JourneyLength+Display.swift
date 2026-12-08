//
//  JourneyLength+Display.swift
//  ancientPlaces
//

import Foundation

extension JourneyLength {
    /// Steps a typical day adds up to, for the "about N weeks" estimate.
    static let typicalDailySteps = 7_500

    var title: LocalizedStringResource {
        switch self {
        case .short: L10n.Pilgrim.Length.short
        case .standard: L10n.Pilgrim.Length.standard
        case .long: L10n.Pilgrim.Length.long
        }
    }

    /// Whole weeks at `typicalDailySteps`, at least 1.
    var estimatedWeeks: Int {
        let days = Double(totalSteps) / Double(Self.typicalDailySteps)
        return max(1, Int((days / 7).rounded()))
    }

    /// Shortest to longest estimate, e.g. 2...8.
    static var estimatedWeeksRange: ClosedRange<Int> {
        let weeks = allCases.map(\.estimatedWeeks)
        return (weeks.min() ?? 1)...(weeks.max() ?? 1)
    }
}

extension PilgrimRoute {
    /// Real great-circle length, rounded, in the user's road unit (km or mi).
    var distanceText: String {
        Measurement(value: realDistanceKm, unit: UnitLength.kilometers).formatted(
            .measurement(width: .abbreviated, usage: .road, numberFormatStyle: .number.precision(.fractionLength(0)))
        )
    }
}
