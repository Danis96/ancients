//
//  PilgrimPrimerView.swift
//  ancientPlaces
//

import SwiftUI

/// Health primer and length picker. Begin asks for Health read access, then starts the journey.
struct PilgrimPrimerView: View {
    @State private var viewModel: PilgrimPrimerViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: PilgrimPrimerViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .task { await viewModel.load() }
            .onChange(of: viewModel.didStart) { _, didStart in
                if didStart { router.dismissModal() }
            }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .loaded(let route):
            ScrollView {
                VStack(spacing: Spacing.l) {
                    PrimerHeader(route: route)
                    VStack(spacing: Spacing.m) {
                        PrimerFeatureRow(systemImage: "heart.text.square", title: L10n.Pilgrim.Primer.healthTitle, detail: L10n.Pilgrim.Primer.healthDetail)
                        PrimerFeatureRow(systemImage: "lock", title: L10n.Pilgrim.Primer.deviceTitle, detail: L10n.Pilgrim.Primer.deviceDetail)
                    }
                    VStack(alignment: .leading, spacing: Spacing.s) {
                        JourneyLengthPicker(selection: viewModel.length) { viewModel.length = $0 }
                        Text(L10n.Pilgrim.Primer.footnote(route.distanceText, route.waypoints.count))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, Spacing.m)
                    }
                }
                .padding(.horizontal, Spacing.l)
                .padding(.bottom, Spacing.l)
            }
            .safeAreaInset(edge: .top, spacing: 0) {
                HStack {
                    Spacer()
                    Button { router.dismissModal() } label: { CircleIcon(systemName: "xmark") }
                        .accessibilityLabel(Text(L10n.Common.close))
                }
                .padding(.horizontal, Spacing.s)
                .padding(.top, Spacing.s)
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                PrimerActions(
                    isStarting: viewModel.isStarting,
                    error: viewModel.startError,
                    onBegin: { Task { await viewModel.begin() } },
                    onNotNow: { router.dismissModal() }
                )
            }
        case .failed(let error):
            ErrorView(title: L10n.Pilgrim.Primer.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        }
    }
}

/// Walker in an accent circle, "Walk the Silk Road", from → to.
private struct PrimerHeader: View {
    let route: PilgrimRoute

    @ScaledMetric(relativeTo: .title) private var circle: CGFloat = 56

    var body: some View {
        VStack(spacing: Spacing.s) {
            Image(systemName: "figure.walk")
                .font(.title.weight(.semibold))
                .foregroundStyle(.white)
                .frame(width: circle, height: circle)
                .background(Color.accentColor, in: .circle)
                .accessibilityHidden(true)
            Text(L10n.Pilgrim.Primer.title(String(localized: route.name)))
                .font(.system(.title, design: .rounded, weight: .bold))
                .accessibilityAddTraits(.isHeader)
                .padding(.top, 4)
            if let start = route.waypoints.first, let end = route.waypoints.last {
                Text(L10n.Pilgrim.Primer.subtitle(String(localized: start.name), String(localized: end.name)))
                    .foregroundStyle(.secondary)
            }
        }
        .multilineTextAlignment(.center)
    }
}

/// "Begin Journey" and "Not Now", pinned to the bottom; the start error sits above them.
private struct PrimerActions: View {
    let isStarting: Bool
    let error: AppError?
    let onBegin: () -> Void
    let onNotNow: () -> Void

    var body: some View {
        VStack(spacing: 4) {
            if let error {
                Text(error.errorDescription ?? String(localized: L10n.Error.generic))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 4)
            }
            Button(action: onBegin) {
                ZStack {
                    Text(L10n.Pilgrim.Primer.begin)
                        .opacity(isStarting ? 0 : 1)
                    if isStarting {
                        ProgressView()
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(isStarting)
            Button(action: onNotNow) {
                Text(L10n.Pilgrim.Primer.notNow)
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
        }
        .padding(.horizontal, Spacing.l)
        .padding(.vertical, Spacing.s)
        .background(.bar)
    }
}

@MainActor
private func previewPrimer(_ routeID: PilgrimRoute.ID, steps: MockStepService = MockStepService()) -> some View {
    Color.clear.sheet(isPresented: .constant(true)) {
        PilgrimPrimerView(viewModel: PilgrimPrimerViewModel(
            routeID: routeID,
            stepService: steps,
            journeyStore: InMemoryJourneyStore(),
            contentService: MockPilgrimContentService()
        ))
        .presentationDetents([.large])
    }
    .environment(AppRouter())
}

#Preview {
    previewPrimer("silkRoad")
}

#Preview("Dark, AX5") {
    previewPrimer("silkRoad")
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}

#Preview("Begin fails") {
    previewPrimer("silkRoad", steps: MockStepService(error: .generic))
}

#Preview("Error") {
    previewPrimer("nowhere")
}
