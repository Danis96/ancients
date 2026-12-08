//
//  PlaceKind.swift
//  ancientPlaces
//

import Foundation

/// What a site mainly was. Used by the search filters.
enum PlaceKind: String, CaseIterable, Identifiable, Hashable, Sendable {
    case city
    case temple
    case tomb
    case megalith
    case geoglyph
    /// Palaces, amphitheatres, aqueducts and other monuments.
    case monument

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .city: L10n.PlaceKind.city
        case .temple: L10n.PlaceKind.temple
        case .tomb: L10n.PlaceKind.tomb
        case .megalith: L10n.PlaceKind.megalith
        case .geoglyph: L10n.PlaceKind.geoglyph
        case .monument: L10n.PlaceKind.monument
        }
    }

    var icon: String {
        switch self {
        case .city: "building.2"
        case .temple: "building.columns"
        case .tomb: "pyramid"
        case .megalith: "circle.dashed"
        case .geoglyph: "scribble.variable"
        case .monument: "laurel.leading"
        }
    }
}
