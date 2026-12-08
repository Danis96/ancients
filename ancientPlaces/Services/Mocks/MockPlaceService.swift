//
//  MockPlaceService.swift
//  ancientPlaces
//

import Foundation

/// Configurable service for previews and tests.
struct MockPlaceService: PlaceService {
    enum Behavior: Sendable {
        case success([Place])
        case failure(AppError)
    }

    let behavior: Behavior
    /// Artificial latency before every call. Cancellable.
    let delay: Duration

    init(behavior: Behavior = .success(HardcodedPlaceService.places), delay: Duration = .zero) {
        self.behavior = behavior
        self.delay = delay
    }

    func fetchPlaces() async throws -> [Place] {
        try await wait()
        switch behavior {
        case .success(let places): return places
        case .failure(let error): throw error
        }
    }

    func place(id: Place.ID) async throws -> Place {
        try await wait()
        switch behavior {
        case .success(let places):
            guard let place = places.first(where: { $0.id == id }) else { throw AppError.notFound }
            return place
        case .failure(let error):
            throw error
        }
    }

    func people(id: People.ID) async throws -> People {
        try await wait()
        if case .failure(let error) = behavior { throw error }
        guard let people = HardcodedPlaceService.peoples.first(where: { $0.id == id }) else { throw AppError.notFound }
        return people
    }

    func religion(id: Religion.ID) async throws -> Religion {
        try await wait()
        if case .failure(let error) = behavior { throw error }
        guard let religion = HardcodedPlaceService.religions.first(where: { $0.id == id }) else { throw AppError.notFound }
        return religion
    }

    private func wait() async throws {
        if delay > .zero {
            try await Task.sleep(for: delay)
        }
    }
}
