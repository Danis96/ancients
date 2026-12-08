//
//  PlaceHeader.swift
//  ancientPlaces
//

import SwiftUI

/// Name and subtitle with circular share and close buttons, like an Apple Maps place card.
struct PlaceHeader: View {
    let place: Place
    let shareURL: URL?
    var onCompare: (() -> Void)? = nil
    let onClose: () -> Void

    @ScaledMetric(relativeTo: .title) private var nameSize: CGFloat = 30

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.s) {
            VStack(alignment: .leading, spacing: 2) {
                Text(place.name)
                    .font(.system(size: nameSize, weight: .bold, design: .rounded))
                    .accessibilityAddTraits(.isHeader)
                Text(place.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if let onCompare {
                Button(action: onCompare) {
                    CircleIcon(systemName: "arrow.left.arrow.right")
                }
                .accessibilityLabel(Text(L10n.SiteCompare.button))
            }
            if let shareURL {
                ShareLink(item: shareURL, subject: Text(place.name), message: Text(place.subtitle)) {
                    CircleIcon(systemName: "square.and.arrow.up")
                }
                .accessibilityLabel(Text(L10n.PlaceDetail.share))
            }
            Button(action: onClose) {
                CircleIcon(systemName: "xmark")
            }
            .accessibilityLabel(Text(L10n.Common.close))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PlaceHeader(place: HardcodedPlaceService.stonehenge, shareURL: URL(string: "https://maps.apple.com")) {}
        .padding(Spacing.m)
}

#Preview("Dark, long text") {
    PlaceHeader(place: HardcodedPlaceService.goboklitepe, shareURL: URL(string: "https://maps.apple.com")) {}
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
