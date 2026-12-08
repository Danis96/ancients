//
//  RouteBounds.swift
//  ancientPlaces
//

import Foundation

/// Box around a line of points, taking the short way across the antimeridian, so a Pacific
/// route (Fiji → Tonga) is framed over 180°, not stretched around the globe.
struct RouteBounds: Equatable, Sendable {
    /// Centre, longitude normalized to -180..<180.
    let center: MapPoint
    let latitudeDelta: Double
    let longitudeDelta: Double

    /// `nil` for no points. `padding` scales both spans (1 = tight).
    init?(points: [MapPoint], padding: Double = 1.3) {
        guard let first = points.first else { return nil }
        // Unwrap longitudes so each step is the short way from the one before.
        var longitudes = [first.longitude]
        for point in points.dropFirst() {
            let previous = longitudes[longitudes.count - 1]
            longitudes.append(previous + AngleMath.signedDifference(from: previous, to: point.longitude))
        }
        let latitudes = points.map(\.latitude)
        let minLat = latitudes.min() ?? 0, maxLat = latitudes.max() ?? 0
        let minLon = longitudes.min() ?? 0, maxLon = longitudes.max() ?? 0
        center = MapPoint((minLat + maxLat) / 2, AngleMath.normalized((minLon + maxLon) / 2 + 180) - 180)
        latitudeDelta = min(180, (maxLat - minLat) * padding)
        longitudeDelta = min(360, (maxLon - minLon) * padding)
    }

    /// True when some step between consecutive points crosses the 180° meridian.
    static func crossesAntimeridian(_ points: [MapPoint]) -> Bool {
        MapPoint.segments(splittingAtAntimeridian: points).count > 1
    }
}
