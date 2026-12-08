//
//  PlaceFact.swift
//  ancientPlaces
//

import Foundation

struct PlaceFact: Identifiable, Hashable, Sendable {
    let id: String
    /// SF Symbol name.
    let icon: String
    let title: LocalizedStringResource
    let value: LocalizedStringResource
}

/// Identity is the id: `LocalizedStringResource` is not `Hashable`.
extension PlaceFact {
    static func == (lhs: PlaceFact, rhs: PlaceFact) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
