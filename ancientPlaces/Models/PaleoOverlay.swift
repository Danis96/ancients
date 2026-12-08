//
//  PaleoOverlay.swift
//  ancientPlaces
//

import Foundation

/// Approximate ancient landscape drawn over today's map: land since lost to the sea, or deserts that were green.
struct PaleoOverlay: Identifiable, Sendable {
    enum Kind: Sendable {
        /// Dry land that is sea floor today (Doggerland, the Persian Gulf basin).
        case exposedLand
        /// Grassland and lakes where there is desert today (the Green Sahara).
        case greenLand
    }

    /// Stable slug, e.g. "doggerland".
    let id: String
    let name: LocalizedStringResource
    let kind: Kind
    /// Where the name is drawn.
    let labelPoint: MapPoint
    /// Outline, not closed (the first point is not repeated).
    let outline: [MapPoint]
    /// Signed years (BCE negative) the landscape existed, inclusive.
    let fromYear: Int
    let toYear: Int

    /// Shown only on the timeline, never "today".
    func isVisible(at year: Int?) -> Bool {
        guard let year else { return false }
        return fromYear <= year && year <= toYear
    }
}

extension PaleoOverlay: Equatable {
    static func == (lhs: PaleoOverlay, rhs: PaleoOverlay) -> Bool { lhs.id == rhs.id }
}
