//
//  DailySteps.swift
//  ancientPlaces
//

import Foundation

/// Steps walked on one calendar day. Read from Health on demand, never stored.
struct DailySteps: Identifiable, Hashable, Sendable {
    /// Start of the day in the user's calendar.
    let date: Date
    let steps: Int

    var id: Date { date }
}
