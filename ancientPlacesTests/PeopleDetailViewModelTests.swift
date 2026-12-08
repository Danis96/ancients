//
//  PeopleDetailViewModelTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@MainActor
struct PeopleDetailViewModelTests {
    @Test func loadsPeopleById() async {
        let viewModel = PeopleDetailViewModel(id: "sumerians", placeID: "ur", placeService: MockPlaceService())

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.sumerians))
    }

    @Test func unknownIdFailsWithNotFound() async {
        let viewModel = PeopleDetailViewModel(id: "atlanteans", placeID: nil, placeService: MockPlaceService())

        await viewModel.load()

        #expect(viewModel.state == .failed(.notFound))
    }

    @Test func serviceFailureIsMapped() async {
        let service = MockPlaceService(behavior: .failure(.network))
        let viewModel = PeopleDetailViewModel(id: "minoans", placeID: "knossos", placeService: service)

        await viewModel.load()

        #expect(viewModel.state == .failed(.network))
    }

    @Test func placeDetailLoadsItsPeople() async {
        let viewModel = PlaceDetailViewModel(
            id: "giza",
            placeService: MockPlaceService(),
            lookAroundService: MockLookAroundService(),
            mapSnapshotService: MockMapSnapshotService(),
            timeline: TimelineStore(scale: DeepTimeScale(currentYear: 2026))
        )

        await viewModel.load()

        #expect(viewModel.people == [HardcodedPlaceService.egyptians])
    }
}
