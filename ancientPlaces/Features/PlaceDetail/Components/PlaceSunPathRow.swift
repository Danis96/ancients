//
//  PlaceSunPathRow.swift
//  ancientPlaces
//

import SwiftUI

/// Place card row that opens Sun Path. Names the sightline when the monument has one.
struct PlaceSunPathRow: View {
    let alignment: SolarAlignment?
    let onOpen: () -> Void

    var body: some View {
        Button(action: onOpen) {
            GroupedCard {
                HStack(spacing: Spacing.m) {
                    Image(systemName: "sun.horizon.fill")
                        .font(.title2)
                        .foregroundStyle(.orange)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(L10n.SunPath.title)
                            .font(.headline)
                            .foregroundStyle(.primary)
                        Text(subtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.leading)
                    }
                    Spacer(minLength: 0)
                    Image(systemName: "chevron.right")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.tertiary)
                        .accessibilityHidden(true)
                }
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }

    private var subtitle: LocalizedStringResource {
        guard let alignment else { return L10n.SunPath.rowPlain }
        return L10n.SunPath.rowAligned(String(localized: L10n.SunPath.sightline(alignment.event, isRising: alignment.isRising)))
    }
}

#Preview {
    VStack {
        PlaceSunPathRow(alignment: HardcodedPlaceService.stonehenge.solarAlignments.first) {}
        PlaceSunPathRow(alignment: nil) {}
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, large text") {
    PlaceSunPathRow(alignment: HardcodedPlaceService.newgrange.solarAlignments.first) {}
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
