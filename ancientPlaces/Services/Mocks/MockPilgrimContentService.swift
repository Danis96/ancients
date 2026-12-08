//
//  MockPilgrimContentService.swift
//  ancientPlaces
//

import Foundation

/// Configurable pilgrim routes for previews and tests.
struct MockPilgrimContentService: PilgrimContentService {
    enum Behavior: Sendable {
        case success([PilgrimRoute])
        case failure(AppError)
    }

    let behavior: Behavior

    init(behavior: Behavior = .success(HardcodedPilgrimContentService.routes)) {
        self.behavior = behavior
    }

    func fetchRoutes() async throws -> [PilgrimRoute] {
        switch behavior {
        case .success(let routes): return routes
        case .failure(let error): throw error
        }
    }

    func route(id: PilgrimRoute.ID) async throws -> PilgrimRoute {
        let routes = try await fetchRoutes()
        guard let route = routes.first(where: { $0.id == id }) else {
            throw AppError.notFound
        }
        return route
    }
}
