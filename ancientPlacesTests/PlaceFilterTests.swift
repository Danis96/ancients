//
//  PlaceFilterTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct PlaceFilterTests {
    private let places = HardcodedPlaceService.places

    @Test func emptyFilterMatchesEverything() {
        let filter = PlaceFilter()

        #expect(!filter.isActive)
        #expect(filter.count == 0)
        #expect(places.allSatisfy(filter.matches))
    }

    @Test func valuesInOneSetAreOr() {
        let filter = PlaceFilter(kinds: [.tomb, .geoglyph])

        #expect(Set(places.filter(filter.matches).map(\.id)) == ["giza", "djoser", "newgrange", "nazca", "meroe", "terracotta", "daisenkofun", "pazyryk", "hypogeum"])
    }

    @Test func setsAreAnd() {
        let filter = PlaceFilter(eras: [.oldKingdom], kinds: [.tomb], regions: [.europeMiddleEast])

        #expect(filter.count == 3)
        #expect(Set(places.filter(filter.matches).map(\.id)) == ["giza", "djoser"])
    }

    @Test func toggleAddsAndRemoves() {
        var filter = PlaceFilter()

        filter.toggle(Era.inca)
        filter.toggle(PlaceKind.city)
        filter.toggle(MapRegion.americas)
        #expect(filter == PlaceFilter(eras: [.inca], kinds: [.city], regions: [.americas]))

        filter.toggle(Era.inca)
        filter.toggle(PlaceKind.city)
        filter.toggle(MapRegion.americas)
        #expect(filter == PlaceFilter())
    }

    @Test(arguments: [
        ("giza", MapRegion.europeMiddleEast),
        ("newgrange", .europeMiddleEast),
        ("ur", .europeMiddleEast),
        ("mohenjodaro", .asia),
        ("cahokia", .americas),
        ("machupicchu", .americas)
    ])
    func regionByLongitude(_ id: String, _ region: MapRegion) throws {
        let place = try #require(places.first { $0.id == id })
        #expect(place.region == region)
    }

    @Test func everySiteHasAKindAndEveryKindIsUsed() {
        #expect(Set(places.map(\.kind)) == Set(PlaceKind.allCases))
    }
}
