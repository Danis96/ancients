//
//  DeepTimeWindow.swift
//  ancientPlaces
//

import Foundation

/// The part of the deep-time ruler on screen.
///
/// Fully zoomed out it shows 10,000 BCE → now, like `DeepTimeScale`. Zoomed in it works like a tape measure:
/// the needle stays in the middle and the years slide under it, so the window is centered on the needle year.
/// The tick step adapts to the zoom, from 500 years down to single years.
struct DeepTimeWindow: Equatable, Sendable {
    /// Narrowest window, in years. Small enough to pick single years.
    static let minSpan: Double = 30
    /// Tick steps, coarse to fine. The finest step that keeps the ruler readable wins.
    static let steps = [500, 100, 50, 10, 5, 1]
    /// Label steps, coarse to fine.
    static let labelSteps = [2_500, 1_000, 500, 100, 50, 10, 5, 1]
    /// At most this many ticks on screen.
    static let maxTicks: Double = 30
    /// At most this many labels on screen.
    static let maxLabels: Double = 5

    let scale: DeepTimeScale
    /// Visible years.
    let span: Double
    /// Year at the left edge. Can lie before 10,000 BCE when zoomed in near the start.
    let lowerBound: Double

    /// `span` is clamped to `minSpan`...full; `nil` or anything wider shows the whole ruler.
    /// When zoomed in, the window is centered on `needle` (`nil` = now).
    init(scale: DeepTimeScale, span: Double? = nil, needle: Int? = nil) {
        self.scale = scale
        let full = Double(scale.span)
        let clamped = min(max(span ?? full, Self.minSpan), full)
        if clamped >= full - 0.5 {
            self.span = full
            self.lowerBound = Double(DeepTimeScale.start)
        } else {
            self.span = clamped
            self.lowerBound = Double(needle ?? scale.currentYear) - clamped / 2
        }
    }

    var isZoomed: Bool { span < Double(scale.span) - 0.5 }

    /// Fully zoomed in: one more zoom-in resets instead.
    var isAtMaxZoom: Bool { span <= Self.minSpan + 0.5 }

    var upperBound: Double { lowerBound + span }

    /// How many times closer than the whole ruler, e.g. 4 for a quarter of the span.
    var magnification: Double { Double(scale.span) / span }

    // MARK: Position

    /// 0 at the left edge, 1 at the right edge. `nil` means now. Not clamped: years off screen fall outside 0...1.
    func fraction(of year: Int?) -> Double {
        guard isZoomed else { return scale.fraction(of: year) }
        return (Double(year ?? scale.currentYear) - lowerBound) / span
    }

    /// Raw year under a window position, not snapped.
    func rawYear(atFraction fraction: Double) -> Double {
        lowerBound + fraction * span
    }

    /// Year under a window position, snapped to the current step. `nil` (now) at the right end.
    func year(atFraction fraction: Double) -> Int? {
        guard isZoomed else { return scale.year(atFraction: fraction) }
        return snapped(rawYear(atFraction: fraction))
    }

    // MARK: Steps

    /// Years between two ticks, e.g. 500 fully zoomed out, 1 fully zoomed in.
    var step: Int { Self.finest(in: Self.steps, span: span, limit: Self.maxTicks) }

    /// Years between two labels.
    var labelStep: Int { Self.finest(in: Self.labelSteps, span: span, limit: Self.maxLabels) }

    private static func finest(in steps: [Int], span: Double, limit: Double) -> Int {
        steps.last { span / Double($0) <= limit } ?? steps[0]
    }

    /// Last tick at or before now, on the current step.
    var lastTick: Int { Self.floor(scale.currentYear, to: step) }

    /// Last tick that is a past year; on 1-year steps the current year itself is "now" (`nil`), not a tick to select.
    var lastSelectableTick: Int { lastTick >= scale.currentYear ? lastTick - step : lastTick }

    /// Ticks on screen, inside 10,000 BCE…now.
    var ticks: [Int] { multiples(of: step) }

    /// Labelled ticks on screen. "Now" is drawn separately.
    var labelTicks: [Int] {
        guard isZoomed else { return scale.majorTicks }
        return multiples(of: labelStep)
    }

    private func multiples(of step: Int) -> [Int] {
        let first = max(Self.ceil(Int(lowerBound.rounded(.up)), to: step), DeepTimeScale.start)
        let last = min(Self.floor(Int(upperBound.rounded(.down)), to: step), Self.floor(scale.currentYear, to: step))
        guard first <= last else { return [] }
        return Array(stride(from: first, through: last, by: step))
    }

    /// Snaps a raw year to the current step, inside 10,000 BCE…now. Past the middle of the last step it is now (`nil`).
    /// There is no year 0: on fine steps it reads as 1 CE.
    func snapped(_ raw: Double) -> Int? {
        let step = Double(step)
        if raw > (Double(lastTick) + Double(scale.currentYear)) / 2 { return nil }
        let year = Int((raw / step).rounded()) * Int(step)
        if year >= scale.currentYear { return nil }
        let clamped = min(max(year, DeepTimeScale.start), lastSelectableTick)
        return clamped == 0 && self.step < DeepTimeScale.step ? 1 : clamped
    }

    /// One step earlier (negative `steps`) or later. Off-grid years snap to the next tick in that direction.
    func stepped(_ year: Int?, by steps: Int) -> Int? {
        guard isZoomed else { return scale.stepped(year, by: steps) }
        var result = year
        for _ in 0..<abs(steps) {
            result = steps < 0 ? previousTick(before: result) : nextTick(after: result)
        }
        return result
    }

    private func previousTick(before year: Int?) -> Int? {
        guard let year else { return lastSelectableTick }
        let floor = Self.floor(year, to: step)
        return max(floor == year ? year - step : floor, DeepTimeScale.start)
    }

    private func nextTick(after year: Int?) -> Int? {
        guard let year else { return nil }
        let ceiling = Self.ceil(year, to: step)
        let next = ceiling == year ? year + step : ceiling
        return next > lastSelectableTick ? nil : next
    }

    // MARK: Zooming

    /// Window `factor` times closer (below 1 zooms out), centered on `needle`.
    func zoomed(by factor: Double, needle: Int?) -> DeepTimeWindow {
        DeepTimeWindow(scale: scale, span: span / max(factor, 0.0001), needle: needle)
    }

    /// Span that shows `range` to the right of a needle at its start, used for "Jump to Era".
    static func span(showing range: ClosedRange<Int>, scale: DeepTimeScale) -> Double {
        let upper = min(range.upperBound, scale.currentYear)
        return Double(upper - range.lowerBound) * 2
    }

    // MARK: Helpers

    static func floor(_ value: Int, to step: Int) -> Int {
        Int((Double(value) / Double(step)).rounded(.down)) * step
    }

    static func ceil(_ value: Int, to step: Int) -> Int {
        Int((Double(value) / Double(step)).rounded(.up)) * step
    }
}
