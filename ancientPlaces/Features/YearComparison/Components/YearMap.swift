//
//  YearMap.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// One half of the split map: pins, routes and coastlines as they were in that side's year.
/// Pan and zoom only, so both halves stay easy to keep in sync.
struct YearMap: View {
    let viewModel: YearComparisonViewModel
    let side: YearComparisonViewModel.Side
    @Binding var position: MapCameraPosition

    var body: some View {
        Map(position: $position, interactionModes: [.pan, .zoom]) {
            ForEach(viewModel.visibleOverlays(on: side)) { overlay in
                PaleoOverlayContent(overlay: overlay)
            }
            ForEach(viewModel.visibleRoutes(on: side)) { route in
                HistoricRouteContent(route: route, lines: viewModel.lines(for: route, on: side))
            }
            ForEach(viewModel.pins) { pin in
                switch pin {
                case .place(let place):
                    Annotation(place.name, coordinate: place.coordinate, anchor: .center) {
                        PlaceMarker(place: place, phase: viewModel.phase(for: place, on: side), isSelected: false, showsCaption: true)
                    }
                    .annotationTitles(.hidden)
                case .cluster(let cluster):
                    Annotation(L10n.MapLayers.clusterTitle(cluster.places.count), coordinate: cluster.coordinate, anchor: .center) {
                        ClusterMarker(cluster: cluster, isStanding: viewModel.isAnyStanding(in: cluster, on: side)) {}
                            .allowsHitTesting(false)
                    }
                    .annotationTitles(.hidden)
                }
            }
        }
        .mapStyle(.standard(elevation: .realistic, emphasis: .muted, pointsOfInterest: .excludingAll))
    }
}

@MainActor
private func previewYearMap(_ year: Int?) -> some View {
    let viewModel = YearComparisonViewModel(
        leftYear: year,
        rightYear: nil,
        scale: DeepTimeScale(currentYear: 2026),
        placeService: MockPlaceService(),
        mapLayerService: MockMapLayerService(),
        historyEventService: MockHistoryEventService()
    )
    return YearMap(viewModel: viewModel, side: .left, position: .constant(MapRegion.europeMiddleEast.camera))
        .task { await viewModel.load() }
}

#Preview("3000 BCE") {
    previewYearMap(-3_000)
}

#Preview("8000 BCE, dark, large text") {
    previewYearMap(-8_000)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
