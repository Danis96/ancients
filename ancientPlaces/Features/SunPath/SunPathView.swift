//
//  SunPathView.swift
//  ancientPlaces
//

import SwiftUI

/// Sun Path sheet: satellite map with sun rays on top, controls and readout scrolling below.
struct SunPathView: View {
    @State private var viewModel: SunPathViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: SunPathViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .task { await viewModel.load() }
            .background { DayPlayer(viewModel: viewModel) }
            .sensoryFeedback(.alignment, trigger: viewModel.alignmentHits)
            .onChange(of: viewModel.alignmentHits) {
                AccessibilityNotification.Announcement(String(localized: L10n.SunPath.aligned)).post()
            }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .loaded(let place):
            VStack(spacing: 0) {
                SunPathHeader(
                    placeName: place.name,
                    onBack: { router.present(.placeDetail(id: place.id)) },
                    onClose: { router.dismissModal() }
                )
                SunPathMap(viewModel: viewModel, place: place)
                    .containerRelativeFrame(.vertical) { height, _ in height * 0.42 }
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.m) {
                        SunArcCard(viewModel: viewModel, place: place)
                        SunPathControls(viewModel: viewModel)
                        HorizonCard(viewModel: viewModel)
                        SunPathReadout(viewModel: viewModel)
                    }
                    .padding(Spacing.m)
                }
            }
        case .failed(let error):
            ErrorView(title: L10n.SunPath.title, error: error) {
                Task { await viewModel.load() }
            }
        }
    }
}

/// Back, title with the place name, close.
private struct SunPathHeader: View {
    let placeName: LocalizedStringResource
    let onBack: () -> Void
    let onClose: () -> Void

    var body: some View {
        HStack(spacing: Spacing.s) {
            Button(action: onBack) { CircleIcon(systemName: "chevron.left") }
                .accessibilityLabel(Text(L10n.SunPath.back))
            VStack(alignment: .leading, spacing: 0) {
                Text(L10n.SunPath.title)
                    .font(.system(.title3, design: .rounded, weight: .bold))
                    .accessibilityAddTraits(.isHeader)
                Text(placeName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: Spacing.s)
            Button(action: onClose) { CircleIcon(systemName: "xmark") }
                .accessibilityLabel(Text(L10n.Common.close))
        }
        .padding(.horizontal, Spacing.s)
        .padding(.vertical, Spacing.s)
    }
}

/// Drives "Play Day" once per display frame. Stops ticking when paused.
private struct DayPlayer: View {
    let viewModel: SunPathViewModel

    var body: some View {
        TimelineView(.animation(paused: !viewModel.isPlaying)) { context in
            Color.clear
                .onChange(of: context.date) { _, date in viewModel.tick(at: date) }
        }
        .accessibilityHidden(true)
    }
}

@MainActor
private func previewSheet(_ id: Place.ID) -> some View {
    Color.clear.sheet(isPresented: .constant(true)) {
        SunPathView(viewModel: SunPathViewModel(placeID: id, initialYear: nil, currentYear: 2026, placeService: MockPlaceService()))
            .presentationDetents([.large])
    }
    .environment(AppRouter())
}

#Preview {
    previewSheet("stonehenge")
}

#Preview("Dark") {
    previewSheet("newgrange")
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewSheet("giza")
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewSheet("nowhere")
}
