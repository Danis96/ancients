//
//  PlaceLookAroundCard.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Apple Look Around preview. Tapping it opens the full-screen Look Around viewer.
struct PlaceLookAroundCard: View {
    let scene: MKLookAroundScene
    let placeName: LocalizedStringResource

    @ScaledMetric(relativeTo: .body) private var height: CGFloat = 180

    var body: some View {
        LookAroundPreview(
            initialScene: scene,
            allowsNavigation: true,
            showsRoadLabels: false,
            pointsOfInterest: .excludingAll,
            badgePosition: .bottomTrailing
        )
        .frame(height: min(height, 320))
        .clipShape(.rect(cornerRadius: 12))
        .accessibilityLabel(Text(L10n.PlaceDetail.lookAroundLabel(String(localized: placeName))))
    }
}

/// Previews load a real scene, so they need a network connection. Without coverage they show nothing.
private struct LookAroundCardPreview: View {
    let place: Place
    @State private var scene: MKLookAroundScene?

    var body: some View {
        VStack {
            if let scene {
                PlaceLookAroundCard(scene: scene, placeName: place.name)
            } else {
                ProgressView()
            }
        }
        .padding(Spacing.m)
        .task { scene = try? await AppleLookAroundService().scene(at: place.coordinate) }
    }
}

#Preview {
    LookAroundCardPreview(place: HardcodedPlaceService.stonehenge)
}

#Preview("Dark, large text") {
    LookAroundCardPreview(place: HardcodedPlaceService.giza)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
