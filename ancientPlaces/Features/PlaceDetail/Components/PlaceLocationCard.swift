//
//  PlaceLocationCard.swift
//  ancientPlaces
//

import SwiftUI

/// Small static map, coordinates and an Open button.
struct PlaceLocationCard: View {
    let place: Place
    let mapsURL: URL?
    var snapshot: UIImage?
    var onSizeChange: (MapSnapshotSize) async -> Void = { _ in }

    var body: some View {
        GroupedCard(padding: 0) {
            VStack(alignment: .leading, spacing: 0) {
                PlaceLocationMap(snapshot: snapshot, onSizeChange: onSizeChange)
                HStack(spacing: Spacing.s) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(place.country)
                            .font(.subheadline.weight(.semibold))
                        Text(L10n.Common.separated(
                            String(localized: L10n.PlaceDetail.latitude(place.latitude)),
                            String(localized: L10n.PlaceDetail.longitude(place.longitude))
                        ))
                        .font(.footnote.monospacedDigit())
                        .foregroundStyle(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .frame(maxWidth: .infinity, alignment: .leading)

                    if let mapsURL {
                        Link(destination: mapsURL) { Text(L10n.PlaceDetail.open) }
                            .buttonStyle(.bordered)
                            .buttonBorderShape(.capsule)
                            .accessibilityLabel(Text(L10n.PlaceDetail.openInMaps))
                    }
                }
                .padding(Spacing.m)
            }
        }
        .clipShape(.rect(cornerRadius: 12))
    }
}

#Preview {
    PlaceLocationCard(place: HardcodedPlaceService.stonehenge, mapsURL: URL(string: "https://maps.apple.com"))
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    PlaceLocationCard(place: HardcodedPlaceService.giza, mapsURL: URL(string: "https://maps.apple.com"))
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
