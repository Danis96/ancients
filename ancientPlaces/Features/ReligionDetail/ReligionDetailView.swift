//
//  ReligionDetailView.swift
//  ancientPlaces
//

import SwiftUI

struct ReligionDetailView: View {
    @State private var viewModel: ReligionDetailViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: ReligionDetailViewModel) {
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
        case .loaded(let religion):
            ScrollView {
                ReligionDetailContent(
                    religion: religion,
                    sacredPlaces: viewModel.sacredPlaces,
                    selectedImageIndex: $viewModel.selectedImageIndex,
                    selectedImage: viewModel.selectedImage(of: religion),
                    onBack: backAction,
                    onClose: { router.dismissModal() },
                    onSelectPlace: { router.present(.placeDetail(id: $0)) }
                )
            }
        case .failed(let error):
            ErrorView(title: L10n.Religion.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        }
    }

    private var backAction: (() -> Void)? {
        guard let destination = viewModel.backDestination else { return nil }
        return { router.present(destination) }
    }
}

@MainActor
private func previewSheet(_ id: Religion.ID) -> some View {
    Color.clear.sheet(isPresented: .constant(true)) {
        ReligionDetailView(viewModel: ReligionDetailViewModel(
            id: id,
            peopleID: "egyptians",
            placeID: "giza",
            placeService: MockPlaceService()
        ))
    }
    .environment(AppRouter())
}

#Preview {
    previewSheet("egyptian")
}

#Preview("Dark") {
    previewSheet("sumerian")
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewSheet("gobekliTepe")
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewSheet("nowhere")
}
