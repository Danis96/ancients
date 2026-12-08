//
//  MapShortcutChips.swift
//  ancientPlaces
//

import SwiftUI

/// Row of capsule buttons on the timeline panel: "All eras", a "Moments" menu, then one per `MapRegion`.
/// Scrolls sideways when the text is large.
struct MapShortcutChips: View {
    let isScrubbed: Bool
    var selectedYear: Int? = nil
    var moments: [TimelineMoment] = []
    let onAllEras: () -> Void
    var onMoment: (TimelineMoment) -> Void = { _ in }
    let onRegion: (MapRegion) -> Void

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 0) {
                MapChip(title: L10n.Timeline.allEras, hint: L10n.Timeline.allErasHint, action: onAllEras)
                    .foregroundStyle(isScrubbed ? Color.accentColor : .secondary)
                    .disabled(!isScrubbed)

                if !moments.isEmpty {
                    MomentsChip(moments: moments, selectedYear: selectedYear, onSelect: onMoment)
                }

                ForEach(MapRegion.allCases) { region in
                    MapChip(title: region.title, hint: L10n.Map.regionHint) { onRegion(region) }
                        .foregroundStyle(Color.accentColor)
                }
            }
        }
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
    }
}

/// One capsule. The visible capsule is inset so the tap target stays 44 pt tall.
private struct MapChip: View {
    let title: LocalizedStringResource
    let hint: LocalizedStringResource
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)
                .padding(.horizontal, Spacing.m - 4)
                .padding(.vertical, 6)
                .frame(minHeight: 44)
                .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .background(Color(.tertiarySystemFill), in: .capsule.inset(by: 6))
        .accessibilityHint(Text(hint))
    }
}

/// Capsule menu of famous moments; the one at the needle's year has a checkmark.
private struct MomentsChip: View {
    let moments: [TimelineMoment]
    let selectedYear: Int?
    let onSelect: (TimelineMoment) -> Void

    var body: some View {
        Menu {
            Section {
                ForEach(moments) { moment in
                    Button { onSelect(moment) } label: {
                        if moment.year == selectedYear {
                            Label { Text(moment.title) } icon: { Image(systemName: "checkmark") }
                        } else {
                            Text(moment.title)
                        }
                    }
                }
            } header: {
                Text(L10n.Moments.header)
            }
        } label: {
            HStack(spacing: 4) {
                Text(L10n.Moments.menu)
                    .lineLimit(1)
                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .accessibilityHidden(true)
            }
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(Color.accentColor)
            .padding(.horizontal, Spacing.m - 4)
            .padding(.vertical, 6)
            .frame(minHeight: 44)
            .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .background(Color(.tertiarySystemFill), in: .capsule.inset(by: 6))
        .accessibilityHint(Text(L10n.Moments.hint))
    }
}

#Preview {
    MapShortcutChips(isScrubbed: true, selectedYear: -2_560, moments: HardcodedHistoryEventService.moments, onAllEras: {}, onRegion: { _ in })
        .padding(Spacing.m)
}

#Preview("Today, dark") {
    MapShortcutChips(isScrubbed: false, onAllEras: {}, onRegion: { _ in })
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
}

#Preview("Large text") {
    MapShortcutChips(isScrubbed: true, onAllEras: {}, onRegion: { _ in })
        .padding(Spacing.m)
        .dynamicTypeSize(.accessibility3)
}
