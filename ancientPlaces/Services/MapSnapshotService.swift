//
//  MapSnapshotService.swift
//  ancientPlaces
//

import CoreLocation
// MapKit does not mark `MKMapSnapshotter` / `MKMapSnapshot` as Sendable yet. Both are created, awaited and read
// on the main actor only, so no value crosses an isolation boundary.
@preconcurrency import MapKit
import UIKit

/// What a static map image is drawn for: its size on screen, the screen scale and the appearance.
struct MapSnapshotSize: Equatable, Sendable {
    let width: CGFloat
    let height: CGFloat
    let displayScale: CGFloat
    let isDark: Bool
}

/// A static map image of a region. A live `Map` inside a scroll view costs frames; a picture does not.
protocol MapSnapshotService: Sendable {
    @MainActor
    func snapshot(of region: MKCoordinateRegion, size: MapSnapshotSize) async throws -> UIImage?
}

/// Renders the region with `MKMapSnapshotter`, without points of interest.
struct AppleMapSnapshotService: MapSnapshotService {
    @MainActor
    func snapshot(of region: MKCoordinateRegion, size: MapSnapshotSize) async throws -> UIImage? {
        guard size.width > 0, size.height > 0 else { return nil }
        let options = MKMapSnapshotter.Options()
        options.region = region
        options.size = CGSize(width: size.width, height: size.height)
        options.pointOfInterestFilter = .excludingAll
        options.traitCollection = UITraitCollection { traits in
            traits.userInterfaceStyle = size.isDark ? .dark : .light
            traits.displayScale = size.displayScale
        }
        return try await MKMapSnapshotter(options: options).start().image
    }
}
