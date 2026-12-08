//
//  PilgrimView.swift
//  ancientPlaces
//

import SwiftUI

/// Pilgrim tab: route picker, active journey, completed summary.
struct PilgrimView: View {
    @State private var viewModel: PilgrimViewModel
    @State private var isConfirmingAbandon = false
    @Environment(AppRouter.self) private var router
    @Environment(\.scenePhase) private var scenePhase

    init(viewModel: PilgrimViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .navigationTitle(Text(L10n.Pilgrim.title))
            .toolbar(isOnJourney ? .hidden : .automatic, for: .navigationBar)
            // Reloads on appear, on foreground, when a sheet closes (primer, story) and for a deep link,
            // then follows the Health total until any of them changes or the tab disappears.
            .task(id: trigger) {
                guard scenePhase == .active else { return }
                await viewModel.load()
                openDeepLinkedPrimer()
                await viewModel.observeSteps()
            }
            .onChange(of: viewModel.pendingArrival) { _, arrival in
                guard let arrival else { return }
                router.present(.pilgrimStory(routeID: arrival.routeID, waypointIDs: arrival.waypointIDs))
                viewModel.arrivalPresented()
            }
            .confirmationDialog(Text(L10n.Pilgrim.abandonTitle), isPresented: $isConfirmingAbandon, titleVisibility: .visible) {
                Button(role: .destructive) {
                    Task { await viewModel.abandon() }
                } label: {
                    Text(L10n.Pilgrim.abandon)
                }
            } message: {
                Text(L10n.Pilgrim.abandonMessage)
            }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .loaded(.picker(let picker)):
            RoutePickerList(picker: picker) { routeID in
                router.present(.pilgrimPrimer(routeID: routeID))
            }
        case .loaded(.active(let journey)):
            ActiveJourneyView(
                journey: journey,
                onOpenStory: { waypointID in
                    router.present(.pilgrimStory(routeID: journey.route.id, waypointIDs: [waypointID]))
                },
                onAbandon: { isConfirmingAbandon = true }
            )
        case .loaded(.completed(let journey)):
            JourneyCompleteView(
                journey: journey,
                onNewJourney: { Task { await viewModel.startAnotherJourney() } },
                onReadStories: {
                    router.present(.pilgrimStory(
                        routeID: journey.route.id,
                        waypointIDs: journey.reachedWaypointIDsInRouteOrder
                    ))
                }
            )
        case .loaded(.unavailable):
            ContentUnavailableView {
                Label { Text(L10n.Pilgrim.unavailableTitle) } icon: { Image(systemName: "figure.walk") }
            } description: {
                Text(L10n.Pilgrim.unavailableMessage)
            }
        case .failed(let error):
            ErrorView(title: L10n.Pilgrim.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        }
    }

    /// The journey screens draw their own header over the map; the picker keeps the large title.
    private var isOnJourney: Bool {
        switch viewModel.state {
        case .loaded(.active), .loaded(.completed): true
        default: false
        }
    }

    private var trigger: Trigger {
        Trigger(
            phase: scenePhase,
            isSheetUp: router.sheet != nil,
            deepLinkRouteID: router.pendingPilgrimRouteID,
            journeyID: viewModel.activeJourneyID
        )
    }

    private func openDeepLinkedPrimer() {
        guard let routeID = router.pendingPilgrimRouteID else { return }
        router.pendingPilgrimRouteID = nil
        if let primerRouteID = viewModel.primerRouteID(forDeepLink: routeID) {
            router.present(.pilgrimPrimer(routeID: primerRouteID))
        }
    }

    private struct Trigger: Equatable {
        let phase: ScenePhase
        let isSheetUp: Bool
        let deepLinkRouteID: PilgrimRoute.ID?
        let journeyID: JourneyRecord.ID?
    }
}

// MARK: - Previews

@MainActor
private func previewPilgrim(steps: MockStepService = MockStepService(), journeys: [JourneyRecord] = []) -> some View {
    NavigationStack {
        PilgrimView(viewModel: PilgrimViewModel(
            stepService: steps,
            journeyStore: InMemoryJourneyStore(journeys: journeys),
            contentService: MockPilgrimContentService()
        ))
    }
    .environment(AppRouter())
}

private let previewJourney = JourneyRecord(
    id: UUID(),
    routeID: "silkRoad",
    length: .standard,
    startDate: .now.addingTimeInterval(-3 * 86_400)
)

#Preview("Picker") {
    previewPilgrim()
}

#Preview("Active") {
    previewPilgrim(steps: MockStepService(total: 42_000), journeys: [previewJourney])
}

#Preview("No steps yet, dark") {
    previewPilgrim(journeys: [previewJourney])
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewPilgrim(steps: MockStepService(total: 42_000), journeys: [previewJourney])
        .dynamicTypeSize(.accessibility5)
}

#Preview("Unavailable") {
    previewPilgrim(steps: MockStepService(isAvailable: false))
}

#Preview("Complete") {
    previewPilgrim(steps: MockStepService(total: JourneyLength.standard.totalSteps), journeys: [previewJourney])
}

#Preview("Picker, dark, AX5") {
    previewPilgrim()
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}
