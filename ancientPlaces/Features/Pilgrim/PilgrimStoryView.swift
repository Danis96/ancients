//
//  PilgrimStoryView.swift
//  ancientPlaces
//

import SwiftUI

/// Stories of reached waypoints. Several arrivals are pages; "Continue to …" moves to the next one.
struct PilgrimStoryView: View {
    @State private var viewModel: PilgrimStoryViewModel
    @State private var page = 0
    @Environment(AppRouter.self) private var router
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(viewModel: PilgrimStoryViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .task { await viewModel.load() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .loaded(let waypoints):
            TabView(selection: $page) {
                ForEach(waypoints.indices, id: \.self) { index in
                    WaypointStoryPage(waypoint: waypoints[index], overline: overline(for: waypoints[index]))
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: waypoints.count > 1 ? .always : .never))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .task(id: page) {
                if waypoints.indices.contains(page) {
                    viewModel.markRead(waypoints[page].id)
                }
            }
            .overlay(alignment: .topTrailing) {
                Button { router.dismissModal() } label: { CircleIcon(systemName: "xmark") }
                    .accessibilityLabel(Text(L10n.Common.close))
                    .padding(Spacing.s)
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                StoryActions(
                    next: waypoints.indices.contains(page + 1) ? waypoints[page + 1] : nil,
                    placeID: waypoints.indices.contains(page) ? waypoints[page].placeID : nil,
                    onContinue: {
                        withAnimation(reduceMotion ? nil : .default) { page += 1 }
                    },
                    onDone: { router.dismissModal() },
                    onShowOnMap: { placeID in
                        router.select(.explore)
                        router.present(.placeDetail(id: placeID))
                    }
                )
            }
        case .failed(let error):
            ErrorView(title: L10n.Pilgrim.Story.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        }
    }

    private func overline(for waypoint: PilgrimWaypoint) -> LocalizedStringResource {
        let number = viewModel.stopNumbers[waypoint.id] ?? 0
        guard let date = viewModel.reachedDates[waypoint.id] else {
            return L10n.Pilgrim.Story.stop(number, viewModel.stopCount)
        }
        return L10n.Pilgrim.Story.stopReached(number, viewModel.stopCount, date.formatted(.dateTime.month(.abbreviated).day()))
    }
}

/// "Continue to Kashgar" (or "Done" on the last page) and "Show on Map" when the stop is a known site.
private struct StoryActions: View {
    let next: PilgrimWaypoint?
    let placeID: Place.ID?
    let onContinue: () -> Void
    let onDone: () -> Void
    let onShowOnMap: (Place.ID) -> Void

    var body: some View {
        VStack(spacing: 4) {
            Button(action: next == nil ? onDone : onContinue) {
                Group {
                    if let next {
                        Text(L10n.Pilgrim.Story.continueTo(String(localized: next.name)))
                    } else {
                        Text(L10n.Pilgrim.Story.done)
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            if let placeID {
                Button { onShowOnMap(placeID) } label: {
                    Text(L10n.Pilgrim.Story.showOnMap)
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.vertical, Spacing.s)
        .background(.bar)
    }
}

@MainActor
private func previewStory(_ waypointIDs: [PilgrimWaypoint.ID]) -> some View {
    let store = InMemoryJourneyStore()
    _ = try? store.start(routeID: "silkRoad", length: .standard, startDate: .now)
    try? store.markReached(waypointIDs: waypointIDs, at: .now)
    return Color.clear.sheet(isPresented: .constant(true)) {
        PilgrimStoryView(viewModel: PilgrimStoryViewModel(
            routeID: "silkRoad",
            waypointIDs: waypointIDs,
            contentService: MockPilgrimContentService(),
            journeyStore: store
        ))
        .presentationDetents([.large])
    }
    .environment(AppRouter())
}

#Preview("Three arrivals") {
    previewStory(["silkRoad.lanzhou", "silkRoad.dunhuang", "silkRoad.kashgar"])
}

#Preview("Dark, AX5") {
    previewStory(["silkRoad.dunhuang"])
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}

#Preview("Error") {
    previewStory(["silkRoad.nowhere"])
}
