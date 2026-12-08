//
//  DeepTimeScaleTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

struct DeepTimeScaleTests {
    private let scale = DeepTimeScale(currentYear: 2026)

    @Test func ticksEvery500YearsUpToNow() {
        #expect(scale.lastTick == 2_000)
        #expect(scale.ticks.first == -10_000)
        #expect(scale.ticks.last == 2_000)
        #expect(scale.ticks.count == 25)
    }

    @Test func fractionEnds() {
        #expect(scale.fraction(of: -10_000) == 0)
        #expect(scale.fraction(of: nil) == 1)
        #expect(scale.fraction(of: 2_026) == 1)
        #expect(scale.fraction(of: -20_000) == 0)
    }

    @Test(arguments: [-10_000, -9_500, -3_000, -500, 0, 1_500, 2_000])
    func fractionRoundTripsOnTicks(year: Int) {
        #expect(scale.year(atFraction: scale.fraction(of: year)) == year)
    }

    @Test func scrubSnapsToNearestTickAndToNowAtTheEnd() {
        let nearMinus3000 = scale.fraction(of: -3_100)
        #expect(scale.year(atFraction: nearMinus3000) == -3_000)
        #expect(scale.year(atFraction: 1) == nil)
        #expect(scale.year(atFraction: 1.5) == nil)
        #expect(scale.year(atFraction: -0.5) == -10_000)
    }

    @Test func steppingSnapsOffGridYears() {
        #expect(scale.stepped(-2_560, by: -1) == -3_000)
        #expect(scale.stepped(-2_560, by: 1) == -2_500)
        #expect(scale.stepped(-3_000, by: -1) == -3_500)
        #expect(scale.stepped(-10_000, by: -1) == -10_000)
        #expect(scale.stepped(nil, by: 1) == nil)
        #expect(scale.stepped(2_000, by: 1) == nil)
        #expect(scale.stepped(-1_000, by: 0) == -1_000)
    }

    @Test func yearsBetweenSkipsYearZero() {
        #expect(DeepTimeScale.yearsBetween(-3_000, -2_500) == 500)
        #expect(DeepTimeScale.yearsBetween(-1, 1) == 1)
        #expect(DeepTimeScale.yearsBetween(-9_500, 2_026) == 11_525)
        #expect(DeepTimeScale.yearsBetween(1, -1) == -1)
    }

    @Test func rounding() {
        #expect(DeepTimeScale.rounded(11_525) == 11_500)
        #expect(DeepTimeScale.rounded(4_585) == 4_600)
        #expect(DeepTimeScale.rounded(440) == 440)
        #expect(DeepTimeScale.rounded(443) == 440)
        #expect(DeepTimeScale.rounded(60) == 60)
        #expect(DeepTimeScale.rounded(-6_940) == -6_900)
    }

    @Test func phaseBoundaries() {
        // Within 100 years either side of the build year: being built.
        #expect(scale.phase(builtYear: -3_000, at: -3_000) == .beingBuilt)
        #expect(scale.phase(builtYear: -3_000, at: -2_900) == .beingBuilt)
        #expect(scale.phase(builtYear: -3_000, at: -3_100) == .beingBuilt)
        #expect(scale.phase(builtYear: -3_000, at: -2_899) == .standing(age: 100))
        #expect(scale.phase(builtYear: -3_000, at: -3_101) == .future(yearsUntil: 100))
        #expect(scale.phase(builtYear: -3_000, at: -2_850) == .standing(age: 150))
        #expect(scale.phase(builtYear: -2_560, at: -2_500) == .beingBuilt)
        #expect(scale.phase(builtYear: -3_000, at: nil) == .standing(age: 5_000))
    }

    @Test func standingIncludesBeingBuilt() {
        #expect(PinPhase.beingBuilt.isStanding)
        #expect(PinPhase.standing(age: 10).isStanding)
        #expect(!PinPhase.future(yearsUntil: 10).isStanding)
        #expect(!PinPhase.abandoned(yearsAgo: 10).isStanding)
    }

    @Test func abandonedPhase() {
        // Göbekli Tepe: built 9500 BCE, abandoned 8000 BCE.
        #expect(scale.phase(builtYear: -9_500, abandonedYear: -8_000, at: -8_500) == .standing(age: 1_000))
        #expect(scale.phase(builtYear: -9_500, abandonedYear: -8_000, at: -8_000) == .standing(age: 1_500))
        #expect(scale.phase(builtYear: -9_500, abandonedYear: -8_000, at: -7_500) == .abandoned(yearsAgo: 500))
        #expect(scale.phase(builtYear: -9_500, abandonedYear: -8_000, at: 2_000) == .abandoned(yearsAgo: 10_000))
        #expect(scale.phase(builtYear: -9_500, abandonedYear: -8_000, at: -10_000) == .future(yearsUntil: 500))
    }

    @Test func abandonedSitesLookStandingToday() {
        #expect(scale.phase(builtYear: -9_500, abandonedYear: -8_000, at: nil) == .standing(age: 11_500))
    }

    @Test func eraBandsAreOnTheRuler() {
        for era in Era.allCases {
            #expect(era.yearRange.lowerBound >= DeepTimeScale.start)
            #expect(era.yearRange.upperBound <= scale.currentYear, "\(era) ends after today")
        }
    }
}
