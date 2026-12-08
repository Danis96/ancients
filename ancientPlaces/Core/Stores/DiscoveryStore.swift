//
//  DiscoveryStore.swift
//  ancientPlaces
//

import Foundation
import Observation

/// Search filters and the last "Surprise Me" pick. Shared by the search sheet and the map.
@MainActor
@Observable
final class DiscoveryStore {
    var filter: PlaceFilter
    /// Last random pick, so the next "Surprise Me" shows a different site.
    var lastRandomPlaceID: Place.ID?

    init(filter: PlaceFilter = PlaceFilter(), lastRandomPlaceID: Place.ID? = nil) {
        self.filter = filter
        self.lastRandomPlaceID = lastRandomPlaceID
    }
}
