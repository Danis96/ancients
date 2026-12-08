//
//  PlaceSearchView.swift
//  ancientPlaces
//

import SwiftUI

/// Search sheet: filters, Nearby, and every site matching the query. Picking a site opens its card over the map.
struct PlaceSearchView: View {
    @State private var viewModel: PlaceSearchViewModel
    @Environment(AppRouter.self) private var router

    init(viewModel: PlaceSearchViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle(Text(L10n.Search.title))
                .navigationBarTitleDisplayMode(.inline)
                .searchable(
                    text: $viewModel.query,
                    placement: .navigationBarDrawer(displayMode: .always),
                    prompt: Text(L10n.Search.prompt)
                )
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button(action: surpriseMe) {
                            Label { Text(L10n.Search.surpriseMe) } icon: { Image(systemName: "dice") }
                        }
                        .disabled(viewModel.places.isEmpty)
                        .accessibilityHint(Text(L10n.Search.surpriseMeHint))
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button { router.dismissModal() } label: { CircleIcon(systemName: "xmark") }
                            .accessibilityLabel(Text(L10n.Common.close))
                    }
                }
        }
        .task { await viewModel.load() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView { Text(L10n.Map.loading) }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .failed(let error):
            ErrorView(title: L10n.Map.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        case .loaded:
            resultsList
        }
    }

    private var resultsList: some View {
        let results = viewModel.results

        return List {
            Section {
                SearchFilterBar(viewModel: viewModel)
                    .listRowInsets(EdgeInsets(top: 0, leading: Spacing.m, bottom: 0, trailing: Spacing.m))
                    .listRowBackground(Color.clear)
            }

            if viewModel.showsNearby {
                NearbySection(
                    state: viewModel.nearby,
                    places: viewModel.nearbyPlaces,
                    onLocate: { Task { await viewModel.locateNearby() } },
                    onSelect: open
                )
            }

            if results.isEmpty {
                emptyState
                    .listRowBackground(Color.clear)
            } else {
                Section {
                    ForEach(results) { place in
                        SearchResultRow(place: place) { open(place) }
                    }
                } header: {
                    Text(L10n.Search.resultsHeader(results.count))
                }
            }
        }
        .listSectionSpacing(.compact)
        .scrollDismissesKeyboard(.immediately)
    }

    @ViewBuilder
    private var emptyState: some View {
        if viewModel.hasQuery {
            ContentUnavailableView.search(text: viewModel.query)
        } else {
            ContentUnavailableView {
                Label { Text(L10n.Search.noMatchesTitle) } icon: { Image(systemName: "line.3.horizontal.decrease.circle") }
            } description: {
                Text(L10n.Search.noMatchesMessage)
            } actions: {
                Button { viewModel.clearFilters() } label: { Text(L10n.Search.clearFilters) }
                    .buttonStyle(.bordered)
            }
        }
    }

    // MARK: Actions

    private func open(_ place: Place) {
        router.present(.placeDetail(id: place.id))
    }

    private func surpriseMe() {
        if let place = viewModel.surpriseMe() { open(place) }
    }
}

@MainActor
private func previewSearch(
    _ service: MockPlaceService = MockPlaceService(),
    location: MockLocationService = MockLocationService(),
    filter: PlaceFilter = PlaceFilter()
) -> some View {
    PlaceSearchView(viewModel: PlaceSearchViewModel(
        placeService: service,
        locationService: location,
        discovery: DiscoveryStore(filter: filter)
    ))
    .environment(AppRouter())
}

#Preview {
    previewSearch()
}

#Preview("Nearby, dark") {
    previewSearch(location: MockLocationService(isAuthorized: true))
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewSearch(location: MockLocationService(isAuthorized: true))
        .dynamicTypeSize(.accessibility3)
}

#Preview("No matches") {
    previewSearch(filter: PlaceFilter(eras: [.inca], kinds: [.tomb]))
}

#Preview("Loading") {
    previewSearch(MockPlaceService(delay: .seconds(3600)))
}

#Preview("Error") {
    previewSearch(MockPlaceService(behavior: .failure(.network)))
}
