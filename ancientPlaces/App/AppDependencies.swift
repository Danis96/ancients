//
//  AppDependencies.swift
//  ancientPlaces
//

import SwiftUI

struct AppDependencies: Sendable {
    let placeService: any PlaceService
    let historyEventService: any HistoryEventService
    let lookAroundService: any LookAroundService
    let mapSnapshotService: any MapSnapshotService
    let mapLayerService: any MapLayerService
    let locationService: any LocationService
    let stepService: any StepService
    let journeyStore: any JourneyStore
    let pilgrimContentService: any PilgrimContentService

    /// The app's real services. The journey store is built by the app, which owns the `ModelContainer`.
    static func live(journeyStore: any JourneyStore) -> AppDependencies {
        AppDependencies(
            placeService: HardcodedPlaceService(),
            historyEventService: HardcodedHistoryEventService(),
            lookAroundService: AppleLookAroundService(),
            mapSnapshotService: AppleMapSnapshotService(),
            mapLayerService: HardcodedMapLayerService(),
            locationService: LiveLocationService(),
            stepService: LiveStepService(),
            journeyStore: journeyStore,
            pilgrimContentService: HardcodedPilgrimContentService()
        )
    }

    static let mock = AppDependencies(
        placeService: MockPlaceService(),
        historyEventService: MockHistoryEventService(),
        lookAroundService: MockLookAroundService(),
        mapSnapshotService: MockMapSnapshotService(),
        mapLayerService: MockMapLayerService(),
        locationService: MockLocationService(),
        stepService: MockStepService(),
        journeyStore: InMemoryJourneyStore(),
        pilgrimContentService: MockPilgrimContentService()
    )
}

extension EnvironmentValues {
    @Entry var dependencies: AppDependencies = .mock
}
