//
//  DownsampledAssetImage.swift
//  ancientPlaces
//

import SwiftUI

/// A bundled photo decoded off the main thread at the size it is shown. Empty until it is ready;
/// a photo decoded before appears at once.
struct DownsampledAssetImage: View {
    let name: String
    let maxPointSize: CGFloat
    var contentMode: ContentMode = .fill

    @Environment(\.displayScale) private var displayScale
    /// The decoded photo and what it was decoded for, so a reused view never shows another site's photo.
    @State private var decoded: Decoded?

    private var key: TaskKey { TaskKey(name: name, maxPixelSize: (maxPointSize * displayScale).rounded(.up)) }

    var body: some View {
        let key = key
        let image = decoded?.key == key
            ? decoded?.image
            : PlaceImageCache.shared.cachedImage(named: key.name, maxPixelSize: key.maxPixelSize)
        ZStack {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
                    .transition(.opacity)
            }
        }
        .task(id: key) {
            guard image == nil,
                  let loaded = await PlaceImageCache.shared.image(named: key.name, maxPixelSize: key.maxPixelSize)
            else { return }
            withAnimation(.easeIn(duration: 0.15)) { decoded = Decoded(key: key, image: loaded) }
        }
    }

    private struct Decoded {
        let key: TaskKey
        let image: UIImage
    }

    private struct TaskKey: Equatable {
        let name: String
        let maxPixelSize: CGFloat
    }
}

#Preview {
    DownsampledAssetImage(name: "place-giza", maxPointSize: 80)
        .frame(width: 80, height: 80)
        .clipShape(.circle)
        .padding(Spacing.m)
}

#Preview("Dark") {
    DownsampledAssetImage(name: "place-stonehenge", maxPointSize: 320)
        .frame(height: 180)
        .clipShape(.rect(cornerRadius: 12))
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
}
