//
//  PlaceSection.swift
//  ancientPlaces
//

import SwiftUI

/// Rounded section heading above a card in the place card.
struct PlaceSection<Content: View>: View {
    let title: LocalizedStringResource
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text(title)
                .font(.title3.bold())
                .fontDesign(.rounded)
                .accessibilityAddTraits(.isHeader)
            content
        }
    }
}

#Preview {
    PlaceSection(title: L10n.PlaceDetail.about) {
        GroupedCard { Text(HardcodedPlaceService.giza.summary) }
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    PlaceSection(title: L10n.PlaceDetail.inDeepTime) {
        GroupedCard { Text(HardcodedPlaceService.stonehenge.summary) }
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
