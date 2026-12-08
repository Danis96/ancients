//
//  ClusterMarker.swift
//  ancientPlaces
//

import SwiftUI

/// Several nearby places as one pin: the first place's photo with a count badge, like Photos "Places".
/// Gray when none of them stands at the selected year. Tapping zooms in.
struct ClusterMarker: View {
    let cluster: PinCluster
    let isStanding: Bool
    let action: () -> Void

    @ScaledMetric(relativeTo: .body) private var size: CGFloat = 44

    var body: some View {
        Button(action: action) {
            photo
                .frame(width: size, height: size)
                .overlay(alignment: .topTrailing) { badge }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(L10n.MapLayers.clusterLabel(
            count: cluster.places.count,
            names: cluster.places.map { String(localized: $0.name) }.formatted(.list(type: .and))
        )))
        .accessibilityHint(Text(L10n.MapLayers.clusterHint))
    }

    @ViewBuilder
    private var photo: some View {
        if let first = cluster.places.first {
            PlaceImageView(image: first.image, aspectRatio: 1)
                .saturation(isStanding ? 1 : 0)
                .opacity(isStanding ? 1 : 0.7)
                .clipShape(.circle)
                .background(Color(.systemGray4), in: .circle)
                .overlay { Circle().strokeBorder(isStanding ? .white : Color(.systemGray2), lineWidth: 3) }
                .shadow(color: .black.opacity(0.3), radius: 3, y: 1)
        }
    }

    private var badge: some View {
        Text(cluster.places.count, format: .number)
            .font(.caption2.weight(.bold))
            .fontDesign(.rounded)
            .monospacedDigit()
            .foregroundStyle(.white)
            .padding(.horizontal, 5)
            .frame(minWidth: size * 0.45, minHeight: size * 0.45)
            .background(Color.accentColor, in: .capsule)
            .overlay { Capsule().strokeBorder(.white, lineWidth: 1.5) }
            .offset(x: size * 0.15, y: -size * 0.15)
            .fixedSize()
    }
}

#Preview {
    HStack(spacing: Spacing.l * 2) {
        ClusterMarker(cluster: PinCluster(places: [HardcodedPlaceService.giza, HardcodedPlaceService.djoser]), isStanding: true) {}
        ClusterMarker(cluster: PinCluster(places: [HardcodedPlaceService.stonehenge, HardcodedPlaceService.newgrange]), isStanding: false) {}
    }
    .padding(Spacing.l)
}

#Preview("Dark, large text") {
    ClusterMarker(
        cluster: PinCluster(places: Array(HardcodedPlaceService.places.prefix(12))),
        isStanding: true
    ) {}
    .padding(Spacing.l)
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
