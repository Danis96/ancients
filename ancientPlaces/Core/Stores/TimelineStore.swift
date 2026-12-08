//
//  TimelineStore.swift
//  ancientPlaces
//

import Foundation
import Observation

/// The year the deep-time ruler is scrubbed to. Shared by the map and the place card.
@MainActor
@Observable
final class TimelineStore {
    /// Signed year (BCE negative). `nil` means today.
    var selectedYear: Int?
    let scale: DeepTimeScale

    init(scale: DeepTimeScale = .live, selectedYear: Int? = nil) {
        self.scale = scale
        self.selectedYear = selectedYear
    }
}
