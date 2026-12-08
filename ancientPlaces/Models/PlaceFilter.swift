//
//  PlaceFilter.swift
//  ancientPlaces
//

import Foundation

/// Search filters, shared by the search sheet and the map pins.
/// An empty set means "any": a place matches when it passes every non-empty set.
struct PlaceFilter: Equatable, Sendable {
    var eras: Set<Era> = []
    var kinds: Set<PlaceKind> = []
    var regions: Set<MapRegion> = []

    var isActive: Bool { !eras.isEmpty || !kinds.isEmpty || !regions.isEmpty }

    /// Number of chosen values across all filters, for the "Filters (3)" style badge.
    var count: Int { eras.count + kinds.count + regions.count }

    func matches(_ place: Place) -> Bool {
        (eras.isEmpty || eras.contains(place.era))
            && (kinds.isEmpty || kinds.contains(place.kind))
            && (regions.isEmpty || regions.contains(place.region))
    }

    mutating func toggle(_ era: Era) { eras.formSymmetricDifference([era]) }
    mutating func toggle(_ kind: PlaceKind) { kinds.formSymmetricDifference([kind]) }
    mutating func toggle(_ region: MapRegion) { regions.formSymmetricDifference([region]) }
}
