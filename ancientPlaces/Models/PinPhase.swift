//
//  PinPhase.swift
//  ancientPlaces
//

import Foundation

/// Where a site stands at the year the timeline is scrubbed to.
enum PinPhase: Equatable, Sendable {
    /// Already built. `age` is rounded for display.
    case standing(age: Int)
    /// Built within about a century of the selected year.
    case beingBuilt
    /// Not built yet. `yearsUntil` is rounded for display.
    case future(yearsUntil: Int)
    /// Built, then abandoned before the selected year. `yearsAgo` is rounded for display.
    case abandoned(yearsAgo: Int)
    /// Standing during the site's heyday (`Place.peakYears`). `age` is rounded for display.
    case peak(age: Int)
    /// Abandoned, and found again by the selected year. `year` is when it was rediscovered.
    case rediscovered(year: Int)

    /// Standing, at its height, or under construction. Counts toward "places standing".
    var isStanding: Bool {
        switch self {
        case .standing, .beingBuilt, .peak: true
        case .future, .abandoned, .rediscovered: false
        }
    }
}
