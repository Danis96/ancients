//
//  MapPoint.swift
//  ancientPlaces
//

import CoreLocation

/// Sendable latitude/longitude pair for drawn map layers.
struct MapPoint: Hashable, Sendable {
    let latitude: Double
    let longitude: Double

    init(_ latitude: Double, _ longitude: Double) {
        self.latitude = latitude
        self.longitude = longitude
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    /// Great-circle distance in meters.
    func distance(to other: MapPoint) -> Double {
        CLLocation(latitude: latitude, longitude: longitude)
            .distance(from: CLLocation(latitude: other.latitude, longitude: other.longitude))
    }

    /// Splits a line wherever it crosses the 180° meridian, so no piece is drawn the long way round the globe.
    /// Each crossing adds an end point at 180° (or -180°) and starts the next piece on the other side.
    static func segments(splittingAtAntimeridian points: [MapPoint]) -> [[MapPoint]] {
        guard var previous = points.first else { return [] }
        var segments: [[MapPoint]] = []
        var current = [previous]
        for point in points.dropFirst() {
            let delta = point.longitude - previous.longitude
            if abs(delta) > 180 {
                // Shortest way crosses the antimeridian: unwrap the next longitude, find where it meets ±180.
                let unwrapped = point.longitude + (delta > 0 ? -360 : 360)
                let edge: Double = unwrapped > previous.longitude ? 180 : -180
                let t = (edge - previous.longitude) / (unwrapped - previous.longitude)
                let latitude = previous.latitude + t * (point.latitude - previous.latitude)
                current.append(MapPoint(latitude, edge))
                segments.append(current)
                current = [MapPoint(latitude, -edge)]
            }
            current.append(point)
            previous = point
        }
        segments.append(current)
        return segments
    }
}
