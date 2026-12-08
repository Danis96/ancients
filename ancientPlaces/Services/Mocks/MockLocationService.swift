//
//  MockLocationService.swift
//  ancientPlaces
//

import Foundation

/// Fixed location result for previews and tests. Defaults to central London, not yet authorized.
struct MockLocationService: LocationService {
    var result: LocationResult = .located(MapPoint(51.5072, -0.1276))
    var isAuthorized = false
    /// Artificial latency. Cancelling it gives `.unavailable`.
    var delay: Duration = .zero

    func currentLocation() async -> LocationResult {
        if delay > .zero {
            do {
                try await Task.sleep(for: delay)
            } catch {
                return .unavailable
            }
        }
        return result
    }
}
