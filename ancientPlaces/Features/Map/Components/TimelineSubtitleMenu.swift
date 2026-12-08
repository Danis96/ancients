//
//  TimelineSubtitleMenu.swift
//  ancientPlaces
//

import SwiftUI

/// Timeline subtitle ("Bronze Age · 4 of 20 places standing") that opens the "Jump to Era" menu.
struct TimelineSubtitleMenu: View {
    let text: LocalizedStringResource
    let current: DeepTimePeriod?
    let onSelect: (DeepTimePeriod) -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    /// A fixed line count keeps the panel height steady as the period and count change.
    private var lines: Int { dynamicTypeSize.isAccessibilitySize ? 2 : 1 }

    var body: some View {
        Menu {
            Section {
                ForEach(DeepTimePeriod.allCases) { period in
                    Button {
                        onSelect(period)
                    } label: {
                        if period == current {
                            Label { Text(period.title) } icon: { Image(systemName: "checkmark") }
                        } else {
                            Text(period.title)
                        }
                    }
                }
            } header: {
                Text(L10n.Timeline.jumpToEra)
            }
        } label: {
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(text)
                    .foregroundStyle(.secondary)
                    // Period and count change together; a cross-fade reads calmer than rolling letters.
                    .contentTransition(.opacity)
                    .multilineTextAlignment(.leading)
                    .lineLimit(lines, reservesSpace: true)
                Image(systemName: "chevron.up.chevron.down")
                    .imageScale(.small)
                    .foregroundStyle(.tint)
            }
            .font(.subheadline)
            .frame(minHeight: 44, alignment: .leading)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(text))
        .accessibilityHint(Text(L10n.Timeline.jumpToEraHint))
    }
}

@MainActor
private func previewText(_ period: DeepTimePeriod, standing: Int) -> LocalizedStringResource {
    L10n.Common.separated(String(localized: period.title), String(localized: L10n.Timeline.standing(standing, of: 20)))
}

#Preview {
    TimelineSubtitleMenu(text: previewText(.bronzeAge, standing: 4), current: .bronzeAge) { _ in }
        .padding(Spacing.l)
}

#Preview("Dark, large text") {
    TimelineSubtitleMenu(text: previewText(.classicalAntiquity, standing: 14), current: .classicalAntiquity) { _ in }
        .padding(Spacing.l)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
