//
//  PlaceActions.swift
//  ancientPlaces
//

import SwiftUI

/// "Show in Time" (filled, accent) and "Open in Maps". Stack vertically at large text sizes.
struct PlaceActions: View {
    let mapsURL: URL?
    let onShowInTime: () -> Void

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: Spacing.s) { buttons }
            VStack(spacing: Spacing.s) { buttons }
        }
        .controlSize(.large)
    }

    @ViewBuilder
    private var buttons: some View {
        Button(action: onShowInTime) {
            Label { Text(L10n.PlaceDetail.showInTime) } icon: { Image(systemName: "clock.arrow.circlepath") }
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)

        if let mapsURL {
            Link(destination: mapsURL) {
                Label { Text(L10n.PlaceDetail.openInMaps) } icon: { Image(systemName: "map") }
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
        }
    }
}

#Preview {
    PlaceActions(mapsURL: URL(string: "https://maps.apple.com")) {}
        .padding(Spacing.m)
}

#Preview("Dark, large text") {
    PlaceActions(mapsURL: URL(string: "https://maps.apple.com")) {}
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
