//
//  LocationService.swift
//  ancientPlaces
//

import CoreLocation

/// Outcome of a one-off location request.
enum LocationResult: Equatable, Sendable {
    case located(MapPoint)
    /// The user (or a device policy) said no.
    case denied
    /// Location services are off or no fix could be found.
    case unavailable
}

protocol LocationService: Sendable {
    /// True when reading the location will not show a permission prompt.
    @MainActor var isAuthorized: Bool { get }
    /// Asks for when-in-use permission if needed, then returns the first fix.
    @MainActor func currentLocation() async -> LocationResult
}

/// Core Location with the iOS 18 async APIs: no delegate, no dispatch queues.
struct LiveLocationService: LocationService {
    @MainActor var isAuthorized: Bool {
        switch CLLocationManager().authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways: true
        default: false
        }
    }

    @MainActor func currentLocation() async -> LocationResult {
        // While the session is alive Core Location shows the when-in-use prompt (once) and keeps updates coming.
        let session = CLServiceSession(authorization: .whenInUse)
        defer { session.invalidate() }
        do {
            for try await update in CLLocationUpdate.liveUpdates() {
                if let location = update.location {
                    return .located(MapPoint(location.coordinate.latitude, location.coordinate.longitude))
                }
                if update.authorizationDenied || update.authorizationDeniedGlobally || update.authorizationRestricted {
                    return .denied
                }
                // `locationUnavailable` and `authorizationRequestInProgress` are temporary: keep waiting.
                // The caller's task is cancelled when the search sheet closes, which ends the loop.
            }
        } catch {
            return .unavailable
        }
        return .unavailable
    }
}
