import Foundation
import Testing
@testable import ancientPlaces

@Suite struct MockPlaceServiceTests {
    @Test func successReturnsPlaces() async throws {
        let service = MockPlaceService(behavior: .success([HardcodedPlaceService.giza]))
        let places = try await service.fetchPlaces()
        #expect(places.map(\.id) == ["giza"])
        #expect(try await service.place(id: "giza").id == "giza")
    }

    @Test func unknownIdThrowsNotFound() async {
        let service = MockPlaceService(behavior: .success([HardcodedPlaceService.giza]))
        await #expect(throws: AppError.notFound) { try await service.place(id: "x") }
    }

    @Test func failureThrowsConfiguredError() async {
        let service = MockPlaceService(behavior: .failure(.network))
        await #expect(throws: AppError.network) { try await service.fetchPlaces() }
        await #expect(throws: AppError.network) { try await service.place(id: "giza") }
    }

    @Test func delayIsCancellable() async {
        let service = MockPlaceService(delay: .seconds(60))
        let task = Task { try await service.fetchPlaces() }
        task.cancel()
        await #expect(throws: CancellationError.self) { try await task.value }
    }

    @Test func appErrorMapping() {
        #expect(AppError(URLError(.notConnectedToInternet)) == .network)
        #expect(AppError(AppError.notFound) == .notFound)
        #expect(AppError(CancellationError()) == .generic)
    }
}
