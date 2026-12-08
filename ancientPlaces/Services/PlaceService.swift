//
//  PlaceService.swift
//  ancientPlaces
//

protocol PlaceService: Sendable {
    func fetchPlaces() async throws -> [Place]
    /// Throws `AppError.notFound` for an unknown id.
    func place(id: Place.ID) async throws -> Place
    /// Throws `AppError.notFound` for an unknown id.
    func people(id: People.ID) async throws -> People
    /// Throws `AppError.notFound` for an unknown id.
    func religion(id: Religion.ID) async throws -> Religion
}

extension PlaceService {
    /// Keeps the order of `ids`. Throws `AppError.notFound` if any id is unknown.
    func people(ids: [People.ID]) async throws -> [People] {
        var result: [People] = []
        for id in ids {
            result.append(try await people(id: id))
        }
        return result
    }
}
