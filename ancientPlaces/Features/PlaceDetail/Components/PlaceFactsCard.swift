//
//  PlaceFactsCard.swift
//  ancientPlaces
//

import SwiftUI

/// Inset-grouped list of facts with SF Symbols.
struct PlaceFactsCard: View {
    let facts: [PlaceFact]

    var body: some View {
        GroupedCard(padding: 0) {
            VStack(spacing: 0) {
                ForEach(facts) { fact in
                    FactRow(fact: fact)
                        .padding(.horizontal, Spacing.m)
                        .padding(.vertical, Spacing.s + 4)
                    if fact.id != facts.last?.id {
                        Divider().padding(.leading, Spacing.m)
                    }
                }
            }
        }
    }
}

#Preview {
    PlaceFactsCard(facts: HardcodedPlaceService.giza.facts)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    PlaceFactsCard(facts: HardcodedPlaceService.stonehenge.facts)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
