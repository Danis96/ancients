//
//  PlaceLocationMap.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Small static map with a pin in the middle, showing where the place is.
/// A picture instead of a live `Map`, so the place card scrolls without hitches.
struct PlaceLocationMap: View {
    let snapshot: UIImage?
    /// Called with the size and appearance the map is shown at, and again whenever they change.
    let onSizeChange: (MapSnapshotSize) async -> Void

    @Environment(\.displayScale) private var displayScale
    @Environment(\.colorScheme) private var colorScheme
    @State private var width: CGFloat = 0

    static let height: CGFloat = 140

    private var size: MapSnapshotSize {
        MapSnapshotSize(width: width, height: Self.height, displayScale: displayScale, isDark: colorScheme == .dark)
    }

    var body: some View {
        Color(.secondarySystemFill)
            .frame(height: Self.height)
            .overlay {
                if let snapshot {
                    Image(uiImage: snapshot)
                        .resizable()
                        .scaledToFill()
                        .transition(.opacity)
                }
            }
            .overlay {
                Image(systemName: "mappin.circle.fill")
                    .font(.title)
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.white, .red)
            }
            .clipped()
            .animation(.easeIn(duration: 0.2), value: snapshot)
            .onGeometryChange(for: CGFloat.self) { $0.size.width.rounded() } action: { width = $0 }
            .task(id: size) {
                guard size.width > 0 else { return }
                await onSizeChange(size)
            }
            .accessibilityHidden(true)
    }
}

/// Draws the picture with the mock service, as the place card would.
private struct PlaceLocationMapPreview: View {
    @State private var snapshot: UIImage?

    var body: some View {
        PlaceLocationMap(snapshot: snapshot) { size in
            snapshot = try? await MockMapSnapshotService().snapshot(
                of: .init(center: HardcodedPlaceService.stonehenge.coordinate, latitudinalMeters: 1, longitudinalMeters: 1),
                size: size
            )
        }
        .clipShape(.rect(cornerRadius: 12))
        .padding(Spacing.m)
    }
}

#Preview {
    PlaceLocationMapPreview()
}

#Preview("Placeholder") {
    PlaceLocationMap(snapshot: nil) { _ in }
        .padding(Spacing.m)
}

#Preview("Dark") {
    PlaceLocationMapPreview()
        .preferredColorScheme(.dark)
}
