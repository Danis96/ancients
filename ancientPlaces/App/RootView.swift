//
//  RootView.swift
//  ancientPlaces
//

import SwiftUI

struct RootView: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        @Bindable var router = router

        TabView(selection: $router.selectedTab) {
            ForEach(AppTab.allCases) { tab in
                Tab(value: tab) {
                    TabStack(tab: tab)
                } label: {
                    Label { Text(tab.title) } icon: { Image(systemName: tab.icon) }
                }
            }
        }
        .sheet(item: $router.sheet) { SheetView(destination: $0) }
        .onOpenURL { router.handle($0) }
    }
}

struct TabStack: View {
    let tab: AppTab
    @Environment(AppRouter.self) private var router

    var body: some View {
        @Bindable var stack = router.stack(for: tab)

        NavigationStack(path: $stack.path) {
            TabRootView(tab: tab)
                .navigationDestination(for: Route.self) { RouteView(route: $0) }
        }
    }
}

struct TabRootView: View {
    let tab: AppTab
    @Environment(\.dependencies) private var dependencies
    @Environment(TimelineStore.self) private var timeline
    @Environment(DiscoveryStore.self) private var discovery

    var body: some View {
        switch tab {
        case .explore:
            PlacesMapView(viewModel: PlacesMapViewModel(
                placeService: dependencies.placeService,
                historyEventService: dependencies.historyEventService,
                mapLayerService: dependencies.mapLayerService,
                timeline: timeline,
                discovery: discovery
            ))
        case .pilgrim:
            PilgrimView(viewModel: PilgrimViewModel(
                stepService: dependencies.stepService,
                journeyStore: dependencies.journeyStore,
                contentService: dependencies.pilgrimContentService
            ))
        }
    }
}

#Preview {
    RootView()
        .environment(AppRouter())
        .environment(TimelineStore())
        .environment(DiscoveryStore())
        .environment(\.dependencies, .mock)
}

#Preview("Dark") {
    RootView()
        .environment(AppRouter())
        .environment(TimelineStore())
        .environment(DiscoveryStore())
        .environment(\.dependencies, .mock)
        .preferredColorScheme(.dark)
}
