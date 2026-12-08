//
//  PlacesMapViewModelFilterTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

/// Search filters thinning out the map pins.
@MainActor
struct PlacesMapViewModelFilterTests {
    private let discovery = DiscoveryStore()

    private func loaded() async -> PlacesMapViewModel {
        let viewModel = PlacesMapViewModel(
            placeService: MockPlaceService(),
            historyEventService: MockHistoryEventService(),
            mapLayerService: MockMapLayerService(),
            timeline: TimelineStore(scale: DeepTimeScale(currentYear: 2026)),
            discovery: discovery
        )
        await viewModel.load()
        // Zoomed in far enough that no pins cluster.
        viewModel.cameraChanged(longitudeSpan: 0.01)
        return viewModel
    }

    @Test func noFilterShowsEveryPin() async {
        let viewModel = await loaded()

        #expect(!viewModel.isFiltered)
        #expect(viewModel.pins.count == HardcodedPlaceService.places.count)
        #expect(viewModel.filteredCount == HardcodedPlaceService.places.count)
    }

    @Test func filterHidesPins() async {
        let viewModel = await loaded()

        discovery.filter = PlaceFilter(kinds: [.tomb])

        #expect(viewModel.isFiltered)
        #expect(Set(viewModel.pins.map(\.id)) == ["giza", "djoser", "newgrange", "meroe", "terracotta", "daisenkofun", "pazyryk", "hypogeum"])
        #expect(viewModel.filteredCount == 8)
    }

    @Test func selectedPlaceStaysWhenFilteredOut() async {
        let viewModel = await loaded()
        discovery.filter = PlaceFilter(kinds: [.tomb])

        viewModel.selectedPlaceID = "stonehenge"

        #expect(viewModel.pins.contains(.place(HardcodedPlaceService.stonehenge)))
        #expect(viewModel.filteredCount == 8)
    }

    @Test func clearFiltersShowsEverything() async {
        let viewModel = await loaded()
        discovery.filter = PlaceFilter(regions: [.asia])

        viewModel.clearFilters()

        #expect(!viewModel.isFiltered)
        #expect(discovery.filter == PlaceFilter())
        #expect(viewModel.pins.count == HardcodedPlaceService.places.count)
    }
}
