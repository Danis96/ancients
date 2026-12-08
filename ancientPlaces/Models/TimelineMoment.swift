//
//  TimelineMoment.swift
//  ancientPlaces
//

import Foundation

/// A famous moment the timeline can jump to, e.g. "Great Pyramid built" (2560 BCE).
struct TimelineMoment: Identifiable, Hashable, Sendable {
    let id: String
    /// Signed year (BCE negative). Approximate for prehistory.
    let year: Int
    let title: LocalizedStringResource
}

/// Identity is the id: `LocalizedStringResource` is not `Hashable`.
extension TimelineMoment {
    static func == (lhs: TimelineMoment, rhs: TimelineMoment) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
