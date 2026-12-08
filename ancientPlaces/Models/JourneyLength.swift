//
//  JourneyLength.swift
//  ancientPlaces
//

import Foundation

/// How many steps a pilgrimage takes. The same for every route; only the scale per km differs.
enum JourneyLength: String, CaseIterable, Codable, Sendable {
    case short
    case standard
    case long

    /// Steps from the first waypoint to the last.
    var totalSteps: Int {
        switch self {
        case .short: 100_000
        case .standard: 200_000
        case .long: 400_000
        }
    }
}
