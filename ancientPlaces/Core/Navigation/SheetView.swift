//
//  SheetView.swift
//  ancientPlaces
//

import SwiftUI

struct SheetView: View {
    let destination: SheetDestination
    @Environment(\.dependencies) private var dependencies
    @Environment(TimelineStore.self) private var timeline
    @Environment(DiscoveryStore.self) private var discovery

    var body: some View {
        switch destination {
        case .placeDetail(let id):
            PlaceDetailView(viewModel: PlaceDetailViewModel(
                id: id,
                placeService: dependencies.placeService,
                lookAroundService: dependencies.lookAroundService,
                mapSnapshotService: dependencies.mapSnapshotService,
                timeline: timeline
            ))
                // New id = new ViewModel, even when the sheet stays up (tapping another marker).
                .id(destination)
                .presentationDetents([.medium, .large])
                .presentationBackgroundInteraction(.enabled(upThrough: .medium))
                .presentationDragIndicator(.visible)
        case .peopleDetail(let id, let placeID):
            PeopleDetailView(viewModel: PeopleDetailViewModel(id: id, placeID: placeID, placeService: dependencies.placeService))
                .id(destination)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        case .religionDetail(let id, let peopleID, let placeID):
            ReligionDetailView(viewModel: ReligionDetailViewModel(
                id: id,
                peopleID: peopleID,
                placeID: placeID,
                placeService: dependencies.placeService
            ))
            .id(destination)
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        case .compareSites(let firstID, let secondID):
            SiteComparisonView(viewModel: SiteComparisonViewModel(
                firstID: firstID,
                secondID: secondID,
                scale: timeline.scale,
                placeService: dependencies.placeService
            ))
            .id(destination)
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        case .yearComparison(let left, let right):
            YearComparisonView(viewModel: YearComparisonViewModel(
                leftYear: left,
                rightYear: right,
                scale: timeline.scale,
                placeService: dependencies.placeService,
                mapLayerService: dependencies.mapLayerService,
                historyEventService: dependencies.historyEventService
            ))
            .presentationDetents([.large])
            // Dragging the map must not pull the sheet down; the close button dismisses.
            .interactiveDismissDisabled()
        case .sunPath(let placeID):
            SunPathView(viewModel: SunPathViewModel(
                placeID: placeID,
                initialYear: timeline.selectedYear,
                currentYear: timeline.scale.currentYear,
                placeService: dependencies.placeService
            ))
            .id(destination)
            .presentationDetents([.large])
            // Panning the map must not pull the sheet down; the close button dismisses.
            .interactiveDismissDisabled()
        case .pilgrimPrimer(let routeID):
            PilgrimPrimerView(viewModel: PilgrimPrimerViewModel(
                routeID: routeID,
                stepService: dependencies.stepService,
                journeyStore: dependencies.journeyStore,
                contentService: dependencies.pilgrimContentService
            ))
            .id(destination)
            // Tall primer: the length choice and Begin need the full height.
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        case .pilgrimStory(let routeID, let waypointIDs):
            PilgrimStoryView(viewModel: PilgrimStoryViewModel(
                routeID: routeID,
                waypointIDs: waypointIDs,
                contentService: dependencies.pilgrimContentService,
                journeyStore: dependencies.journeyStore
            ))
            .id(destination)
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        case .search:
            PlaceSearchView(viewModel: PlaceSearchViewModel(
                placeService: dependencies.placeService,
                locationService: dependencies.locationService,
                discovery: discovery
            ))
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
    }
}
