//
//  LegCost.swift
//  ancientPlaces
//

import Foundation

/// Turns real leg distances into step costs.
///
/// A leg's share blends an equal part with its share of the distance, so short legs are not
/// over in a day and long ones do not drag for weeks:
/// `total × (0.5 × 1/legCount + 0.5 × legKm/routeKm)`, rounded to 500, at least 5,000.
/// The last leg takes the rounding remainder, so the legs always sum to the total.
enum LegCost {
    /// Mean Earth radius used for all route distances.
    static let earthRadiusKm = 6_371.0
    static let roundingStep = 500
    static let minimumCost = 5_000
    /// Weight of the equal share; the rest follows distance.
    static let equalShareWeight = 0.5

    /// Great-circle (haversine) distance in km.
    static func distanceKm(from start: MapPoint, to end: MapPoint) -> Double {
        let lat1 = AngleMath.radians(start.latitude)
        let lat2 = AngleMath.radians(end.latitude)
        let deltaLat = lat2 - lat1
        let deltaLon = AngleMath.radians(AngleMath.signedDifference(from: start.longitude, to: end.longitude))
        let a = sin(deltaLat / 2) * sin(deltaLat / 2)
            + cos(lat1) * cos(lat2) * sin(deltaLon / 2) * sin(deltaLon / 2)
        return 2 * earthRadiusKm * asin(min(1, sqrt(a)))
    }

    /// Step cost per leg, one per entry in `legKm`. Sums exactly to `totalSteps`.
    static func costs(legKm: [Double], totalSteps: Int) -> [Int] {
        guard !legKm.isEmpty else { return [] }
        let legCount = Double(legKm.count)
        let routeKm = legKm.reduce(0, +)
        let total = Double(totalSteps)

        var costs = legKm.dropLast().map { km in
            let distanceShare = routeKm > 0 ? km / routeKm : 1 / legCount
            let share = equalShareWeight / legCount + (1 - equalShareWeight) * distanceShare
            return max(minimumCost, rounded(total * share))
        }
        costs.append(totalSteps - costs.reduce(0, +))
        return costs
    }

    /// Rounds to the nearest `roundingStep`.
    static func rounded(_ steps: Double) -> Int {
        Int((steps / Double(roundingStep)).rounded()) * roundingStep
    }
}
