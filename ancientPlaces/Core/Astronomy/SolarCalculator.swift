//
//  SolarCalculator.swift
//  ancientPlaces
//

import Foundation

/// Where the sun is in the sky, seen from the ground.
struct SunPosition: Equatable, Sendable {
    /// Compass bearing, 0..<360, clockwise from true north.
    let azimuth: Double
    /// Geometric altitude of the sun's centre above a flat horizon, in degrees.
    let altitude: Double
}

/// When the sun's centre reaches a given altitude, as an hour angle.
enum SunCrossing: Equatable, Sendable {
    /// Degrees from local noon (0...180). Rising happens at -hourAngle, setting at +hourAngle.
    case at(hourAngle: Double)
    /// The sun stays above that altitude all day.
    case alwaysAbove
    /// The sun never reaches that altitude.
    case alwaysBelow
}

/// Simplified solar model for deep time. Pure math, all angles in degrees.
///
/// - The season is a solar ecliptic longitude (0° = March equinox, 90° = June solstice …), not a calendar date,
///   so it works the same in 2500 BCE as today. Precession moves calendar dates, not these directions.
/// - Time is local apparent solar time in hours (12 = the sun is due south or north), so there is no time zone
///   or equation of time.
enum SolarCalculator {
    /// Geometric altitude of the sun's centre at sunrise on a flat horizon: refraction (34′) + semidiameter (16′).
    static let standardHorizon = -0.833

    static func declination(solarLongitude: Double, obliquity: Double) -> Double {
        let sine = sin(AngleMath.radians(obliquity)) * sin(AngleMath.radians(solarLongitude))
        return AngleMath.degrees(asin(sine))
    }

    /// 15° per hour, 0 at solar noon, negative in the morning.
    static func hourAngle(solarTime: Double) -> Double {
        (solarTime - 12) * 15
    }

    static func solarTime(hourAngle: Double) -> Double {
        12 + hourAngle / 15
    }

    static func position(latitude: Double, declination: Double, hourAngle: Double) -> SunPosition {
        let phi = AngleMath.radians(latitude)
        let delta = AngleMath.radians(declination)
        let h = AngleMath.radians(hourAngle)

        let sinAltitude = sin(phi) * sin(delta) + cos(phi) * cos(delta) * cos(h)
        let altitude = asin(min(max(sinAltitude, -1), 1))
        // Measured from north, clockwise. Morning (h < 0) gives an eastern bearing.
        let x = -sin(h) * cos(delta)
        let y = sin(delta) * cos(phi) - cos(delta) * sin(phi) * cos(h)
        let azimuth = AngleMath.normalized(AngleMath.degrees(atan2(x, y)))
        return SunPosition(azimuth: azimuth, altitude: AngleMath.degrees(altitude))
    }

    static func position(latitude: Double, declination: Double, solarTime: Double) -> SunPosition {
        position(latitude: latitude, declination: declination, hourAngle: hourAngle(solarTime: solarTime))
    }

    /// Hour angle at which the sun's centre is at `altitude`.
    static func crossing(latitude: Double, declination: Double, altitude: Double) -> SunCrossing {
        let phi = AngleMath.radians(latitude)
        let delta = AngleMath.radians(declination)
        let denominator = cos(phi) * cos(delta)
        let numerator = sin(AngleMath.radians(altitude)) - sin(phi) * sin(delta)
        // At a pole the sun circles at a fixed height all day.
        guard abs(denominator) > 1e-9 else { return numerator < 0 ? .alwaysAbove : .alwaysBelow }

        let cosine = numerator / denominator
        if cosine < -1 { return .alwaysAbove }
        if cosine > 1 { return .alwaysBelow }
        return .at(hourAngle: AngleMath.degrees(acos(cosine)))
    }
}
