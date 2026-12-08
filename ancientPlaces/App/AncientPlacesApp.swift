//
//  AncientPlacesApp.swift
//  ancientPlaces
//

import OSLog
import SwiftUI

@main
struct AncientPlacesApp: App {
    @State private var router = AppRouter()
    @State private var timeline = TimelineStore()
    @State private var discovery = DiscoveryStore()
    @State private var showsSplash = true
    private let dependencies: AppDependencies

    init() {
        dependencies = .live(journeyStore: Self.makeJourneyStore())
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .overlay {
                    if showsSplash {
                        SplashView(viewModel: SplashViewModel()) { showsSplash = false }
                    }
                }
                .environment(router)
                .environment(timeline)
                .environment(discovery)
                .environment(\.dependencies, dependencies)
        }
    }

    /// Opens the on-device journey store once. If it cannot be opened, Pilgrim still works
    /// for this launch with an in-memory store instead of crashing the whole app.
    private static func makeJourneyStore() -> any JourneyStore {
        do {
            return SwiftDataJourneyStore(container: try PilgrimModelContainer.make())
        } catch {
            Logger(subsystem: "com.danis.ancient.ancientPlaces", category: "Persistence")
                .error("Journey store unavailable, using memory: \(error.localizedDescription, privacy: .public)")
            return InMemoryJourneyStore()
        }
    }
}
