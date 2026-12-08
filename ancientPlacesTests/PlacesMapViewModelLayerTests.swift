//
//  PlacesMapViewModelLayerTests.swift
//  ancientPlacesTests
//

import MapKit
import Testing
@testable import ancientPlaces

@MainActor
struct PlacesMapViewModelLayerTests {
    private let timeline = TimelineStore(scale: DeepTimeScale(currentYear: 2026))

    private func makeViewModel(_ layers: MockMapLayerService = MockMapLayerService()) -> PlacesMapViewModel {
        PlacesMapViewModel(
            placeService: MockPlaceService(),
            historyEventService: MockHistoryEventService(),
            mapLayerService: layers,
            timeline: timeline,
            autoplayInterval: .zero
        )
    }

    @Test func loadsLayers() async {
        let viewModel = makeViewModel()

        await viewModel.load()

        #expect(viewModel.routes == HardcodedMapLayerService.routes)
        #expect(viewModel.overlays == HardcodedMapLayerService.overlays)
    }

    @Test func layerErrorStillLoadsPlaces() async {
        let viewModel = makeViewModel(MockMapLayerService(behavior: .failure(.network)))

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.places))
        #expect(viewModel.routes.isEmpty)
        #expect(viewModel.overlays.isEmpty)
    }

    @Test func noLayersToday() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        #expect(viewModel.visibleRoutes.isEmpty)
        #expect(viewModel.visibleOverlays.isEmpty)
    }

    @Test func layersFollowTheTimeline() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        timeline.selectedYear = -8_000
        #expect(viewModel.visibleOverlays.map(\.id) == ["doggerland", "persianGulf", "greenSahara"])
        #expect(viewModel.visibleRoutes.isEmpty)

        timeline.selectedYear = -2_000
        #expect(viewModel.visibleOverlays.isEmpty)
        #expect(viewModel.visibleRoutes.map(\.id) == ["tinRoute", "austronesian"])
    }

    @Test func togglesHideLayers() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        timeline.selectedYear = -8_000

        viewModel.showsCoastlines = false
        #expect(viewModel.visibleOverlays.isEmpty)

        timeline.selectedYear = 0
        #expect(!viewModel.visibleRoutes.isEmpty)
        viewModel.showsRoutes = false
        #expect(viewModel.visibleRoutes.isEmpty)
    }

    @Test func zoomToClusterRequestsItsPlaces() async throws {
        let viewModel = makeViewModel()
        await viewModel.load()
        let cluster = PinCluster(places: [HardcodedPlaceService.giza, HardcodedPlaceService.djoser])

        viewModel.zoom(to: cluster)

        #expect(viewModel.cameraRequest.target == .places(["giza", "djoser"]))
        let region = try #require(PlacesMapViewModel.region(fitting: cluster.places))
        #expect(region.span.longitudeDelta < 1)
        #expect(viewModel.camera(for: viewModel.cameraRequest) != nil)
    }

    @Test func cameraForUnknownPlacesIsNil() {
        let viewModel = makeViewModel()

        viewModel.zoom(to: PinCluster(places: [HardcodedPlaceService.giza, HardcodedPlaceService.djoser]))

        #expect(viewModel.camera(for: viewModel.cameraRequest) == nil)
    }

    @Test func pinsClusterByVisibleSpan() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        viewModel.cameraChanged(longitudeSpan: 360)
        let zoomedOut = viewModel.pins.count
        viewModel.cameraChanged(longitudeSpan: 0.01)

        #expect(zoomedOut < viewModel.pins.count)
        #expect(viewModel.pins.count == HardcodedPlaceService.places.count)
    }

    @Test func selectedPlaceStaysOutOfClusters() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        viewModel.cameraChanged(longitudeSpan: 360)

        viewModel.selectedPlaceID = "giza"

        #expect(viewModel.pins.contains(.place(HardcodedPlaceService.giza)))
    }

    @Test func clusterStandsIfAnyMemberStands() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        let cluster = PinCluster(places: [HardcodedPlaceService.giza, HardcodedPlaceService.goboklitepe])

        timeline.selectedYear = -9_000
        #expect(viewModel.isAnyStanding(in: cluster))
        timeline.selectedYear = -10_000
        #expect(!viewModel.isAnyStanding(in: cluster))
    }
}
