//
//  TimelineYearReadout.swift
//  ancientPlaces
//

import SwiftUI

/// Big "3000 BCE" readout of the timeline panel. The number sits trailing-aligned in a slot as
/// wide as the widest year on the scale and the era label stays put, so nothing shifts as digits change.
struct TimelineYearReadout: View {
    let year: Int?
    let scale: DeepTimeScale
    /// Autoplay ticks too fast for rolling digits: they swap in place instead.
    let isPlaying: Bool

    var body: some View {
        Group {
            if let year {
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    ZStack(alignment: .trailing) {
                        Text(widestNumber, format: .number.grouping(.never))
                            .hidden()
                        Text(Self.number(for: year), format: .number.grouping(.never))
                            .contentTransition(isPlaying ? .identity : .numericText(value: Double(year)))
                    }
                    Text(L10n.Timeline.era(year))
                        .font(.system(.title2, design: .rounded, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .contentTransition(.opacity)
                }
                .transition(.opacity)
            } else {
                Text(L10n.Timeline.today)
                    .transition(.opacity)
            }
        }
        .font(.system(.largeTitle, design: .rounded, weight: .bold))
        .monospacedDigit()
        .lineLimit(1)
        // The slot is sized for five digits; past this size it would push the play button off.
        .dynamicTypeSize(...DynamicTypeSize.accessibility2)
        .accessibilityHidden(true)
    }

    /// The number shown next to the era: year 0 on the ruler reads as 1 CE.
    static func number(for year: Int) -> Int {
        year < 0 ? -year : max(year, 1)
    }

    /// All 8s with as many digits as the longest year on the scale, to measure the slot.
    private var widestNumber: Int {
        let digits = max(String(-DeepTimeScale.start).count, String(scale.currentYear).count)
        return Int(String(repeating: "8", count: digits)) ?? 88_888
    }
}

#Preview("Years") {
    VStack(alignment: .leading, spacing: Spacing.s) {
        TimelineYearReadout(year: -10_000, scale: DeepTimeScale(currentYear: 2026), isPlaying: false)
        TimelineYearReadout(year: -500, scale: DeepTimeScale(currentYear: 2026), isPlaying: false)
        TimelineYearReadout(year: 0, scale: DeepTimeScale(currentYear: 2026), isPlaying: false)
        TimelineYearReadout(year: nil, scale: DeepTimeScale(currentYear: 2026), isPlaying: false)
    }
    .padding(Spacing.l)
}

#Preview("Dark, large text") {
    VStack(alignment: .leading, spacing: Spacing.s) {
        TimelineYearReadout(year: -9_500, scale: DeepTimeScale(currentYear: 2026), isPlaying: true)
        TimelineYearReadout(year: 1_200, scale: DeepTimeScale(currentYear: 2026), isPlaying: true)
    }
    .padding(Spacing.l)
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
