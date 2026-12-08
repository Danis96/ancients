//
//  HistoricRoute.swift
//  ancientPlaces
//

import Foundation

/// A trade or migration route drawn on the map while the timeline is inside its years.
/// Legs appear one by one, so an expansion grows as the timeline plays.
struct HistoricRoute: Identifiable, Sendable {
    enum Kind: Sendable {
        case trade
        case migration
    }

    struct Leg: Sendable {
        /// Signed year the leg was first used (BCE negative).
        let startYear: Int
        let points: [MapPoint]
    }

    /// Stable slug, e.g. "silkRoad".
    let id: String
    let name: LocalizedStringResource
    let kind: Kind
    /// Where the name is drawn.
    let labelPoint: MapPoint
    let legs: [Leg]
    /// Signed year the route fell out of use.
    let endYear: Int

    /// First year any leg was in use.
    var startYear: Int { legs.map(\.startYear).min() ?? endYear }

    /// Shown only on the timeline, never "today".
    func isVisible(at year: Int?) -> Bool {
        guard let year else { return false }
        return startYear <= year && year <= endYear
    }

    /// Lines to draw at `year`, already split at the antimeridian. Empty when the route is not visible.
    func lines(at year: Int?) -> [[MapPoint]] {
        guard let year, isVisible(at: year) else { return [] }
        return legs
            .filter { $0.startYear <= year }
            .flatMap { MapPoint.segments(splittingAtAntimeridian: $0.points) }
    }
}

extension HistoricRoute: Equatable {
    static func == (lhs: HistoricRoute, rhs: HistoricRoute) -> Bool { lhs.id == rhs.id }
}
