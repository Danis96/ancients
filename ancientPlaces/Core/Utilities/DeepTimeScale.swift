//
//  DeepTimeScale.swift
//  ancientPlaces
//

import Foundation

/// The deep-time ruler: 10,000 BCE → now, with ticks every 500 years.
///
/// Years are signed: BCE years are negative (3000 BCE = -3000), CE years positive.
/// There is no year 0; the ruler position 0 is shown as "1 CE".
struct DeepTimeScale: Equatable, Sendable {
    static let start = -10_000
    static let step = 500
    /// A site counts as "being built" within this many years of the selected year.
    static let constructionWindow = 100

    let currentYear: Int

    static var live: DeepTimeScale {
        DeepTimeScale(currentYear: Calendar(identifier: .gregorian).component(.year, from: .now))
    }

    var span: Int { currentYear - Self.start }

    /// Last 500-year tick before now (2000 for 2026).
    var lastTick: Int { currentYear - ((currentYear % Self.step) + Self.step) % Self.step }

    var ticks: [Int] { Array(stride(from: Self.start, through: lastTick, by: Self.step)) }

    /// Labelled ticks: 10,000 BCE, 7500, 5000, 2500, 1 CE. "Now" is drawn at the end separately.
    var majorTicks: [Int] { [Self.start, -7_500, -5_000, -2_500, 0] }

    // MARK: Position

    /// 0 at 10,000 BCE, 1 at now. `nil` means now.
    func fraction(of year: Int?) -> Double {
        guard let year else { return 1 }
        let clamped = min(max(year, Self.start), currentYear)
        return Double(clamped - Self.start) / Double(span)
    }

    /// Year under a ruler position, snapped to the nearest 500-year tick. `nil` (now) past the last tick.
    func year(atFraction fraction: Double) -> Int? {
        let raw = Double(Self.start) + min(max(fraction, 0), 1) * Double(span)
        if raw > Double(lastTick + currentYear) / 2 { return nil }
        let snapped = Int((raw / Double(Self.step)).rounded()) * Self.step
        return min(max(snapped, Self.start), lastTick)
    }

    /// One tick earlier (negative `ticks`) or later. Off-grid years snap to the next tick in that direction.
    func stepped(_ year: Int?, by ticks: Int) -> Int? {
        guard ticks != 0 else { return year }
        var result = year
        for _ in 0..<abs(ticks) {
            result = ticks < 0 ? previousTick(before: result) : nextTick(after: result)
        }
        return result
    }

    private func previousTick(before year: Int?) -> Int? {
        guard let year else { return lastTick }
        let floor = Int((Double(year) / Double(Self.step)).rounded(.down)) * Self.step
        return max(floor == year ? year - Self.step : floor, Self.start)
    }

    private func nextTick(after year: Int?) -> Int? {
        guard let year else { return nil }
        let ceiling = Int((Double(year) / Double(Self.step)).rounded(.up)) * Self.step
        let next = ceiling == year ? year + Self.step : ceiling
        return next > lastTick ? nil : next
    }

    // MARK: Ages

    /// Calendar years from `from` to `to`, skipping the missing year 0.
    static func yearsBetween(_ from: Int, _ to: Int) -> Int {
        var years = to - from
        if from < 0, to > 0 { years -= 1 }
        if to < 0, from > 0 { years += 1 }
        return years
    }

    /// Approximate dates read better rounded: nearest 100 from 1,000 years, nearest 10 from 100.
    static func rounded(_ years: Int) -> Int {
        let magnitude = abs(years)
        let unit = magnitude >= 1_000 ? 100 : (magnitude >= 100 ? 10 : 1)
        let value = Int((Double(magnitude) / Double(unit)).rounded()) * unit
        return years < 0 ? -value : value
    }

    /// Phase of a site built in `builtYear` at `year` (`nil` = now).
    /// After `abandonedYear` a scrubbed year shows the site as abandoned (or rediscovered, from `rediscoveredYear`);
    /// today (`nil`) always shows it standing. Inside `peakYears` a standing site is at its peak.
    func phase(
        builtYear: Int,
        abandonedYear: Int? = nil,
        peakYears: ClosedRange<Int>? = nil,
        rediscoveredYear: Int? = nil,
        at year: Int?
    ) -> PinPhase {
        if let year, let abandonedYear, year > abandonedYear {
            if let rediscoveredYear, year >= rediscoveredYear { return .rediscovered(year: rediscoveredYear) }
            return .abandoned(yearsAgo: Self.rounded(Self.yearsBetween(abandonedYear, year)))
        }
        let elapsed = Self.yearsBetween(builtYear, year ?? currentYear)
        if elapsed < -Self.constructionWindow { return .future(yearsUntil: Self.rounded(-elapsed)) }
        if elapsed <= Self.constructionWindow { return .beingBuilt }
        if let year, let peakYears, peakYears.contains(year) { return .peak(age: Self.rounded(elapsed)) }
        return .standing(age: Self.rounded(elapsed))
    }

    /// Phase of `place` at `year` (`nil` = now), using its whole life story.
    func phase(of place: Place, at year: Int?) -> PinPhase {
        phase(
            builtYear: place.builtYear,
            abandonedYear: place.abandonedYear,
            peakYears: place.peakYears,
            rediscoveredYear: place.rediscoveredYear,
            at: year
        )
    }

    /// Rounded age of a site today.
    func age(builtYear: Int) -> Int {
        Self.rounded(Self.yearsBetween(builtYear, currentYear))
    }
}
