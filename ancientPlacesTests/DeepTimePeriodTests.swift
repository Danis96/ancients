//
//  DeepTimePeriodTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct DeepTimePeriodTests {
    private let scale = DeepTimeScale(currentYear: 2026)

    @Test func periodsCoverTheRulerWithoutGapsOrOverlaps() {
        let periods = DeepTimePeriod.allCases
        #expect(periods.first?.yearRange.lowerBound == DeepTimeScale.start)
        for (earlier, later) in zip(periods, periods.dropFirst()) {
            #expect(earlier.yearRange.upperBound + 1 == later.yearRange.lowerBound, "\(earlier) and \(later) do not touch")
        }
        #expect(periods.last?.yearRange.contains(scale.currentYear) == true)
    }

    @Test func periodAtBoundaries() {
        #expect(DeepTimePeriod.at(nil) == nil)
        #expect(DeepTimePeriod.at(-10_001) == nil)
        #expect(DeepTimePeriod.at(-10_000) == .neolithic)
        #expect(DeepTimePeriod.at(-3_301) == .neolithic)
        #expect(DeepTimePeriod.at(-3_300) == .bronzeAge)
        #expect(DeepTimePeriod.at(-1_000) == .ironAge)
        #expect(DeepTimePeriod.at(0) == .classicalAntiquity)
        #expect(DeepTimePeriod.at(1_000) == .middleAges)
        #expect(DeepTimePeriod.at(2_000) == .modern)
    }

    @Test(arguments: DeepTimePeriod.allCases)
    func startTickIsARulerTickInsideThePeriod(period: DeepTimePeriod) {
        #expect(scale.ticks.contains(period.startTick))
        #expect(DeepTimePeriod.at(period.startTick) == period)
    }

    @Test func startTicks() {
        #expect(DeepTimePeriod.neolithic.startTick == -10_000)
        #expect(DeepTimePeriod.bronzeAge.startTick == -3_000)
        #expect(DeepTimePeriod.ironAge.startTick == -1_000)
        #expect(DeepTimePeriod.modern.startTick == 1_500)
    }
}
