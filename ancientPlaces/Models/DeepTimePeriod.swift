//
//  DeepTimePeriod.swift
//  ancientPlaces
//

import Foundation

/// Broad periods shaded on the map's deep-time ruler. Unlike `Era`, they never overlap and cover the whole ruler.
/// Approximate and Old World based (Near East and Europe); the Americas keep their own `Era` on place cards.
enum DeepTimePeriod: String, CaseIterable, Identifiable, Sendable {
    case neolithic
    case bronzeAge
    case ironAge
    case classicalAntiquity
    case middleAges
    case modern

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .neolithic: L10n.Period.neolithic
        case .bronzeAge: L10n.Period.bronzeAge
        case .ironAge: L10n.Period.ironAge
        case .classicalAntiquity: L10n.Period.classicalAntiquity
        case .middleAges: L10n.Period.middleAges
        case .modern: L10n.Period.modern
        }
    }

    /// Signed years (BCE negative). Consecutive periods touch without overlapping.
    var yearRange: ClosedRange<Int> {
        switch self {
        case .neolithic: DeepTimeScale.start ... -3_301
        case .bronzeAge: -3_300 ... -1_201
        case .ironAge: -1_200 ... -501
        case .classicalAntiquity: -500 ... 499
        case .middleAges: 500 ... 1_499
        case .modern: 1_500 ... Int.max
        }
    }

    /// First 500-year ruler tick inside the period, where "Jump to era" lands.
    var startTick: Int {
        let lower = yearRange.lowerBound
        let step = DeepTimeScale.step
        let ceiling = Int((Double(lower) / Double(step)).rounded(.up)) * step
        return max(ceiling, DeepTimeScale.start)
    }

    /// Period at a signed year. `nil` for today (`year == nil`) and for years before the ruler.
    static func at(_ year: Int?) -> DeepTimePeriod? {
        guard let year else { return nil }
        return allCases.first { $0.yearRange.contains(year) }
    }
}
