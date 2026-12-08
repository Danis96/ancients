//
//  PilgrimStatsRow.swift
//  ancientPlaces
//

import SwiftUI

/// One small labeled number, e.g. "Walked 46,760".
struct PilgrimStat {
    let title: LocalizedStringResource
    let value: Text
}

/// Up to three stats side by side; stacked as rows at accessibility text sizes.
struct PilgrimStatsRow: View {
    let stats: [PilgrimStat]
    /// `.center` draws separators between columns, like Fitness; `.leading` sits inside a card.
    var alignment: HorizontalAlignment = .center

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        if dynamicTypeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: Spacing.s) {
                ForEach(stats.indices, id: \.self) { index in
                    LabeledContent {
                        stats[index].value.font(valueFont)
                    } label: {
                        Text(stats[index].title)
                    }
                    .accessibilityElement(children: .combine)
                }
            }
        } else {
            HStack(alignment: .top, spacing: 0) {
                ForEach(stats.indices, id: \.self) { index in
                    if alignment == .center, index > 0 {
                        Divider()
                    }
                    VStack(alignment: alignment, spacing: 2) {
                        Text(stats[index].title)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        stats[index].value
                            .font(valueFont)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                    }
                    .frame(maxWidth: .infinity, alignment: Alignment(horizontal: alignment, vertical: .top))
                    .accessibilityElement(children: .combine)
                }
            }
            .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var valueFont: Font {
        .system(.title3, design: .rounded, weight: .semibold).monospacedDigit()
    }
}

#Preview {
    GroupedCard {
        PilgrimStatsRow(stats: [
            PilgrimStat(title: L10n.Pilgrim.Stats.walked, value: Text(46_760, format: .number)),
            PilgrimStat(title: L10n.Pilgrim.Stats.done, value: Text(0.31, format: .percent)),
            PilgrimStat(title: L10n.Pilgrim.Stats.stops, value: Text(L10n.Pilgrim.Stats.stopsValue(3, 10)))
        ])
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, AX5") {
    GroupedCard {
        PilgrimStatsRow(stats: [
            PilgrimStat(title: L10n.Pilgrim.Stats.stops, value: Text(10, format: .number)),
            PilgrimStat(title: L10n.Pilgrim.Stats.distance, value: Text(verbatim: "6,809 km")),
            PilgrimStat(title: L10n.Pilgrim.Length.label, value: Text(L10n.Pilgrim.Picker.weeksRange(2, 8)))
        ], alignment: .leading)
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
