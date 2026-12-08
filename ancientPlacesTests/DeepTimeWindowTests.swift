//
//  DeepTimeWindowTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct DeepTimeWindowTests {
    private let scale = DeepTimeScale(currentYear: 2026)

    // MARK: Full window matches the classic ruler

    @Test func fullWindowIsTheWholeRuler() {
        let window = DeepTimeWindow(scale: scale)

        #expect(!window.isZoomed)
        #expect(window.span == Double(scale.span))
        #expect(window.lowerBound == Double(DeepTimeScale.start))
        #expect(window.step == DeepTimeScale.step)
        #expect(window.lastTick == scale.lastTick)
        #expect(window.ticks == scale.ticks)
        #expect(window.labelTicks == scale.majorTicks)
    }

    @Test(arguments: [0.0, 0.1, 0.37, 0.5, 0.83, 0.99, 1.0])
    func fullWindowSnapsLikeTheScale(_ fraction: Double) {
        let window = DeepTimeWindow(scale: scale)
        #expect(window.year(atFraction: fraction) == scale.year(atFraction: fraction))
        #expect(window.fraction(of: -3_000) == scale.fraction(of: -3_000))
    }

    @Test func spansWiderThanEverythingShowEverything() {
        #expect(!DeepTimeWindow(scale: scale, span: 50_000, needle: -3_000).isZoomed)
        #expect(!DeepTimeWindow(scale: scale, span: .infinity, needle: nil).isZoomed)
    }

    // MARK: Tape

    @Test func zoomedWindowIsCenteredOnTheNeedle() {
        let window = DeepTimeWindow(scale: scale, span: 1_000, needle: -3_000)

        #expect(window.isZoomed)
        #expect(window.lowerBound == -3_500)
        #expect(window.upperBound == -2_500)
        #expect(window.fraction(of: -3_000) == 0.5)
        #expect(window.magnification > 12)
    }

    @Test func todayIsTheCenterWhenNoYearIsSelected() {
        let window = DeepTimeWindow(scale: scale, span: 100, needle: nil)
        #expect(window.fraction(of: nil) == 0.5)
    }

    @Test func spanIsClampedToTheMinimum() {
        let window = DeepTimeWindow(scale: scale, span: 1, needle: 0)
        #expect(window.span == DeepTimeWindow.minSpan)
        #expect(window.isAtMaxZoom)
    }

    @Test(arguments: [
        (12_026.0, 500), (3_000.0, 100), (1_000.0, 50), (300.0, 10), (100.0, 5), (30.0, 1)
    ])
    func stepAdaptsToZoom(_ span: Double, _ step: Int) {
        #expect(DeepTimeWindow(scale: scale, span: span, needle: 0).step == step)
    }

    @Test func labelsAreFewerThanTicks() {
        let window = DeepTimeWindow(scale: scale, span: 300, needle: 1_000)

        #expect(window.labelStep == 100)
        #expect(window.labelTicks == [900, 1_000, 1_100])
        #expect(window.ticks.first == 850)
        #expect(window.ticks.last == 1_150)
        #expect(window.ticks.count == 31)
    }

    @Test func ticksStayInsideDeepTime() {
        let start = DeepTimeWindow(scale: scale, span: 1_000, needle: DeepTimeScale.start)
        #expect(start.ticks.first == DeepTimeScale.start)

        let now = DeepTimeWindow(scale: scale, span: 100, needle: nil)
        #expect(now.ticks.last == 2_025)
    }

    // MARK: Snapping

    @Test func snapsToTheCurrentStep() {
        let window = DeepTimeWindow(scale: scale, span: 300, needle: 1_000)
        #expect(window.snapped(1_023) == 1_020)
        #expect(window.snapped(1_026) == 1_030)

        let fine = DeepTimeWindow(scale: scale, span: 30, needle: 1_021)
        #expect(fine.snapped(1_021.4) == 1_021)
    }

    @Test func snappingPastTheLastStepIsToday() {
        let window = DeepTimeWindow(scale: scale, span: 30, needle: 2_000)
        #expect(window.snapped(2_025) == 2_025)
        #expect(window.snapped(2_026) == nil)
        #expect(window.snapped(5_000) == nil)
    }

    @Test func snappingBeforeTheStartClamps() {
        let window = DeepTimeWindow(scale: scale, span: 100, needle: DeepTimeScale.start)
        #expect(window.snapped(-10_400) == DeepTimeScale.start)
    }

    @Test func yearZeroReadsAsFirstCEOnFineSteps() {
        let window = DeepTimeWindow(scale: scale, span: 30, needle: 0)
        #expect(window.snapped(0.2) == 1)
    }

    // MARK: Stepping

    @Test func stepsByTheCurrentStep() {
        let window = DeepTimeWindow(scale: scale, span: 300, needle: 1_000)

        #expect(window.stepped(1_000, by: 1) == 1_010)
        #expect(window.stepped(1_000, by: -2) == 980)
        #expect(window.stepped(1_003, by: 1) == 1_010)
        #expect(window.stepped(1_003, by: -1) == 1_000)
    }

    @Test func steppingPastNowIsToday() {
        let window = DeepTimeWindow(scale: scale, span: 30, needle: 2_020)
        #expect(window.stepped(2_025, by: 1) == nil)
        #expect(window.stepped(nil, by: -1) == 2_025)
        #expect(window.lastSelectableTick == 2_025)
    }

    // MARK: Zooming

    @Test func zoomingKeepsTheNeedleCentered() {
        let window = DeepTimeWindow(scale: scale)
        let closer = window.zoomed(by: 4, needle: -3_000)

        #expect(closer.span == Double(scale.span) / 4)
        #expect(closer.fraction(of: -3_000) == 0.5)
        #expect(!closer.zoomed(by: 0.1, needle: -3_000).isZoomed)
    }

    @Test func eraSpanFitsThePeriodRightOfTheNeedle() {
        let span = DeepTimeWindow.span(showing: DeepTimePeriod.bronzeAge.yearRange, scale: scale)
        let window = DeepTimeWindow(scale: scale, span: span, needle: DeepTimePeriod.bronzeAge.yearRange.lowerBound)

        #expect(window.upperBound == Double(DeepTimePeriod.bronzeAge.yearRange.upperBound))
        #expect(DeepTimeWindow.span(showing: DeepTimePeriod.modern.yearRange, scale: scale) == 1_052)
    }
}
