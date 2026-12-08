//
//  MockLookAroundService.swift
//  ancientPlaces
//

import CoreLocation
import MapKit

/// No network: reports "no coverage" or an error. `MKLookAroundScene` has no public initializer,
/// so a found scene can only come from `AppleLookAroundService`.
struct MockLookAroundService: LookAroundService {
    enum Behavior: Sendable {
        case noCoverage
        case failure(AppError)
        /// Waits before answering, for cancellation tests.
        case delayed(Duration)
    }

    let behavior: Behavior

    init(behavior: Behavior = .noCoverage) {
        self.behavior = behavior
    }

    @MainActor
    func scene(at coordinate: CLLocationCoordinate2D) async throws -> MKLookAroundScene? {
        switch behavior {
        case .noCoverage:
            return nil
        case .failure(let error):
            throw error
        case .delayed(let duration):
            try await Task.sleep(for: duration)
            return nil
        }
    }
}
