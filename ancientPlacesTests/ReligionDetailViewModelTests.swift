//
//  ReligionDetailViewModelTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@MainActor
struct ReligionDetailViewModelTests {
    @Test func loadsReligionAndSacredPlaces() async {
        let viewModel = ReligionDetailViewModel(id: "egyptian", peopleID: "egyptians", placeID: "giza", placeService: MockPlaceService())

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.egyptianReligion))
        #expect(viewModel.sacredPlaces == [HardcodedPlaceService.giza, HardcodedPlaceService.djoser])
    }

    @Test func unknownIdFailsWithNotFound() async {
        let viewModel = ReligionDetailViewModel(id: "atlantean", peopleID: nil, placeID: nil, placeService: MockPlaceService())

        await viewModel.load()

        #expect(viewModel.state == .failed(.notFound))
        #expect(viewModel.sacredPlaces.isEmpty)
    }

    @Test func serviceFailureIsMapped() async {
        let service = MockPlaceService(behavior: .failure(.network))
        let viewModel = ReligionDetailViewModel(id: "minoan", peopleID: "minoans", placeID: "knossos", placeService: service)

        await viewModel.load()

        #expect(viewModel.state == .failed(.network))
    }

    @Test func missingSacredPlacesAreSkipped() async {
        // Only Ur is known, so Giza and Djoser can't resolve.
        let service = MockPlaceService(behavior: .success([HardcodedPlaceService.ur]))
        let viewModel = ReligionDetailViewModel(id: "egyptian", peopleID: nil, placeID: nil, placeService: service)

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.egyptianReligion))
        #expect(viewModel.sacredPlaces.isEmpty)
    }

    @Test func backReturnsToPeopleSheetWithItsPlace() {
        let viewModel = ReligionDetailViewModel(id: "sumerian", peopleID: "sumerians", placeID: "ur", placeService: MockPlaceService())

        #expect(viewModel.backDestination == .peopleDetail(id: "sumerians", placeID: "ur"))
    }

    @Test func noBackWithoutPeople() {
        let viewModel = ReligionDetailViewModel(id: "sumerian", peopleID: nil, placeID: nil, placeService: MockPlaceService())

        #expect(viewModel.backDestination == nil)
    }

    @Test func selectedImageFollowsIndexAndFallsBackToFirst() async {
        let viewModel = ReligionDetailViewModel(id: "malta", peopleID: nil, placeID: nil, placeService: MockPlaceService())
        let religion = HardcodedPlaceService.maltaReligion
        await viewModel.load()

        viewModel.selectedImageIndex = 2
        #expect(viewModel.selectedImage(of: religion)?.id == religion.gallery[2].id)

        viewModel.selectedImageIndex = 99
        #expect(viewModel.selectedImage(of: religion)?.id == religion.gallery.first?.id)
    }

    @Test func reloadResetsGalleryToFirstPhoto() async {
        let viewModel = ReligionDetailViewModel(id: "boyne", peopleID: nil, placeID: nil, placeService: MockPlaceService())
        viewModel.selectedImageIndex = 2

        await viewModel.load()

        #expect(viewModel.selectedImageIndex == 0)
    }
}

@MainActor
struct ReligionSheetRoutingTests {
    @Test func presentsReligionSheetAndReturnsToPeople() {
        let router = AppRouter()

        router.present(.religionDetail(id: "egyptian", peopleID: "egyptians", placeID: "giza"))
        #expect(router.sheet == .religionDetail(id: "egyptian", peopleID: "egyptians", placeID: "giza"))

        router.present(.peopleDetail(id: "egyptians", placeID: "giza"))
        #expect(router.sheet == .peopleDetail(id: "egyptians", placeID: "giza"))
    }
}
