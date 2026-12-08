//
//  GroupedCard.swift
//  ancientPlaces
//

import SwiftUI

/// Inset-grouped card, like the sections of an Apple Maps place card.
struct GroupedCard<Content: View>: View {
    var padding: CGFloat = Spacing.m
    @ViewBuilder let content: Content

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12))
    }
}

#Preview {
    GroupedCard { Text(verbatim: "Card content") }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    GroupedCard { Text(HardcodedPlaceService.stonehenge.summary) }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
