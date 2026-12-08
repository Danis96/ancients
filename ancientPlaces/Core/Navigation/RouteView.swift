//
//  RouteView.swift
//  ancientPlaces
//

import SwiftUI

/// The only place where routes become views and ViewModels get their dependencies.
struct RouteView: View {
    let route: Route
    @Environment(\.dependencies) private var dependencies
    @Environment(TimelineStore.self) private var timeline

    var body: some View {
        switch route {
        case .placeDetail(let id):
            PlaceDetailView(viewModel: PlaceDetailViewModel(
                id: id,
                placeService: dependencies.placeService,
                lookAroundService: dependencies.lookAroundService,
                mapSnapshotService: dependencies.mapSnapshotService,
                timeline: timeline
            ))
        }
    }
}
