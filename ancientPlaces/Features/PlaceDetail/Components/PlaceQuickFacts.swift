//
//  PlaceQuickFacts.swift
//  ancientPlaces
//

import SwiftUI

/// BUILT · AGE · COUNTRY with dividers, like Apple Maps. Stacks vertically when the text gets too large.
struct PlaceQuickFacts: View {
    let place: Place
    /// Rounded age today.
    let age: Int

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .top, spacing: Spacing.m) {
                item(title: L10n.PlaceDetail.built, value: L10n.Common.approxYear(place.builtYear))
                Divider()
                item(title: L10n.PlaceDetail.age, value: L10n.PlaceDetail.ageValue(age))
                Divider()
                item(title: L10n.PlaceDetail.country, value: place.country)
            }
            .fixedSize(horizontal: false, vertical: true)
            VStack(alignment: .leading, spacing: Spacing.s) {
                item(title: L10n.PlaceDetail.built, value: L10n.Common.approxYear(place.builtYear))
                Divider()
                item(title: L10n.PlaceDetail.age, value: L10n.PlaceDetail.ageValue(age))
                Divider()
                item(title: L10n.PlaceDetail.country, value: place.country)
            }
        }
    }

    private func item(title: LocalizedStringResource, value: LocalizedStringResource) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.caption2.weight(.semibold))
                .textCase(.uppercase)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.subheadline.weight(.semibold))
                .fontDesign(.rounded)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    PlaceQuickFacts(place: HardcodedPlaceService.goboklitepe, age: 11_500)
        .padding(Spacing.m)
}

#Preview("Dark, large text") {
    PlaceQuickFacts(place: HardcodedPlaceService.goboklitepe, age: 11_500)
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility2)
}
