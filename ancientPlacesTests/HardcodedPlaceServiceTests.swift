import Testing
@testable import ancientPlaces

@Suite struct HardcodedPlaceServiceTests {
    let service = HardcodedPlaceService()

    @Test func returnsAllPlaces() async throws {
        let places = try await service.fetchPlaces()
        #expect(places.count == 90)
    }

    @Test func idsAreUnique() async throws {
        let ids = try await service.fetchPlaces().map(\.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func coordinatesAreValid() async throws {
        for place in try await service.fetchPlaces() {
            #expect((-90...90).contains(place.latitude))
            #expect((-180...180).contains(place.longitude))
            #expect(place.coordinate.latitude == place.latitude)
        }
    }

    @Test func builtYearFallsInEra() async throws {
        for place in try await service.fetchPlaces() {
            #expect(place.era.yearRange.contains(place.builtYear), "\(place.id) is outside its era")
        }
    }

    @Test func abandonedAfterBuilt() async throws {
        for place in try await service.fetchPlaces() {
            guard let abandonedYear = place.abandonedYear else { continue }
            #expect(abandonedYear > place.builtYear + DeepTimeScale.constructionWindow, "\(place.id) is abandoned before it is built")
            #expect(abandonedYear < 2_026, "\(place.id) is abandoned in the future")
        }
    }

    @Test func includesBothAmericas() async throws {
        let places = try await service.fetchPlaces()
        #expect(places.contains { $0.latitude > 0 && $0.longitude < -30 })
        #expect(places.contains { $0.latitude < 0 && $0.longitude < -30 })
    }

    @Test func includesEveryContinent() async throws {
        let places = try await service.fetchPlaces()
        // Europe, Asia east of Iran, Africa south of the Mediterranean, Oceania in the southern Pacific.
        #expect(places.contains { $0.id == "lepenskivir" && $0.latitude > 35 && (-10...40).contains($0.longitude) })
        #expect(places.filter { $0.longitude >= 60 && $0.longitude < 150 }.count >= 8)
        #expect(places.contains { $0.latitude < 20 && $0.latitude > -35 && (-20...52).contains($0.longitude) })
        #expect(places.contains { $0.latitude < -20 && $0.longitude < -100 })
    }

    @Test func newPlacesHaveLocalAssets() async throws {
        let ids = ["mycenae", "persepolis", "angkorwat", "aksum", "rapanui", "sannaimaruyama", "arkaim", "hadrianswall", "tikal"]
        for id in ids {
            let place = try await service.place(id: id)
            #expect(place.image == .asset(name: "place-\(id)"))
        }
    }

    @Test func secondBatchHasLocalAssetsAndPeoples() async throws {
        let ids = [
            "greatzimbabwe", "lalibela", "leptismagna", "palmyra", "baalbek", "troy", "akrotiri", "hypogeum",
            "bagan", "ellora", "mogao", "seokguram", "myson", "nanmadol", "budjbim",
            "montealban", "chanchan", "copan", "lanseauxmeadows", "povertypoint"
        ]
        for id in ids {
            let place = try await service.place(id: id)
            #expect(place.image == .asset(name: "place-\(id)"))
            #expect(place.facts.count >= 3, "\(id) has too few facts")
            #expect(!place.peopleIds.isEmpty, "\(id) has no peoples")
        }
    }

    @Test func secondBatchKeyDates() async throws {
        #expect(try await service.place(id: "lanseauxmeadows").builtYear == 1_021)
        #expect(try await service.place(id: "budjbim").era == .aboriginalAustralia)
        #expect(try await service.place(id: "akrotiri").abandonedYear == -1_600)
        #expect(try await service.place(id: "povertypoint").abandonedYear == -1_100)
    }

    @Test func rapaNuiShowsItsPoliticalStatus() async throws {
        let rapaNui = try await service.place(id: "rapanui")
        #expect(rapaNui.facts.contains { $0.id == "status" })
        #expect(String(localized: rapaNui.country) == "Chile")
    }

    @Test func lookupById() async throws {
        let place = try await service.place(id: "stonehenge")
        #expect(place.id == "stonehenge")
    }

    @Test func unknownIdThrowsNotFound() async {
        await #expect(throws: AppError.notFound) {
            try await service.place(id: "atlantis")
        }
    }
}

@Suite struct HardcodedPeopleTests {
    let service = HardcodedPlaceService()

    @Test func idsAreUnique() {
        let ids = HardcodedPlaceService.peoples.map(\.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func everyPlaceLinksToExistingPeople() async throws {
        for place in try await service.fetchPlaces() {
            #expect(!place.peopleIds.isEmpty)
            let resolved = try await service.people(ids: place.peopleIds)
            #expect(resolved.map(\.id) == place.peopleIds)
        }
    }

    @Test func unknownIdThrowsNotFound() async {
        await #expect(throws: AppError.notFound) {
            try await service.people(id: "atlanteans")
        }
    }
}
