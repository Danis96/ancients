//
//  PlaceImageView.swift
//  ancientPlaces
//

import SwiftUI

/// Renders a bundled asset or a remote image in a fixed aspect ratio.
/// `.fill` crops to the frame; `.fit` shows the whole image on a neutral background.
/// With `maxPointSize`, a bundled asset is decoded off the main thread at that size (see `PlaceImageCache`).
struct PlaceImageView: View {
    let image: PlaceImage
    var aspectRatio: CGFloat = 16.0 / 9.0
    var contentMode: ContentMode = .fill
    /// Longest side the image is shown at, in points. `nil` draws the full asset.
    var maxPointSize: CGFloat?

    var body: some View {
        Color(.secondarySystemFill)
            .aspectRatio(aspectRatio, contentMode: .fit)
            .overlay { content }
            .clipped()
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private var content: some View {
        switch image {
        case .asset(let name):
            if let maxPointSize {
                DownsampledAssetImage(name: name, maxPointSize: maxPointSize, contentMode: contentMode)
            } else {
                Image(name)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            }
        case .remote(let url):
            remote(url)
        }
    }

    private func remote(_ url: URL) -> some View {
        AsyncImage(url: url, transaction: Transaction(animation: .easeIn)) { phase in
            switch phase {
            case .success(let loaded):
                loaded.resizable().aspectRatio(contentMode: contentMode)
            case .failure:
                Image(systemName: "photo")
                    .foregroundStyle(.secondary)
            case .empty:
                ProgressView()
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview("Asset") {
    PlaceImageView(image: .asset(name: "place-giza"))
        .clipShape(.rect(cornerRadius: 12))
        .padding(Spacing.m)
}

#Preview("Downsampled thumbnail") {
    PlaceImageView(image: .asset(name: "place-stonehenge"), aspectRatio: 1, maxPointSize: 44)
        .frame(width: 44, height: 44)
        .clipShape(.circle)
        .padding(Spacing.m)
}

#Preview("Remote, dark") {
    PlaceImageView(image: .remote(url: URL(fileURLWithPath: "/nonexistent.jpg")))
        .clipShape(.rect(cornerRadius: 12))
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
}
