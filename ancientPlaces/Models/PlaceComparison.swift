//
//  PlaceComparison.swift
//  ancientPlaces
//

import Foundation

/// Another site placed relative to the current one in time, e.g. "Stonehenge · 6,500 yrs later".
struct PlaceComparison: Identifiable, Hashable, Sendable {
    let place: Place
    /// Rounded distance in years.
    let years: Int
    /// True when `place` was built after the current site.
    let isLater: Bool

    var id: Place.ID { place.id }
}
