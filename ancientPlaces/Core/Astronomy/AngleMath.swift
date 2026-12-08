//
//  AngleMath.swift
//  ancientPlaces
//

import Foundation

/// Degree helpers for compass bearings. All angles are in degrees.
enum AngleMath {
    static func radians(_ degrees: Double) -> Double { degrees * .pi / 180 }
    static func degrees(_ radians: Double) -> Double { radians * 180 / .pi }

    /// Wraps any angle into 0..<360.
    static func normalized(_ degrees: Double) -> Double {
        let value = degrees.truncatingRemainder(dividingBy: 360)
        return value < 0 ? value + 360 : value
    }

    /// Shortest signed turn from `from` to `to`, in -180..<180. Positive means clockwise.
    static func signedDifference(from: Double, to: Double) -> Double {
        let difference = normalized(to - from)
        return difference >= 180 ? difference - 360 : difference
    }

    /// Interpolates the shortest way round, so 350° → 10° passes 0°, not 180°.
    static func interpolate(from: Double, to: Double, fraction: Double) -> Double {
        normalized(from + signedDifference(from: from, to: to) * fraction)
    }

    /// Index into the 8 compass points N, NE, E, SE, S, SW, W, NW.
    static func compassIndex(_ azimuth: Double) -> Int {
        Int((normalized(azimuth) + 22.5) / 45) % 8
    }
}
