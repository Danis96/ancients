//
//  SunPathFormat.swift
//  ancientPlaces
//

import Foundation

/// Locale-aware text for angles, solar times and directions on the Sun Path screen.
enum SunPathFormat {
    /// "214°" or "0.6°".
    static func degrees(_ value: Double, fractionDigits: Int = 0) -> String {
        Measurement(value: value, unit: UnitAngle.degrees).formatted(
            .measurement(width: .narrow, numberFormatStyle: .number.precision(.fractionLength(fractionDigits)))
        )
    }

    /// Solar time in hours as "5:02", rounded to the minute.
    static func time(_ hours: Double) -> String {
        let minutes = Int((min(max(hours, 0), 24) * 60).rounded())
        return Duration.seconds(minutes * 60).formatted(.time(pattern: .hourMinute))
    }

    /// "214° SW".
    static func direction(_ azimuth: Double) -> String {
        let compass = String(localized: L10n.SunPath.compass(AngleMath.compassIndex(azimuth)))
        return String(localized: L10n.SunPath.directionValue(degrees(AngleMath.normalized(azimuth)), compass))
    }
}
