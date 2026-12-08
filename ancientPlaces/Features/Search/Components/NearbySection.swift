//
//  NearbySection.swift
//  ancientPlaces
//

import SwiftUI
import UIKit // UIApplication.openSettingsURLString

/// "Nearby" list section: a button to ask for the location, progress, the closest sites, or why there are none.
struct NearbySection: View {
    let state: PlaceSearchViewModel.NearbyState
    let places: [PlaceSearchViewModel.NearbyPlace]
    let onLocate: () -> Void
    let onSelect: (Place) -> Void

    @Environment(\.openURL) private var openURL

    var body: some View {
        Section {
            content
        } header: {
            Text(L10n.Search.nearby)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch state {
        case .idle:
            Button(action: onLocate) {
                Label { Text(L10n.Search.showNearby) } icon: { Image(systemName: "location") }
            }
            .accessibilityHint(Text(L10n.Search.showNearbyHint))
        case .locating:
            HStack(spacing: Spacing.s) {
                ProgressView()
                Text(L10n.Search.locating)
                    .foregroundStyle(.secondary)
            }
            .accessibilityElement(children: .combine)
        case .located:
            if places.isEmpty {
                Text(L10n.Search.noMatchesTitle)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(places) { nearby in
                    SearchResultRow(place: nearby.place, distance: nearby.distance) { onSelect(nearby.place) }
                }
            }
        case .denied:
            message(L10n.Search.locationDenied, button: L10n.Search.openSettings) {
                if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
            }
        case .unavailable:
            message(L10n.Search.locationUnavailable, button: L10n.Common.retry, action: onLocate)
        }
    }

    private func message(
        _ text: LocalizedStringResource,
        button: LocalizedStringResource,
        action: @escaping () -> Void
    ) -> some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text(text)
                .foregroundStyle(.secondary)
            Button(action: action) { Text(button) }
                .buttonStyle(.borderless)
        }
    }
}

private let previewNearby = [
    PlaceSearchViewModel.NearbyPlace(place: HardcodedPlaceService.stonehenge, distance: 126_400),
    PlaceSearchViewModel.NearbyPlace(place: HardcodedPlaceService.newgrange, distance: 468_900)
]

#Preview {
    List {
        NearbySection(state: .idle, places: [], onLocate: {}, onSelect: { _ in })
        NearbySection(state: .locating, places: [], onLocate: {}, onSelect: { _ in })
        NearbySection(state: .located(MapPoint(51.5, -0.12)), places: previewNearby, onLocate: {}, onSelect: { _ in })
    }
}

#Preview("Denied, dark, large text") {
    List {
        NearbySection(state: .denied, places: [], onLocate: {}, onSelect: { _ in })
        NearbySection(state: .unavailable, places: [], onLocate: {}, onSelect: { _ in })
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
