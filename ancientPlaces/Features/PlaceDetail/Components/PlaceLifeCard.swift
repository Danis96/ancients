//
//  PlaceLifeCard.swift
//  ancientPlaces
//

import SwiftUI

/// "Life Story": a line from the build year to today with the peak band and the abandonment,
/// then rows for Built, At Its Height, Abandoned (or Still Standing) and Rediscovered.
struct PlaceLifeCard: View {
    let place: Place
    let currentYear: Int

    var body: some View {
        GroupedCard {
            VStack(alignment: .leading, spacing: Spacing.m) {
                LifeLine(place: place, currentYear: currentYear)
                    .accessibilityHidden(true)

                VStack(spacing: Spacing.s) {
                    row(L10n.Life.built, icon: "hammer", value: L10n.Common.approxYear(place.builtYear))
                    if let peak = place.peakYears {
                        row(L10n.Life.peak, icon: "sparkles", value: L10n.Life.yearRange(peak))
                    }
                    if let abandoned = place.abandonedYear {
                        row(L10n.Life.abandoned, icon: "building.columns", value: L10n.Common.approxYear(abandoned))
                    } else {
                        row(L10n.Life.stillStanding, icon: "checkmark.circle", value: L10n.Life.today)
                    }
                    if let rediscovered = place.rediscoveredYear {
                        row(L10n.Life.rediscovered, icon: "magnifyingglass", value: L10n.Life.modernYear(rediscovered))
                    }
                }
            }
        }
    }

    private func row(_ title: LocalizedStringResource, icon: String, value: LocalizedStringResource) -> some View {
        LabeledContent {
            Text(value)
                .monospacedDigit()
        } label: {
            Label { Text(title) } icon: { Image(systemName: icon).foregroundStyle(.secondary) }
        }
        .font(.subheadline)
    }
}

/// Build year to today: solid while in use, accent band for the peak, faint after abandonment, a dot at rediscovery.
private struct LifeLine: View {
    let place: Place
    let currentYear: Int

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let endX = width * fraction(place.abandonedYear ?? currentYear)
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(.tertiarySystemFill))
                    .frame(height: 4)
                Capsule()
                    .fill(Color(.systemGray))
                    .frame(width: max(endX, 6), height: 4)
                if let peak = place.peakYears {
                    let startX = width * fraction(peak.lowerBound)
                    Capsule()
                        .fill(Color.accentColor)
                        .frame(width: max(width * fraction(peak.upperBound) - startX, 6), height: 8)
                        .offset(x: startX)
                }
                Circle()
                    .fill(Color.accentColor)
                    .frame(width: 10, height: 10)
                if let rediscovered = place.rediscoveredYear {
                    Circle()
                        .strokeBorder(Color.accentColor, lineWidth: 2)
                        .background(Circle().fill(Color(.secondarySystemGroupedBackground)))
                        .frame(width: 10, height: 10)
                        .offset(x: min(width * fraction(rediscovered), width - 10))
                }
            }
            .frame(maxHeight: .infinity)
        }
        .frame(height: 12)
    }

    private func fraction(_ year: Int) -> Double {
        let span = currentYear - place.builtYear
        guard span > 0 else { return 0 }
        return min(max(Double(year - place.builtYear) / Double(span), 0), 1)
    }
}

#Preview {
    VStack(spacing: Spacing.m) {
        PlaceLifeCard(place: HardcodedPlaceService.machupicchu, currentYear: 2026)
        PlaceLifeCard(place: HardcodedPlaceService.stonehenge, currentYear: 2026)
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, large text") {
    ScrollView {
        PlaceLifeCard(place: HardcodedPlaceService.goboklitepe, currentYear: 2026)
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
