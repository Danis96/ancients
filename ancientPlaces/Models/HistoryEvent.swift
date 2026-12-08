//
//  HistoryEvent.swift
//  ancientPlaces
//

import Foundation

/// A world-history moment for the timeline's "Meanwhile" line.
struct HistoryEvent: Identifiable, Hashable, Sendable {
    let id: String
    /// Signed year (BCE negative). Approximate for prehistory.
    let year: Int
    let text: LocalizedStringResource

    /// How far from the selected year an event may be and still show.
    static let window = 250

    /// Event closest to `year`, within `window` years. `nil` for today or when nothing is close. Ties go to the earlier event.
    static func nearest(to year: Int?, in events: [HistoryEvent], window: Int = window) -> HistoryEvent? {
        guard let year else { return nil }
        return events
            .filter { abs($0.year - year) <= window }
            .min { lhs, rhs in
                let left = abs(lhs.year - year)
                let right = abs(rhs.year - year)
                return left == right ? lhs.year < rhs.year : left < right
            }
    }
}

/// Identity is the id: `LocalizedStringResource` is not `Hashable`.
extension HistoryEvent {
    static func == (lhs: HistoryEvent, rhs: HistoryEvent) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
