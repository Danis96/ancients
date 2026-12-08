//
//  PlaceDetailViewModel.swift
//  ancientPlaces
//

import Foundation
import MapKit
import Observation
import UIKit

@MainActor
@Observable
final class PlaceDetailViewModel {
    private(set) var state: LoadState<Place> = .idle
    /// Every site, for the ruler and the comparison rows. Empty if they could not be loaded.
    private(set) var allPlaces: [Place] = []
    /// Peoples who lived here. Empty if they could not be loaded.
    private(set) var people: [People] = []
    /// Street-level imagery. `nil` without coverage, on error, or before it loads.
    private(set) var lookAroundScene: MKLookAroundScene?
    /// The other sites, oldest first. Worked out once on load, not on every render.
    private(set) var comparisons: [PlaceComparison] = []
    /// Static picture of the location map. `nil` until it is drawn, or on error.
    private(set) var mapSnapshot: UIImage?

    let id: Place.ID
    private let placeService: any PlaceService
    private let lookAroundService: any LookAroundService
    private let mapSnapshotService: any MapSnapshotService
    private let timeline: TimelineStore

    init(
        id: Place.ID,
        placeService: any PlaceService,
        lookAroundService: any LookAroundService,
        mapSnapshotService: any MapSnapshotService,
        timeline: TimelineStore
    ) {
        self.id = id
        self.placeService = placeService
        self.lookAroundService = lookAroundService
        self.mapSnapshotService = mapSnapshotService
        self.timeline = timeline
    }

    var scale: DeepTimeScale { timeline.scale }

    func load() async {
        state = .loading
        do {
            let place = try await placeService.place(id: id)
            // The comparisons are secondary: the card still shows without them.
            allPlaces = (try? await placeService.fetchPlaces()) ?? [place]
            people = (try? await placeService.people(ids: place.peopleIds)) ?? []
            comparisons = Self.comparisons(for: place, among: allPlaces)
            state = .loaded(place)
        } catch is CancellationError {
            state = .idle
            return
        } catch {
            state = .failed(AppError(error))
            return
        }
        await loadLookAround()
    }

    /// Optional extra after the card shows: no coverage, an error or cancellation just hides the Look Around card.
    private func loadLookAround() async {
        guard case .loaded(let place) = state else { return }
        lookAroundScene = try? await lookAroundService.scene(at: place.coordinate)
    }

    /// Draws the location map for the size it is shown at. Called again when the size or appearance changes.
    /// An error or cancellation keeps the previous picture (or the placeholder).
    func loadMapSnapshot(size: MapSnapshotSize) async {
        guard case .loaded(let place) = state else { return }
        let region = MKCoordinateRegion(
            center: place.coordinate,
            span: MKCoordinateSpan(latitudeDelta: Self.mapSpan, longitudeDelta: Self.mapSpan)
        )
        guard let image = try? await mapSnapshotService.snapshot(of: region, size: size), !Task.isCancelled else { return }
        mapSnapshot = image
    }

    /// Degrees of latitude and longitude the location map shows.
    static let mapSpan = 0.5

    // MARK: Derived

    /// Rounded age today, e.g. 5,000 for Stonehenge.
    func age(of place: Place) -> Int {
        scale.age(builtYear: place.builtYear)
    }

    /// The other sites, oldest first, with how much earlier or later they were built.
    private static func comparisons(for place: Place, among allPlaces: [Place]) -> [PlaceComparison] {
        allPlaces
            .filter { $0.id != place.id }
            .sorted { $0.builtYear < $1.builtYear }
            .map { other in
                let years = DeepTimeScale.yearsBetween(place.builtYear, other.builtYear)
                return PlaceComparison(place: other, years: DeepTimeScale.rounded(abs(years)), isLater: years > 0)
            }
    }

    /// Apple Maps link for "Open in Maps" and sharing.
    func mapsURL(for place: Place) -> URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "maps.apple.com"
        components.path = "/"
        components.queryItems = [
            URLQueryItem(name: "ll", value: "\(place.latitude),\(place.longitude)"),
            URLQueryItem(name: "q", value: String(localized: place.name))
        ]
        return components.url
    }

    // MARK: Actions

    /// Moves the map's timeline needle to the year the site was built.
    func showInTime() {
        guard case .loaded(let place) = state else { return }
        timeline.selectedYear = place.builtYear
    }
}
