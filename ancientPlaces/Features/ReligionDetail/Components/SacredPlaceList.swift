//
//  SacredPlaceList.swift
//  ancientPlaces
//

import SwiftUI

/// Rows with a photo, name and country that open the place card.
struct SacredPlaceList: View {
    let places: [Place]
    let onSelect: (Place.ID) -> Void

    @ScaledMetric(relativeTo: .body) private var thumbSize: CGFloat = 44

    var body: some View {
        GroupedCard(padding: 0) {
            VStack(spacing: 0) {
                ForEach(places) { place in
                    row(place)
                    if place.id != places.last?.id {
                        Divider().padding(.leading, Spacing.m + thumbSize + Spacing.m - 4)
                    }
                }
            }
        }
    }

    private func row(_ place: Place) -> some View {
        Button {
            onSelect(place.id)
        } label: {
            HStack(spacing: Spacing.m - 4) {
                PlaceImageView(image: place.image, aspectRatio: 1)
                    .frame(width: thumbSize, height: thumbSize)
                    .clipShape(.rect(cornerRadius: 8))
                VStack(alignment: .leading, spacing: 2) {
                    Text(place.name)
                        .font(.body)
                        .foregroundStyle(.primary)
                    Text(place.country)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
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
    }
}

#Preview {
    SacredPlaceList(places: [HardcodedPlaceService.giza, HardcodedPlaceService.djoser]) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    SacredPlaceList(places: [HardcodedPlaceService.newgrange, HardcodedPlaceService.ggantija]) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
