//
//  People.swift
//  ancientPlaces
//

import Foundation

/// A people (culture) that lived at one or more places.
struct People: Identifiable, Hashable, Sendable {
    /// Stable slug, e.g. "egyptians".
    let id: String
    let name: LocalizedStringResource
    let subtitle: LocalizedStringResource
    /// Approximate span, e.g. "c. 3100–30 BCE".
    let period: LocalizedStringResource
    let region: LocalizedStringResource
    let summary: LocalizedStringResource
    /// Short name of the belief system, e.g. "Polytheism" or "Unknown".
    let religion: LocalizedStringResource
    let religionSummary: LocalizedStringResource
    /// Opens the religion sheet.
    let religionID: Religion.ID
    /// Photo of an artifact or site that shows this people.
    let image: PlaceImage
    /// What the photo shows.
    let imageCaption: LocalizedStringResource
    /// Photographer and license. Proper names and license codes, so not localized.
    let imageCredit: String
}

/// Identity is the id: `LocalizedStringResource` is not `Hashable`.
extension People {
    static func == (lhs: People, rhs: People) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
