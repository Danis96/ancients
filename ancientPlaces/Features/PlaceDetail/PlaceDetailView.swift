//
//  PlaceDetailView.swift
//  ancientPlaces
//

import SwiftUI

struct PlaceDetailView: View {
    @State private var viewModel: PlaceDetailViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: PlaceDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .task { await viewModel.load() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .loaded(let place):
            ScrollView {
                PlaceDetailContent(
                    place: place,
                    age: viewModel.age(of: place),
                    allPlaces: viewModel.allPlaces,
                    people: viewModel.people,
                    comparisons: viewModel.comparisons,
                    lookAroundScene: viewModel.lookAroundScene,
                    mapSnapshot: viewModel.mapSnapshot,
                    scale: viewModel.scale,
                    mapsURL: viewModel.mapsURL(for: place),
                    onClose: { router.dismissModal() },
                    onShowInTime: showInTime,
                    onSelectPlace: { router.present(.placeDetail(id: $0)) },
                    onSelectPeople: { router.present(.peopleDetail(id: $0, placeID: place.id)) },
                    onCompare: { router.present(.compareSites(firstID: place.id, secondID: $0)) },
                    onOpenSunPath: { router.present(.sunPath(placeID: place.id)) },
                    onMapSizeChange: { await viewModel.loadMapSnapshot(size: $0) }
                )
            }
        case .failed(let error):
            ErrorView(title: L10n.PlaceDetail.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        }
    }

    /// Moves the needle to the build year and closes the card so the map shows that moment.
    private func showInTime() {
        viewModel.showInTime()
        router.dismissModal()
    }
}

@MainActor
private func previewSheet(_ id: Place.ID) -> some View {
    let timeline = TimelineStore(scale: DeepTimeScale(currentYear: 2026))
    return Color.clear.sheet(isPresented: .constant(true)) {
        PlaceDetailView(viewModel: PlaceDetailViewModel(
            id: id,
            placeService: MockPlaceService(),
            lookAroundService: MockLookAroundService(),
            mapSnapshotService: MockMapSnapshotService(),
            timeline: timeline
        ))
            .presentationDetents([.medium, .large])
    }
    .environment(AppRouter())
}

#Preview {
    previewSheet("stonehenge")
}

#Preview("Dark") {
    previewSheet("giza")
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewSheet("goboklitepe")
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewSheet("nowhere")
}
