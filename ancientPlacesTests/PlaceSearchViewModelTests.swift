//
//  PlaceSearchViewModelTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

@MainActor
struct PlaceSearchViewModelTests {
    private let discovery = DiscoveryStore()

    private func makeViewModel(
        _ service: MockPlaceService = MockPlaceService(),
        location: MockLocationService = MockLocationService(),
        randomIndex: @escaping (Int) -> Int = { _ in 0 }
    ) -> PlaceSearchViewModel {
        PlaceSearchViewModel(placeService: service, locationService: location, discovery: discovery, randomIndex: randomIndex)
    }

    private func loaded(location: MockLocationService = MockLocationService()) async -> PlaceSearchViewModel {
        let viewModel = makeViewModel(location: location)
        await viewModel.load()
        return viewModel
    }

    // MARK: Loading

    @Test func loadSuccess() async {
        let viewModel = await loaded()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.places))
        #expect(viewModel.results.count == HardcodedPlaceService.places.count)
    }

    @Test func loadFailure() async {
        let viewModel = makeViewModel(MockPlaceService(behavior: .failure(.network)))

        await viewModel.load()

        #expect(viewModel.state == .failed(.network))
        #expect(viewModel.results.isEmpty)
    }

    // MARK: Query

    @Test func emptyQuerySortsByName() async {
        let viewModel = await loaded()
        let names = viewModel.results.map { String(localized: $0.name) }

        #expect(names == names.sorted { $0.localizedStandardCompare($1) == .orderedAscending })
    }

    @Test func whitespaceQueryIsNoQuery() async {
        let viewModel = await loaded()
        viewModel.query = "   "

        #expect(!viewModel.hasQuery)
        #expect(viewModel.showsNearby)
    }

    @Test func matchesNameIgnoringCaseAndAccents() async {
        let viewModel = await loaded()
        viewModel.query = "GOBEKLI"

        #expect(viewModel.results.map(\.id) == ["goboklitepe"])
        #expect(!viewModel.showsNearby)
    }

    @Test func matchesPeopleName() async {
        let viewModel = await loaded()
        viewModel.query = "olmec"

        #expect(viewModel.results.map(\.id).contains("laventa"))
    }

    @Test func matchesCountry() async {
        let viewModel = await loaded()
        viewModel.query = "peru"

        let expected = Set(HardcodedPlaceService.places.filter { String(localized: $0.country) == "Peru" }.map(\.id))
        #expect(!expected.isEmpty)
        #expect(Set(viewModel.results.map(\.id)) == expected)
    }

    @Test func everyWordMustMatch() async {
        let viewModel = await loaded()
        viewModel.query = "tomb egypt"

        #expect(Set(viewModel.results.map(\.id)) == ["giza", "djoser"])
    }

    @Test func nameWordMatchesComeFirst() async {
        let viewModel = await loaded()
        viewModel.query = "ur"

        #expect(viewModel.results.first?.id == "ur") // "Ziggurat of Ur"
    }

    @Test(arguments: ["a", "c", "te", "pyr"])
    func nameWordMatchesPrecedeOthers(_ query: String) async {
        let viewModel = await loaded()
        viewModel.query = query

        let flags = viewModel.results.map { PlaceSearchViewModel.nameHasWord(startingWith: query, $0) }
        // All `true`s, then all `false`s.
        #expect(flags == flags.sorted { $0 && !$1 })
    }

    @Test func noMatchesIsEmpty() async {
        let viewModel = await loaded()
        viewModel.query = "atlantis"

        #expect(viewModel.results.isEmpty)
    }

    // MARK: Filters

    @Test func filtersNarrowResultsAndAreShared() async {
        let viewModel = await loaded()

        viewModel.toggle(PlaceKind.tomb)

        #expect(Set(viewModel.results.map(\.id)) == ["giza", "djoser", "newgrange", "meroe", "terracotta", "daisenkofun", "pazyryk", "hypogeum"])
        #expect(discovery.filter.kinds == [.tomb])

        viewModel.toggle(MapRegion.americas)
        #expect(viewModel.results.isEmpty)

        viewModel.clearFilters()
        #expect(!discovery.filter.isActive)
        #expect(viewModel.results.count == HardcodedPlaceService.places.count)
    }

    @Test func availableErasAreOldestFirstAndPresent() async {
        let viewModel = await loaded()
        let eras = viewModel.availableEras

        #expect(eras.first == .prePotteryNeolithic)
        #expect(Set(eras) == Set(HardcodedPlaceService.places.map(\.era)))
        #expect(eras.map(\.yearRange.lowerBound) == eras.map(\.yearRange.lowerBound).sorted())
    }

    // MARK: Nearby

    @Test func notAuthorizedWaitsForButton() async {
        let viewModel = await loaded(location: MockLocationService(isAuthorized: false))

        #expect(viewModel.nearby == .idle)
        #expect(viewModel.nearbyPlaces.isEmpty)
    }

    @Test func authorizedLocatesOnLoadNearestFirst() async {
        let viewModel = await loaded(location: MockLocationService(isAuthorized: true))

        #expect(viewModel.nearby == .located(MapPoint(51.5072, -0.1276)))
        let nearby = viewModel.nearbyPlaces
        #expect(nearby.count == viewModel.nearbyLimit)
        #expect(nearby.map(\.place.id).prefix(2) == ["avebury", "stonehenge"])
        #expect(nearby.map(\.distance) == nearby.map(\.distance).sorted())
        // London to Avebury is roughly 120 km.
        #expect((100_000...160_000).contains(nearby[0].distance))
    }

    @Test func nearbyRespectsFilters() async {
        let viewModel = await loaded(location: MockLocationService(isAuthorized: true))

        viewModel.toggle(PlaceKind.tomb)

        let ids = viewModel.nearbyPlaces.map(\.place.id)
        #expect(ids.first == "newgrange")
        #expect(Set(ids) == ["newgrange", "giza", "djoser"])
    }

    @Test(arguments: [LocationResult.denied, .unavailable])
    func locateFailure(_ result: LocationResult) async {
        let viewModel = await loaded(location: MockLocationService(result: result))

        await viewModel.locateNearby()

        #expect(viewModel.nearby == (result == .denied ? .denied : .unavailable))
        #expect(viewModel.nearbyPlaces.isEmpty)
    }

    @Test func cancelledLocateReturnsToIdle() async {
        let viewModel = await loaded(location: MockLocationService(delay: .seconds(3600)))

        let task = Task { await viewModel.locateNearby() }
        await Task.yield()
        #expect(viewModel.nearby == .locating)
        task.cancel()
        await task.value

        #expect(viewModel.nearby == .idle)
    }

    // MARK: Surprise Me

    @Test func surpriseMeNeverRepeatsLastPick() async {
        let viewModel = await loaded()

        let first = viewModel.surpriseMe()
        let second = viewModel.surpriseMe()

        #expect(first != nil)
        #expect(second != nil)
        #expect(first != second)
        #expect(discovery.lastRandomPlaceID == second?.id)
    }

    @Test func surpriseMeRespectsFilters() async {
        let viewModel = await loaded()
        viewModel.toggle(PlaceKind.geoglyph)

        // Only one geoglyph: repeating it is fine when there is no other choice.
        #expect(viewModel.surpriseMe()?.id == "nazca")
        #expect(viewModel.surpriseMe()?.id == "nazca")
    }

    @Test func surpriseMeWithNoMatchesIsNil() async {
        let viewModel = await loaded()
        viewModel.toggle(PlaceKind.geoglyph)
        viewModel.toggle(MapRegion.asia)

        #expect(viewModel.surpriseMe() == nil)
    }

    @Test func surpriseMeClampsBadIndex() async {
        let viewModel = makeViewModel(randomIndex: { $0 + 5 })
        await viewModel.load()

        #expect(viewModel.surpriseMe() != nil)
    }
}
