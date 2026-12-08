//
//  ReligionFactsCard.swift
//  ancientPlaces
//

import SwiftUI

/// What the evidence shows next to what scholars still debate.
struct ReligionFactsCard: View {
    let established: [LocalizedStringResource]
    let debated: [LocalizedStringResource]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.l) {
            if !established.isEmpty {
                FactGroup(title: L10n.Religion.established, symbol: "checkmark.circle.fill", tint: .green, items: established)
            }
            if !debated.isEmpty {
                FactGroup(title: L10n.Religion.debated, symbol: "questionmark.circle.fill", tint: .orange, items: debated)
            }
        }
    }
}

private struct FactGroup: View {
    let title: LocalizedStringResource
    let symbol: String
    let tint: Color
    let items: [LocalizedStringResource]

    var body: some View {
        PlaceSection(title: title) {
            GroupedCard {
                VStack(alignment: .leading, spacing: Spacing.m - 4) {
                    ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                        Label {
                            Text(item).font(.body)
                        } icon: {
                            Image(systemName: symbol)
                                .foregroundStyle(tint)
                                .accessibilityHidden(true)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ScrollView {
        ReligionFactsCard(
            established: HardcodedPlaceService.sumerianReligion.established,
            debated: HardcodedPlaceService.sumerianReligion.debated
        )
        .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ScrollView {
        ReligionFactsCard(
            established: HardcodedPlaceService.minoanReligion.established,
            debated: HardcodedPlaceService.minoanReligion.debated
        )
        .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
