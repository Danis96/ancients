//
//  Route.swift
//  ancientPlaces
//

/// Push destinations. Pass IDs, not whole models.
enum Route: Hashable, Codable, Sendable {
    case placeDetail(id: Place.ID)
}
