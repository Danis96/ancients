//
//  PeopleDetailView.swift
//  ancientPlaces
//

import SwiftUI

struct PeopleDetailView: View {
    @State private var viewModel: PeopleDetailViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: PeopleDetailViewModel) {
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
        case .loaded(let people):
            ScrollView {
                PeopleDetailContent(
                    people: people,
                    onBack: backAction,
                    onClose: { router.dismissModal() },
                    onOpenReligion: {
                        router.present(.religionDetail(id: people.religionID, peopleID: people.id, placeID: viewModel.placeID))
                    }
                )
            }
        case .failed(let error):
            ErrorView(title: L10n.People.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        }
    }

    private var backAction: (() -> Void)? {
        guard let placeID = viewModel.placeID else { return nil }
        return { router.present(.placeDetail(id: placeID)) }
    }
}

@MainActor
private func previewSheet(_ id: People.ID) -> some View {
    Color.clear.sheet(isPresented: .constant(true)) {
        PeopleDetailView(viewModel: PeopleDetailViewModel(id: id, placeID: "giza", placeService: MockPlaceService()))
    }
    .environment(AppRouter())
}

#Preview {
    previewSheet("egyptians")
}

#Preview("Dark") {
    previewSheet("sumerians")
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewSheet("minoans")
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewSheet("nowhere")
}
