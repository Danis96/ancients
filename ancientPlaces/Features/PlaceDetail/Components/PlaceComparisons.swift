//
//  PlaceComparisons.swift
//  ancientPlaces
//

import SwiftUI

/// Rows like "Stonehenge · 6,500 yrs later" that open the other site.
/// Collapsed, only the first few rows show, with a "Show All" row below them.
struct PlaceComparisons: View {
    /// Rows visible while collapsed.
    static let collapsedCount = 4

    let comparisons: [PlaceComparison]
    let onSelect: (Place.ID) -> Void
    /// Long-press "Compare with …". Opens Compare Sites with this row's site.
    var onCompare: (Place.ID) -> Void = { _ in }

    @State private var isExpanded = false

    private var isCollapsible: Bool { comparisons.count > Self.collapsedCount }

    private var visibleComparisons: ArraySlice<PlaceComparison> {
        isExpanded || !isCollapsible ? comparisons[...] : comparisons.prefix(Self.collapsedCount)
    }

    var body: some View {
        GroupedCard(padding: 0) {
            VStack(spacing: 0) {
                ForEach(visibleComparisons) { comparison in
                    row(comparison)
                    if comparison.id != visibleComparisons.last?.id || isCollapsible {
                        divider
                    }
                }
                if isCollapsible {
                    toggleRow
                }
            }
        }
    }

    private var divider: some View {
        Divider().padding(.leading, Spacing.m + 36 + Spacing.m - 4)
    }

    private var toggleRow: some View {
        Button {
            withAnimation(.snappy) { isExpanded.toggle() }
        } label: {
            HStack {
                Text(isExpanded ? L10n.PlaceDetail.showLess : L10n.PlaceDetail.showAll(comparisons.count))
                    .font(.body)
                    .foregroundStyle(Color.accentColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "chevron.down")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color.accentColor)
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s + 2)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityValue(Text(isExpanded ? L10n.PlaceDetail.expanded : L10n.PlaceDetail.collapsed))
    }

    private func row(_ comparison: PlaceComparison) -> some View {
        Button {
            onSelect(comparison.place.id)
        } label: {
            HStack(spacing: Spacing.m - 4) {
                PlaceImageView(image: comparison.place.image, aspectRatio: 1, maxPointSize: 36)
                    .frame(width: 36, height: 36)
                    .clipShape(.circle)
                Text(L10n.Common.separated(String(localized: comparison.place.name), String(localized: distance(comparison))))
                    .font(.body)
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s + 2)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button { onCompare(comparison.place.id) } label: {
                Label {
                    Text(L10n.SiteCompare.compareWith(String(localized: comparison.place.name)))
                } icon: {
                    Image(systemName: "arrow.left.arrow.right")
                }
            }
        }
        .accessibilityAction(named: Text(L10n.SiteCompare.compareWith(String(localized: comparison.place.name)))) {
            onCompare(comparison.place.id)
        }
    }

    private func distance(_ comparison: PlaceComparison) -> LocalizedStringResource {
        comparison.isLater ? L10n.PlaceDetail.yearsLater(comparison.years) : L10n.PlaceDetail.yearsEarlier(comparison.years)
    }
}

private let previewComparisons = [
    PlaceComparison(place: HardcodedPlaceService.stonehenge, years: 6_500, isLater: true),
    PlaceComparison(place: HardcodedPlaceService.giza, years: 6_900, isLater: true)
]

private let manyPreviewComparisons = HardcodedPlaceService.places.prefix(10).map {
    PlaceComparison(place: $0, years: 1_000, isLater: true)
}

#Preview {
    PlaceComparisons(comparisons: previewComparisons) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Collapsible") {
    ScrollView {
        PlaceComparisons(comparisons: manyPreviewComparisons) { _ in }
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ScrollView {
        PlaceComparisons(comparisons: manyPreviewComparisons) { _ in }
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
