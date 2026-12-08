//
//  Obliquity.swift
//  ancientPlaces
//

import Foundation

/// Tilt of Earth's axis (obliquity of the ecliptic) for deep-time years.
///
/// Laskar (1986), as given in Meeus, *Astronomical Algorithms*, eq. 22.3. Valid for ±10,000 years around 2000 CE
/// (about 0.02″ over 1,000 years, a few arcseconds at the edges). Earlier years are clamped to the edge.
enum Obliquity {
    struct Value: Equatable, Sendable {
        let degrees: Double
        /// `true` when the year lies outside the formula's range and the edge value was used.
        let isClamped: Bool
    }

    /// Arcseconds, for U⁰ … U¹⁰ where U = Julian centuries from J2000 / 100.
    private static let coefficients: [Double] = [
        84_381.448, -4_680.93, -1.55, 1_999.25, -51.38, -249.67, -39.05, 7.12, 27.87, 5.79, 2.45
    ]

    /// `year` is signed like the rest of the app: 3000 BCE = -3000.
    static func at(year: Int) -> Value {
        let u = (Double(astronomicalYear(year)) - 2000) / 10_000
        let clamped = min(max(u, -1), 1)
        // Horner's rule, highest power first.
        let arcseconds = coefficients.reversed().reduce(0) { $0 * clamped + $1 }
        return Value(degrees: arcseconds / 3600, isClamped: clamped != u)
    }

    /// Astronomers count a year 0: 1 BCE = 0, 2 BCE = -1. The app has no year 0, so 0 is treated as 1 CE.
    static func astronomicalYear(_ year: Int) -> Int {
        year < 0 ? year + 1 : max(year, 1)
    }
}
