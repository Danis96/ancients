//
//  HardcodedReligionTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@Suite struct HardcodedReligionTests {
    let service = HardcodedPlaceService()

    @Test func idsAreUnique() {
        let ids = HardcodedPlaceService.religions.map(\.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func everyPeopleLinksToExistingReligion() async throws {
        for people in HardcodedPlaceService.peoples {
            let religion = try await service.religion(id: people.religionID)
            #expect(religion.id == people.religionID)
        }
    }

    @Test func everyReligionIsUsedByAPeople() {
        let used = Set(HardcodedPlaceService.peoples.map(\.religionID))
        for religion in HardcodedPlaceService.religions {
            #expect(used.contains(religion.id), "\(religion.id) is not linked from any people")
        }
    }

    @Test func sacredPlacesExist() async throws {
        let placeIds = Set(try await service.fetchPlaces().map(\.id))
        for religion in HardcodedPlaceService.religions {
            #expect(!religion.sacredPlaceIds.isEmpty)
            #expect(Set(religion.sacredPlaceIds).isSubset(of: placeIds), "\(religion.id) links to an unknown place")
        }
    }

    @Test func everyReligionHasContent() {
        for religion in HardcodedPlaceService.religions {
            #expect(!religion.gallery.isEmpty, "\(religion.id) has no photos")
            #expect(!religion.figures.isEmpty, "\(religion.id) has no figures")
            #expect(!religion.practices.isEmpty, "\(religion.id) has no practices")
            #expect(!religion.established.isEmpty && !religion.debated.isEmpty, "\(religion.id) misses facts")
            #expect(Set(religion.gallery.map(\.id)).count == religion.gallery.count)
            #expect(Set(religion.figures.map(\.id)).count == religion.figures.count)
            #expect(Set(religion.practices.map(\.id)).count == religion.practices.count)
        }
    }

    @Test func unknownIdThrowsNotFound() async {
        await #expect(throws: AppError.notFound) {
            try await service.religion(id: "atlantean")
        }
    }
}
