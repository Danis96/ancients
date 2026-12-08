//
//  LifespanBars.swift
//  ancientPlaces
//

import SwiftUI

/// Both sites' lifespans on one shared axis, from the older site's build year to now.
/// Solid while standing; a faint line after abandonment. Decorative: the text lines say the same for VoiceOver.
struct LifespanBars: View {
    let comparison: SiteComparison
    let currentYear: Int

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            LifespanRow(place: comparison.older, start: start, end: currentYear, tint: .accentColor)
            LifespanRow(place: comparison.younger, start: start, end: currentYear, tint: Color(.systemGray))
            HStack {
                Text(L10n.Timeline.year(start))
                Spacer()
                Text(L10n.Timeline.rulerNow)
            }
            .font(.caption2)
            .foregroundStyle(.secondary)
            .monospacedDigit()
        }
        .accessibilityHidden(true)
    }

    private var start: Int { comparison.older.builtYear }
}

private struct LifespanRow: View {
    let place: Place
    let start: Int
    let end: Int
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(place.name)
                .font(.caption.weight(.semibold))
                .fontDesign(.rounded)
            GeometryReader { proxy in
                let width = proxy.size.width
                let builtX = width * fraction(place.builtYear)
                let endX = width * fraction(place.abandonedYear ?? end)
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(.tertiarySystemFill))
                    if place.abandonedYear != nil {
                        Capsule()
                            .fill(tint.opacity(0.25))
                            .frame(width: max(width - endX, 0), height: 2)
                            .offset(x: endX)
                    }
                    Capsule()
                        .fill(tint)
                        .frame(width: max(endX - builtX, 6))
                        .offset(x: builtX)
                }
            }
            .frame(height: 8)
        }
    }

    private func fraction(_ year: Int) -> Double {
        guard end > start else { return 0 }
        return min(max(Double(year - start) / Double(end - start), 0), 1)
    }
}

#Preview {
    GroupedCard {
        LifespanBars(
            comparison: SiteComparison(HardcodedPlaceService.goboklitepe, HardcodedPlaceService.stonehenge, currentYear: 2026),
            currentYear: 2026
        )
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, large text") {
    GroupedCard {
        LifespanBars(
            comparison: SiteComparison(HardcodedPlaceService.caral, HardcodedPlaceService.machupicchu, currentYear: 2026),
            currentYear: 2026
        )
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
