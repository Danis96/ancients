//
//  LookAroundService.swift
//  ancientPlaces
//

import CoreLocation
// MapKit does not mark `MKLookAroundSceneRequest` / `MKLookAroundScene` as Sendable yet. The request is a local value
// and the scene is an immutable snapshot that is only used on the main actor, so the hand-off is safe.
@preconcurrency import MapKit

/// Street-level imagery for a site. Returns `nil` where Apple has no coverage.
protocol LookAroundService: Sendable {
    @MainActor
    func scene(at coordinate: CLLocationCoordinate2D) async throws -> MKLookAroundScene?
}

/// Asks Apple Maps for the nearest Look Around scene.
struct AppleLookAroundService: LookAroundService {
    @MainActor
    func scene(at coordinate: CLLocationCoordinate2D) async throws -> MKLookAroundScene? {
        try await MKLookAroundSceneRequest(coordinate: coordinate).scene
    }
}
