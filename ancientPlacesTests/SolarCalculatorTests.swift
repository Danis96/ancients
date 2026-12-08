//
//  SolarCalculatorTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

struct ObliquityTests {
    @Test func modernValue() {
        let value = Obliquity.at(year: 2000)
        #expect(abs(value.degrees - 23.4393) < 0.001)
        #expect(!value.isClamped)
    }

    @Test func deepTimeIsSteeper() {
        #expect(abs(Obliquity.at(year: -2500).degrees - 23.974) < 0.01)
        #expect(abs(Obliquity.at(year: -3200).degrees - 24.039) < 0.01)
    }

    @Test func outsideRangeIsClamped() {
        let value = Obliquity.at(year: -12_000)
        #expect(value.isClamped)
        #expect(value.degrees == Obliquity.at(year: -8_001).degrees)
    }

    @Test func astronomicalYearHasYearZero() {
        #expect(Obliquity.astronomicalYear(-1) == 0)
        #expect(Obliquity.astronomicalYear(-3000) == -2999)
        #expect(Obliquity.astronomicalYear(0) == 1)
        #expect(Obliquity.astronomicalYear(1) == 1)
    }
}

struct SolarCalculatorTests {
    private let stonehenge = 51.1789

    @Test func declinationAtTurningPoints() {
        let tilt = 23.44
        #expect(abs(SolarCalculator.declination(solarLongitude: 0, obliquity: tilt)) < 1e-9)
        #expect(abs(SolarCalculator.declination(solarLongitude: 90, obliquity: tilt) - tilt) < 1e-9)
        #expect(abs(SolarCalculator.declination(solarLongitude: 270, obliquity: tilt) + tilt) < 1e-9)
    }

    @Test func equinoxAtEquatorRisesDueEast() throws {
        let day = SolarDay(latitude: 0, declination: 0)
        let sunrise = try #require(day.sunrise)
        let sunset = try #require(day.sunset)
        #expect(abs(sunrise.azimuth - 90) < 1e-6)
        #expect(abs(sunset.azimuth - 270) < 1e-6)
        #expect(abs(sunrise.solarTime + sunset.solarTime - 24) < 1e-9)
    }

    @Test func noonIsDueSouthAtTheRightHeight() {
        let declination = SolarCalculator.declination(solarLongitude: 90, obliquity: Obliquity.at(year: 2000).degrees)
        let noon = SolarCalculator.position(latitude: stonehenge, declination: declination, solarTime: 12)
        #expect(abs(noon.azimuth - 180) < 1e-6)
        #expect(abs(noon.altitude - 62.26) < 0.01)
    }

    @Test func morningIsEastAfternoonIsWest() {
        let morning = SolarCalculator.position(latitude: stonehenge, declination: 10, solarTime: 9)
        let afternoon = SolarCalculator.position(latitude: stonehenge, declination: 10, solarTime: 15)
        #expect(morning.azimuth > 0 && morning.azimuth < 180)
        #expect(afternoon.azimuth > 180 && afternoon.azimuth < 360)
    }

    @Test func modernMidsummerSunriseAtStonehenge() throws {
        let declination = SolarCalculator.declination(solarLongitude: 90, obliquity: Obliquity.at(year: 2000).degrees)
        let sunrise = try #require(SolarDay(latitude: stonehenge, declination: declination).sunrise)
        #expect(abs(sunrise.azimuth - 49.26) < 0.1)
    }

    @Test func polarDayAndNightHaveNoSunriseAndNoNaN() {
        let summer = SolarDay(latitude: 70, declination: 23.44)
        #expect(summer.sunrise == nil && summer.sunset == nil)
        #expect(summer.isPolarDay)

        let winter = SolarDay(latitude: 70, declination: -23.44)
        #expect(winter.sunrise == nil)
        #expect(!winter.isPolarDay)
        #expect(!winter.position(at: 12).altitude.isNaN)
    }

    @Test func poleDoesNotDivideByZero() {
        #expect(SolarCalculator.crossing(latitude: 90, declination: 10, altitude: 0) == .alwaysAbove)
        #expect(SolarCalculator.crossing(latitude: 90, declination: -10, altitude: 0) == .alwaysBelow)
    }

    @Test func azimuthIsAlwaysNormalised() {
        for hour in stride(from: 0.0, through: 24, by: 0.5) {
            let azimuth = SolarCalculator.position(latitude: -33, declination: -20, solarTime: hour).azimuth
            #expect(azimuth >= 0 && azimuth < 360)
        }
    }
}

struct AngleMathTests {
    @Test func shortestArcThroughNorth() {
        #expect(abs(AngleMath.interpolate(from: 350, to: 10, fraction: 0.5)) < 1e-9)
        #expect(AngleMath.signedDifference(from: 350, to: 10) == 20)
        #expect(AngleMath.signedDifference(from: 10, to: 350) == -20)
    }

    @Test func normalised() {
        #expect(AngleMath.normalized(-90) == 270)
        #expect(AngleMath.normalized(720) == 0)
    }

    @Test func compassPoints() {
        #expect(AngleMath.compassIndex(0) == 0)
        #expect(AngleMath.compassIndex(359) == 0)
        #expect(AngleMath.compassIndex(49.9) == 1)
        #expect(AngleMath.compassIndex(229.9) == 5)
    }

    @Test func screenBearingFollowsHeading() {
        let origin = CGPoint(x: 100, y: 100)
        let north = SunRayLayer.point(from: origin, azimuth: 0, heading: 0, length: 10)
        #expect(abs(north.x - 100) < 1e-9 && abs(north.y - 90) < 1e-9)
        // Map rotated so east is up: an eastern bearing points straight up.
        let east = SunRayLayer.point(from: origin, azimuth: 90, heading: 90, length: 10)
        #expect(abs(east.x - 100) < 1e-9 && abs(east.y - 90) < 1e-9)
    }

    @Test func dimmingByTwilight() {
        #expect(SunRayLayer.dimming(altitude: 10) == 0)
        #expect(abs(SunRayLayer.dimming(altitude: -3) - 0.2) < 1e-9)
        #expect(SunRayLayer.dimming(altitude: -20) == 0.4)
    }
}
