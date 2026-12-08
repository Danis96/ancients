//
//  AppRouter.swift
//  ancientPlaces
//

import Foundation
import Observation

@MainActor
@Observable
final class AppRouter {
    var selectedTab: AppTab = .explore
    var sheet: SheetDestination?
    /// Route from `ancientplaces://pilgrim/<routeID>`. The Pilgrim tab clears it and opens the primer
    /// only if no journey is active, which the router can't know.
    var pendingPilgrimRouteID: PilgrimRoute.ID?

    @ObservationIgnored
    private let stacks: [AppTab: NavigationState]

    init() {
        var stacks: [AppTab: NavigationState] = [:]
        for tab in AppTab.allCases { stacks[tab] = NavigationState() }
        self.stacks = stacks
    }

    func stack(for tab: AppTab) -> NavigationState {
        guard let stack = stacks[tab] else { preconditionFailure("No stack for \(tab)") }
        return stack
    }

    private var current: NavigationState { stack(for: selectedTab) }

    // MARK: Stack
    func push(_ route: Route) { current.path.append(route) }
    func pop() { _ = current.path.popLast() }
    func popToRoot() { current.path.removeAll() }

    // MARK: Tabs
    func select(_ tab: AppTab) {
        if tab == selectedTab {
            popToRoot()
        } else {
            selectedTab = tab
        }
    }

    // MARK: Modals
    func present(_ sheet: SheetDestination) { self.sheet = sheet }
    func dismissModal() { sheet = nil }

    // MARK: Deep links
    func handle(_ url: URL) {
        guard let link = DeepLink(url: url) else { return }
        selectedTab = link.tab
        stack(for: link.tab).path = link.routes
        sheet = link.sheet
        pendingPilgrimRouteID = link.pilgrimRouteID
    }
}
