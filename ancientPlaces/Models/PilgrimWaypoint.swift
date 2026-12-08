//
//  PilgrimWaypoint.swift
//  ancientPlaces
//

import Foundation

/// A stop on a pilgrimage. Reaching it unlocks its story.
struct PilgrimWaypoint: Identifiable, Hashable, Sendable {
    /// Stable slug, e.g. "silkRoad.dunhuang". Stored in the journey once reached.
    let id: String
    let name: LocalizedStringResource
    /// Short story shown on arrival. `nil` until the story is written.
    var story: LocalizedStringResource? = nil
    let point: MapPoint
    /// Matching site in the place catalog, for "Show on Map". `nil` when the app has no such place.
    var placeID: Place.ID? = nil
}

extension PilgrimWaypoint {
    static func == (lhs: PilgrimWaypoint, rhs: PilgrimWaypoint) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
