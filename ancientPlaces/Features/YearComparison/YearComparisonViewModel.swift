//
//  YearComparisonViewModel.swift
//  ancientPlaces
//

import Foundation
import MapKit
import Observation

/// Split map: the same area at two years, divided by a draggable line.
@MainActor
@Observable
final class YearComparisonViewModel {
    enum Side: CaseIterable, Sendable {
        case left, right
    }

    private(set) var state: LoadState<[Place]> = .idle
    private(set) var routes: [HistoricRoute] = []
    private(set) var overlays: [PaleoOverlay] = []
    private(set) var moments: [TimelineMoment] = []
    /// Signed years (BCE negative). `nil` means today.
    private(set) var leftYear: Int?
    private(set) var rightYear: Int?
    /// Divider position from the leading edge, 0...1. The left year shows before it.
    private(set) var divider = 0.5
    /// Visible map width in degrees, for clustering. Updated when the camera stops.
    private(set) var longitudeSpan = MapRegion.europeMiddleEast.region.span.longitudeDelta

    let scale: DeepTimeScale
    /// Divider stays this far from either edge so both years remain visible.
    static let dividerRange = 0.1...0.9
    /// One VoiceOver adjust step for the divider.
    static let dividerStep = 0.1

    private let placeService: any PlaceService
    private let mapLayerService: any MapLayerService
    private let historyEventService: any HistoryEventService

    init(
        leftYear: Int?,
        rightYear: Int?,
        scale: DeepTimeScale,
        placeService: any PlaceService,
        mapLayerService: any MapLayerService,
        historyEventService: any HistoryEventService
    ) {
        self.leftYear = leftYear
        self.rightYear = rightYear
        self.scale = scale
        self.placeService = placeService
        self.mapLayerService = mapLayerService
        self.historyEventService = historyEventService
    }

    /// Years the screen opens with: the scrubbed year against today, or 3000 BCE against today.
    static func defaultYears(selected: Int?) -> (left: Int?, right: Int?) {
        (selected ?? -3_000, nil)
    }

    var places: [Place] {
        if case .loaded(let places) = state { places } else { [] }
    }

    func load() async {
        if case .loaded = state { return }
        state = .loading
        do {
            state = .loaded(try await placeService.fetchPlaces())
            // Optional extras: the split map works without them.
            routes = (try? await mapLayerService.fetchRoutes()) ?? []
            overlays = (try? await mapLayerService.fetchOverlays()) ?? []
            moments = (try? await historyEventService.fetchMoments()) ?? []
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(AppError(error))
        }
    }

    // MARK: Years

    func year(_ side: Side) -> Int? {
        switch side {
        case .left: leftYear
        case .right: rightYear
        }
    }

    func set(_ side: Side, to year: Int?) {
        switch side {
        case .left: leftYear = year
        case .right: rightYear = year
        }
    }

    /// One 500-year tick back (negative) or forward. Stops at 10,000 BCE and today.
    func step(_ side: Side, by ticks: Int) {
        set(side, to: scale.stepped(year(side), by: ticks))
    }

    func canStep(_ side: Side, by ticks: Int) -> Bool {
        scale.stepped(year(side), by: ticks) != year(side)
    }

    func swapYears() {
        (leftYear, rightYear) = (rightYear, leftYear)
    }

    // MARK: Divider

    /// Dragged to `fraction` of the width. Clamped to `dividerRange`.
    func moveDivider(to fraction: Double) {
        divider = min(max(fraction, Self.dividerRange.lowerBound), Self.dividerRange.upperBound)
    }

    /// VoiceOver adjustable action.
    func nudgeDivider(by steps: Int) {
        moveDivider(to: divider + Double(steps) * Self.dividerStep)
    }

    // MARK: Map content per side

    func phase(for place: Place, on side: Side) -> PinPhase {
        scale.phase(of: place, at: year(side))
    }

    func standingCount(on side: Side) -> Int {
        places.count { phase(for: $0, on: side).isStanding }
    }

    func visibleRoutes(on side: Side) -> [HistoricRoute] {
        routes.filter { $0.isVisible(at: year(side)) }
    }

    func lines(for route: HistoricRoute, on side: Side) -> [[MapPoint]] {
        route.lines(at: year(side))
    }

    func visibleOverlays(on side: Side) -> [PaleoOverlay] {
        overlays.filter { $0.isVisible(at: year(side)) }
    }

    /// Same clustering on both sides, so pins line up across the divider.
    var pins: [MapPin] {
        PinClusterer.pins(for: places, longitudeSpan: longitudeSpan, keepingApart: nil)
    }

    func isAnyStanding(in cluster: PinCluster, on side: Side) -> Bool {
        cluster.places.contains { phase(for: $0, on: side).isStanding }
    }

    func cameraChanged(longitudeSpan: Double) {
        self.longitudeSpan = longitudeSpan
    }
}
