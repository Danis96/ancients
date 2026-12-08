//
//  PlacesMapView.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

struct PlacesMapView: View {
    @State private var viewModel: PlacesMapViewModel
    @State private var position: MapCameraPosition = PlacesMapViewModel.homeCamera
    @State private var style: MapStyleOption = .standard
    @Namespace private var mapScope

    @Environment(AppRouter.self) private var router
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(viewModel: PlacesMapViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        Map(position: $position, selection: $viewModel.selectedPlaceID, scope: mapScope) {
            // Blue dot only once location is allowed from search's Nearby. Never asks by itself.
            UserAnnotation()
            ForEach(viewModel.visibleOverlays) { overlay in
                PaleoOverlayContent(overlay: overlay)
            }
            ForEach(viewModel.visibleRoutes) { route in
                HistoricRouteContent(route: route, lines: viewModel.lines(for: route))
            }
            ForEach(viewModel.pins) { pin in
                switch pin {
                case .place(let place):
                    Annotation(place.name, coordinate: place.coordinate, anchor: .center) {
                        PlaceMarker(
                            place: place,
                            phase: viewModel.phase(for: place),
                            isSelected: viewModel.selectedPlaceID == place.id,
                            showsCaption: viewModel.isScrubbed
                        )
                    }
                    .annotationTitles(.hidden)
                    .tag(place.id)
                case .cluster(let cluster):
                    Annotation(L10n.MapLayers.clusterTitle(cluster.places.count), coordinate: cluster.coordinate, anchor: .center) {
                        ClusterMarker(cluster: cluster, isStanding: viewModel.isAnyStanding(in: cluster)) {
                            viewModel.zoom(to: cluster)
                        }
                    }
                    .annotationTitles(.hidden)
                }
            }
        }
        .mapStyle(style.mapStyle)
        .onMapCameraChange(frequency: .onEnd) { context in
            viewModel.cameraChanged(longitudeSpan: context.region.span.longitudeDelta)
        }
        .mapControls {
            MapScaleView()
        }
        .overlay(alignment: .topTrailing) {
            VStack(spacing: Spacing.s) {
                MapSearchButton { router.present(.search) }
                MapStyleMenu(
                    style: $style,
                    showsRoutes: $viewModel.showsRoutes,
                    showsCoastlines: $viewModel.showsCoastlines,
                    onCompareYears: openYearComparison
                )
                MapCompass(scope: mapScope)
            }
            .padding(Spacing.m)
        }
        .overlay(alignment: .topLeading) {
            if isLoaded, viewModel.isFiltered {
                MapFilterBadge(
                    shown: viewModel.filteredCount,
                    total: viewModel.places.count,
                    onOpen: { router.present(.search) },
                    onClear: { viewModel.clearFilters() }
                )
                .padding(Spacing.m)
                .transition(.opacity)
            }
        }
        .animation(.snappy, value: viewModel.isFiltered)
        .mapScope(mapScope)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if isLoaded { ThroughTimePanel(viewModel: viewModel) }
        }
        .overlay { stateOverlay }
        .navigationTitle(Text(L10n.Map.title))
        .toolbarVisibility(.hidden, for: .navigationBar)
        .task { await load() }
        .task(id: viewModel.isPlaying) {
            if viewModel.isPlaying { await viewModel.runAutoplay() }
        }
        .onChange(of: viewModel.selectedPlaceID) { _, id in selectionChanged(to: id) }
        .onChange(of: router.sheet) { _, sheet in sheetChanged(to: sheet) }
        .onChange(of: viewModel.cameraRequest) { _, request in
            if let camera = viewModel.camera(for: request) { moveCamera(to: camera) }
        }
    }

    @ViewBuilder
    private var stateOverlay: some View {
        switch viewModel.state {
        case .idle, .loaded:
            EmptyView()
        case .loading:
            ProgressView { Text(L10n.Map.loading) }
                .padding(Spacing.l)
                .background(.regularMaterial, in: .rect(cornerRadius: 16))
        case .failed(let error):
            ErrorView(title: L10n.Map.errorTitle, error: error) {
                Task { await load() }
            }
            .background(.regularMaterial)
        }
    }

    // MARK: Actions

    private func load() async {
        guard !isLoaded else { return }
        await viewModel.load()
    }

    private var isLoaded: Bool {
        if case .loaded = viewModel.state { true } else { false }
    }

    /// Marker tapped (or deselected by tapping empty map).
    private func selectionChanged(to id: Place.ID?) {
        guard let id else {
            if router.sheet != nil { router.dismissModal() }
            if let overview = viewModel.overviewCamera { moveCamera(to: overview) }
            return
        }
        viewModel.stopAutoplay()
        if let place = viewModel.selectedPlace {
            moveCamera(to: viewModel.cameraTarget(for: place))
        }
        let destination = SheetDestination.placeDetail(id: id)
        if router.sheet != destination { router.present(destination) }
    }

    /// Sheet dismissed (swipe or close button) or opened by a deep link.
    private func sheetChanged(to sheet: SheetDestination?) {
        switch sheet {
        case nil:
            if viewModel.selectedPlaceID != nil { viewModel.selectedPlaceID = nil }
        case .placeDetail(let id):
            if viewModel.selectedPlaceID != id { viewModel.selectedPlaceID = id }
        case .peopleDetail(_, let placeID), .religionDetail(_, _, let placeID):
            // Keep the place selected while its people or religion sheet is up.
            if let placeID, viewModel.selectedPlaceID != placeID { viewModel.selectedPlaceID = placeID }
        case .sunPath(let placeID):
            // Keep the place selected while its Sun Path is up.
            if viewModel.selectedPlaceID != placeID { viewModel.selectedPlaceID = placeID }
        case .search, .compareSites, .yearComparison:
            // Keep the selection: clearing it here would close this sheet (see `selectionChanged`).
            break
        case .pilgrimPrimer, .pilgrimStory:
            // Pilgrim tab sheets: not about the map.
            break
        }
    }

    private func openYearComparison() {
        viewModel.stopAutoplay()
        let years = YearComparisonViewModel.defaultYears(selected: viewModel.selectedYear)
        router.present(.yearComparison(left: years.left, right: years.right))
    }

    private func moveCamera(to target: MapCameraPosition) {
        if reduceMotion {
            position = target
        } else {
            withAnimation(.smooth(duration: 1.2)) { position = target }
        }
    }
}

@MainActor
private func previewMap(
    _ service: MockPlaceService = MockPlaceService(),
    year: Int? = nil,
    filter: PlaceFilter = PlaceFilter()
) -> some View {
    NavigationStack {
        PlacesMapView(viewModel: PlacesMapViewModel(
            placeService: service,
            historyEventService: MockHistoryEventService(),
            mapLayerService: MockMapLayerService(),
            timeline: TimelineStore(scale: DeepTimeScale(currentYear: 2026), selectedYear: year),
            discovery: DiscoveryStore(filter: filter)
        ))
    }
    .environment(AppRouter())
}

#Preview {
    previewMap()
}

#Preview("3000 BCE, dark") {
    previewMap(year: -3_000)
        .preferredColorScheme(.dark)
}

#Preview("8000 BCE, Doggerland") {
    previewMap(year: -8_000)
}

#Preview("Loading, large text") {
    previewMap(MockPlaceService(delay: .seconds(3600)))
        .dynamicTypeSize(.accessibility3)
}

#Preview("Long text") {
    previewMap(year: -9_500)
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewMap(MockPlaceService(behavior: .failure(.network)))
}

#Preview("Filtered: tombs") {
    previewMap(filter: PlaceFilter(kinds: [.tomb]))
}
