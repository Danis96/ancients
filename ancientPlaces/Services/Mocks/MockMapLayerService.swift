//
//  MockMapLayerService.swift
//  ancientPlaces
//

import Foundation

/// Configurable map layers for previews and tests.
struct MockMapLayerService: MapLayerService {
    enum Behavior: Sendable {
        case success(routes: [HistoricRoute], overlays: [PaleoOverlay])
        case failure(AppError)
    }

    let behavior: Behavior

    init(behavior: Behavior = .success(
        routes: HardcodedMapLayerService.routes,
        overlays: HardcodedMapLayerService.overlays
    )) {
        self.behavior = behavior
    }

    func fetchRoutes() async throws -> [HistoricRoute] {
        switch behavior {
        case .success(let routes, _): return routes
        case .failure(let error): throw error
        }
    }

    func fetchOverlays() async throws -> [PaleoOverlay] {
        switch behavior {
        case .success(_, let overlays): return overlays
        case .failure(let error): throw error
        }
    }
}
