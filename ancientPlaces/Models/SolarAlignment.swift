//
//  SolarAlignment.swift
//  ancientPlaces
//

import Foundation

/// The four turning points of the solar year.
enum SolarEvent: String, CaseIterable, Identifiable, Hashable, Sendable {
    case marchEquinox
    case juneSolstice
    case septemberEquinox
    case decemberSolstice

    var id: Self { self }

    /// Solar ecliptic longitude in degrees. Same for every year, unlike a calendar date.
    var solarLongitude: Double {
        switch self {
        case .marchEquinox: 0
        case .juneSolstice: 90
        case .septemberEquinox: 180
        case .decemberSolstice: 270
        }
    }
}

/// A sightline a monument was built along, e.g. Stonehenge's axis to the midsummer sunrise.
struct SolarAlignment: Hashable, Sendable {
    let event: SolarEvent
    /// `true` for a sunrise sightline, `false` for a sunset one.
    let isRising: Bool
    /// Compass bearing of the monument's axis, clockwise from true north.
    let axisAzimuth: Double
    /// Geometric altitude of the sun's centre at the moment the sightline works (horizon height, which limb counts,
    /// refraction). `SolarCalculator.standardHorizon` for a flat horizon.
    let sightAltitude: Double
}
