//
//  Religion.swift
//  ancientPlaces
//

import Foundation

/// The beliefs of one people, as far as the evidence allows.
struct Religion: Identifiable, Hashable, Sendable {
    /// Stable slug, e.g. "egyptianReligion".
    let id: String
    let name: LocalizedStringResource
    /// Short label, e.g. "Polytheism". Same text as `People.religion`.
    let tradition: LocalizedStringResource
    let overview: LocalizedStringResource
    let evidence: EvidenceKind
    /// One sentence on where the evidence comes from.
    let evidenceNote: LocalizedStringResource
    /// Named gods, or sacred figures and symbols when no names survive.
    let figures: [SacredFigure]
    let practices: [ReligiousPractice]
    let afterlife: LocalizedStringResource
    /// What the evidence firmly shows.
    let established: [LocalizedStringResource]
    /// What scholars still argue about.
    let debated: [LocalizedStringResource]
    /// Places in the app linked to this belief system.
    let sacredPlaceIds: [Place.ID]
    let gallery: [ReligionImage]

    /// How we know what we know.
    enum EvidenceKind: Sendable, CaseIterable {
        /// Readable texts written by the believers.
        case texts
        /// A script exists but can't be read, so only images and objects speak.
        case undecipheredScript
        /// No writing at all: monuments, burials and objects only.
        case archaeology
    }
}

/// A god, or a sacred figure or symbol whose meaning is inferred.
struct SacredFigure: Identifiable, Sendable {
    let id: String
    let name: LocalizedStringResource
    let role: LocalizedStringResource
    /// SF Symbol name.
    let symbol: String
}

struct ReligiousPractice: Identifiable, Sendable {
    let id: String
    /// SF Symbol name.
    let symbol: String
    let title: LocalizedStringResource
    let detail: LocalizedStringResource
}

struct ReligionImage: Identifiable, Sendable {
    let id: String
    let image: PlaceImage
    let caption: LocalizedStringResource
    /// Photographer and license. Proper names and license codes, so not localized.
    let credit: String
}

/// Identity is the id: `LocalizedStringResource` is not `Hashable`.
extension Religion {
    static func == (lhs: Religion, rhs: Religion) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
