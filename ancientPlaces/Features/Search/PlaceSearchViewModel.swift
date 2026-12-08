//
//  PlaceSearchViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

@MainActor
@Observable
final class PlaceSearchViewModel {
    /// Where the Nearby section is.
    enum NearbyState: Equatable, Sendable {
        /// Not asked yet: shows the "Show Sites Near Me" button.
        case idle
        case locating
        case located(MapPoint)
        case denied
        case unavailable
    }

    /// One Nearby row.
    struct NearbyPlace: Identifiable, Equatable, Sendable {
        let place: Place
        /// Meters from the user.
        let distance: Double

        var id: Place.ID { place.id }
    }

    private(set) var state: LoadState<[Place]> = .idle
    private(set) var nearby: NearbyState = .idle
    var query = ""

    /// How many Nearby rows to show.
    let nearbyLimit = 3

    private let placeService: any PlaceService
    private let locationService: any LocationService
    private let discovery: DiscoveryStore
    /// Returns an index in `0..<count`. Injected so tests are deterministic.
    private let randomIndex: (Int) -> Int
    /// Lowercased, accent-free text per place: name, subtitle, country, era, kind and peoples.
    private var searchText: [Place.ID: String] = [:]

    init(
        placeService: any PlaceService,
        locationService: any LocationService,
        discovery: DiscoveryStore,
        randomIndex: @escaping (Int) -> Int = { Int.random(in: 0..<$0) }
    ) {
        self.placeService = placeService
        self.locationService = locationService
        self.discovery = discovery
        self.randomIndex = randomIndex
    }

    var places: [Place] {
        if case .loaded(let places) = state { places } else { [] }
    }

    /// Loads the sites, then finds nearby ones straight away if location is already allowed.
    func load() async {
        if case .loaded = state { return }
        state = .loading
        do {
            let places = try await placeService.fetchPlaces()
            searchText = await Self.searchText(for: places, peopleFrom: placeService)
            state = .loaded(places)
        } catch is CancellationError {
            state = .idle
            return
        } catch {
            state = .failed(AppError(error))
            return
        }
        if locationService.isAuthorized, nearby == .idle {
            await locateNearby()
        }
    }

    // MARK: Results

    var hasQuery: Bool { !Self.tokens(in: query).isEmpty }

    /// Sites matching the filters and every word of the query.
    /// Sites with a name word starting with the first query word come first ("ur" → Ziggurat of Ur), then A–Z.
    var results: [Place] {
        let tokens = Self.tokens(in: query)
        let matching = places.filter { place in
            self.filter.matches(place) && tokens.allSatisfy { searchText[place.id, default: ""].contains($0) }
        }
        guard let first = tokens.first else { return matching.sorted(by: Self.byName) }
        let (byName, other) = matching.partitioned { Self.nameHasWord(startingWith: first, $0) }
        return byName.sorted(by: Self.byName) + other.sorted(by: Self.byName)
    }

    /// Closest sites that pass the filters, nearest first. Empty until located.
    var nearbyPlaces: [NearbyPlace] {
        guard case .located(let user) = nearby else { return [] }
        return places
            .filter(self.filter.matches)
            .map { NearbyPlace(place: $0, distance: user.distance(to: MapPoint($0.latitude, $0.longitude))) }
            .sorted { $0.distance < $1.distance }
            .prefix(nearbyLimit)
            .map(\.self)
    }

    /// Nearby section shows only while browsing, not while typing.
    var showsNearby: Bool { !hasQuery }

    // MARK: Filters

    var filter: PlaceFilter {
        get { discovery.filter }
        set { discovery.filter = newValue }
    }

    /// Eras that have at least one site, oldest first.
    var availableEras: [Era] {
        let present = Set(places.map(\.era))
        return Era.allCases
            .filter(present.contains)
            .sorted { $0.yearRange.lowerBound < $1.yearRange.lowerBound }
    }

    /// Kinds that have at least one site, in declaration order.
    var availableKinds: [PlaceKind] {
        let present = Set(places.map(\.kind))
        return PlaceKind.allCases.filter(present.contains)
    }

    var availableRegions: [MapRegion] { MapRegion.allCases }

    func toggle(_ era: Era) { filter.toggle(era) }
    func toggle(_ kind: PlaceKind) { filter.toggle(kind) }
    func toggle(_ region: MapRegion) { filter.toggle(region) }
    func clearFilters() { filter = PlaceFilter() }

    // MARK: Nearby

    func locateNearby() async {
        guard nearby != .locating else { return }
        nearby = .locating
        let result = await locationService.currentLocation()
        // Sheet closed while waiting: leave the button so the next visit can ask again.
        guard !Task.isCancelled else {
            nearby = .idle
            return
        }
        switch result {
        case .located(let point): nearby = .located(point)
        case .denied: nearby = .denied
        case .unavailable: nearby = .unavailable
        }
    }

    // MARK: Surprise Me

    /// A random site that passes the filters, never the previous pick (when there is a choice). `nil` when none match.
    func surpriseMe() -> Place? {
        var candidates = places.filter(self.filter.matches)
        if candidates.count > 1, let last = discovery.lastRandomPlaceID {
            candidates.removeAll { $0.id == last }
        }
        guard !candidates.isEmpty else { return nil }
        let index = min(max(randomIndex(candidates.count), 0), candidates.count - 1)
        let pick = candidates[index]
        discovery.lastRandomPlaceID = pick.id
        return pick
    }

    // MARK: Matching

    static func normalized(_ text: String) -> String {
        text.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: .current)
    }

    static func tokens(in query: String) -> [String] {
        normalized(query).split(whereSeparator: \.isWhitespace).map(String.init)
    }

    /// A word of the name (split at spaces and hyphens) starts with `prefix`, which is already normalized.
    static func nameHasWord(startingWith prefix: String, _ place: Place) -> Bool {
        normalized(String(localized: place.name))
            .split { $0.isWhitespace || $0 == "-" }
            .contains { $0.hasPrefix(prefix) }
    }

    private static func byName(_ lhs: Place, _ rhs: Place) -> Bool {
        String(localized: lhs.name).localizedStandardCompare(String(localized: rhs.name)) == .orderedAscending
    }

    /// Text each place can be found by. Peoples that fail to load are skipped.
    private static func searchText(for places: [Place], peopleFrom service: any PlaceService) async -> [Place.ID: String] {
        var result: [Place.ID: String] = [:]
        for place in places {
            let peoples = (try? await service.people(ids: place.peopleIds)) ?? []
            let parts = [place.name, place.subtitle, place.country, place.era.title, place.kind.title]
                + peoples.map(\.name)
            result[place.id] = normalized(parts.map { String(localized: $0) }.joined(separator: " "))
        }
        return result
    }
}

private extension Array {
    /// Elements passing `belongsInFirst`, then the rest, each in original order.
    func partitioned(by belongsInFirst: (Element) -> Bool) -> ([Element], [Element]) {
        var first: [Element] = []
        var second: [Element] = []
        for element in self {
            if belongsInFirst(element) { first.append(element) } else { second.append(element) }
        }
        return (first, second)
    }
}
