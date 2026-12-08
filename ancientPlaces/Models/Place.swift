//
//  Place.swift
//  ancientPlaces
//

import CoreLocation
import Foundation

struct Place: Identifiable, Hashable, Sendable {
    /// Stable slug, e.g. "giza".
    let id: String
    let name: LocalizedStringResource
    let subtitle: LocalizedStringResource
    let summary: LocalizedStringResource
    let latitude: Double
    let longitude: Double
    let country: LocalizedStringResource
    let era: Era
    /// What the site mainly was, for search filters.
    let kind: PlaceKind
    /// Approximate construction year, signed: BCE negative (3000 BCE = -3000), CE positive.
    let builtYear: Int
    /// Approximate year the site fell out of use, signed. `nil` when it is still in use or the date is uncertain.
    var abandonedYear: Int? = nil
    let facts: [PlaceFact]
    let image: PlaceImage
    /// Photographer and license, shown below the photo.
    let imageCredit: LocalizedStringResource
    /// Optional line for the "In Deep Time" card, only where it is true for this site.
    var deepTimeNote: LocalizedStringResource? = nil
    /// Peoples who lived here, in display order.
    var peopleIds: [People.ID] = []
    /// Approximate heyday, signed years. `nil` when there is no clear peak (e.g. a single tomb).
    var peakYears: ClosedRange<Int>? = nil
    /// Year a lost site was found again by outsiders, e.g. 1911 for Machu Picchu. Only set together with `abandonedYear`.
    var rediscoveredYear: Int? = nil
    /// Sun sightlines the monument was built along. Empty when none is known.
    var solarAlignments: [SolarAlignment] = []

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

/// Identity is the id: `LocalizedStringResource` is not `Hashable`.
extension Place {
    static func == (lhs: Place, rhs: Place) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
