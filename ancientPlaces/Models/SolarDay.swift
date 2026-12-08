//
//  SolarDay.swift
//  ancientPlaces
//

import Foundation

/// The sun's path over one day at one place: when and where it rises and sets.
struct SolarDay: Equatable, Sendable {
    /// Sunrise or sunset: local solar time in hours and compass bearing.
    struct Moment: Equatable, Sendable {
        let solarTime: Double
        let azimuth: Double
    }

    let latitude: Double
    let declination: Double
    /// `nil` during polar day or polar night.
    let sunrise: Moment?
    let sunset: Moment?
    /// The sun never sets. `false` together with `sunrise == nil` means it never rises.
    let isPolarDay: Bool

    /// - Parameters:
    ///   - riseAltitude: altitude of the sun's centre that counts as sunrise. A sightline can use its own horizon.
    ///   - setAltitude: same for sunset.
    init(
        latitude: Double,
        declination: Double,
        riseAltitude: Double = SolarCalculator.standardHorizon,
        setAltitude: Double = SolarCalculator.standardHorizon
    ) {
        self.latitude = latitude
        self.declination = declination
        sunrise = Self.moment(latitude: latitude, declination: declination, altitude: riseAltitude, isRising: true)
        sunset = Self.moment(latitude: latitude, declination: declination, altitude: setAltitude, isRising: false)
        let flat = SolarCalculator.crossing(latitude: latitude, declination: declination, altitude: SolarCalculator.standardHorizon)
        isPolarDay = flat == .alwaysAbove
    }

    func position(at solarTime: Double) -> SunPosition {
        SolarCalculator.position(latitude: latitude, declination: declination, solarTime: solarTime)
    }

    /// When the sun's centre is at `altitude` on the rising or setting side. `nil` if it never gets there.
    static func moment(latitude: Double, declination: Double, altitude: Double, isRising: Bool) -> Moment? {
        guard case .at(let hourAngle) = SolarCalculator.crossing(latitude: latitude, declination: declination, altitude: altitude) else {
            return nil
        }
        let signed = isRising ? -hourAngle : hourAngle
        let position = SolarCalculator.position(latitude: latitude, declination: declination, hourAngle: signed)
        return Moment(solarTime: SolarCalculator.solarTime(hourAngle: signed), azimuth: position.azimuth)
    }
}
