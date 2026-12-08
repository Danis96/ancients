//
//  PlacesMapViewModel.swift
//  ancientPlaces
//

import Foundation
import MapKit
import SwiftUI // MapCameraPosition lives in SwiftUI
import Observation

@MainActor
@Observable
final class PlacesMapViewModel {
    private(set) var state: LoadState<[Place]> = .idle
    /// Replaced whenever the map should fly somewhere ("All eras", a region chip, a cluster).
    private(set) var cameraRequest = CameraRequest(id: 0, target: .region(.europeMiddleEast))
    /// The timeline is sweeping towards today. The view runs `runAutoplay()` while this is true.
    private(set) var isPlaying = false
    /// World-history moments for the "Meanwhile" line. Empty when they fail to load.
    private(set) var events: [HistoryEvent] = []
    /// Trade and migration routes. Empty when they fail to load.
    private(set) var routes: [HistoricRoute] = []
    /// Ancient coastlines and landscapes. Empty when they fail to load.
    private(set) var overlays: [PaleoOverlay] = []
    /// Famous moments for the Moments menu. Empty when they fail to load.
    private(set) var moments: [TimelineMoment] = []
    var selectedPlaceID: Place.ID?
    /// Layer switches in the map menu.
    var showsRoutes = true
    var showsCoastlines = true
    /// Visible years on the ruler. `nil` shows all of deep time; anything narrower zooms in, centered on the needle.
    private(set) var zoomSpan: Double?
    /// Width of the visible map in degrees, for clustering. Updated when the camera stops moving.
    private(set) var visibleLongitudeSpan = MapRegion.europeMiddleEast.region.span.longitudeDelta

    /// Pause between two 500-year steps while playing.
    let autoplayInterval: Duration

    private let placeService: any PlaceService
    private let historyEventService: any HistoryEventService
    private let mapLayerService: any MapLayerService
    private let timeline: TimelineStore
    /// Search filters that also thin out the pins.
    let discovery: DiscoveryStore

    init(
        placeService: any PlaceService,
        historyEventService: any HistoryEventService,
        mapLayerService: any MapLayerService,
        timeline: TimelineStore,
        discovery: DiscoveryStore = DiscoveryStore(),
        autoplayInterval: Duration = .milliseconds(1_500)
    ) {
        self.placeService = placeService
        self.historyEventService = historyEventService
        self.mapLayerService = mapLayerService
        self.timeline = timeline
        self.discovery = discovery
        self.autoplayInterval = autoplayInterval
    }

    var places: [Place] {
        if case .loaded(let places) = state { places } else { [] }
    }

    var selectedPlace: Place? {
        guard let selectedPlaceID else { return nil }
        return places.first { $0.id == selectedPlaceID }
    }

    func load() async {
        state = .loading
        do {
            state = .loaded(try await placeService.fetchPlaces())
            // Optional extra: the map works without it.
            events = (try? await historyEventService.fetchEvents()) ?? []
            routes = (try? await mapLayerService.fetchRoutes()) ?? []
            overlays = (try? await mapLayerService.fetchOverlays()) ?? []
            moments = (try? await historyEventService.fetchMoments()) ?? []
        } catch is CancellationError {
            // View disappeared; `.task` loads again when it returns.
            state = .idle
        } catch {
            state = .failed(AppError(error))
        }
    }

    // MARK: Timeline

    var scale: DeepTimeScale { timeline.scale }

    /// Signed year the ruler is at (BCE negative). `nil` means today.
    var selectedYear: Int? { timeline.selectedYear }

    var isScrubbed: Bool { selectedYear != nil }

    func phase(for place: Place) -> PinPhase {
        phase(for: place, at: selectedYear)
    }

    private func phase(for place: Place, at year: Int?) -> PinPhase {
        scale.phase(of: place, at: year)
    }

    /// Sites that start standing when the timeline moves from `old` to `new`. Used for VoiceOver announcements.
    func placesBuilt(from old: Int?, to new: Int?) -> [Place] {
        places.filter { !phase(for: $0, at: old).isStanding && phase(for: $0, at: new).isStanding }
    }

    /// Broad period under the needle. `nil` today.
    var currentPeriod: DeepTimePeriod? { DeepTimePeriod.at(selectedYear) }

    /// World-history line near the selected year. `nil` today or when nothing is close.
    /// Zoomed in, only events close to the visible window count.
    var meanwhile: HistoryEvent? {
        let reach = min(HistoryEvent.window, max(Int(window.span / 4), 10))
        return HistoryEvent.nearest(to: selectedYear, in: events, window: reach)
    }

    /// Sites standing (or being built) at the selected year.
    var standingCount: Int {
        places.count(where: { phase(for: $0).isStanding })
    }

    /// Rounded years from the oldest site to today, e.g. 11,500.
    var historySpan: Int {
        guard let oldest = places.map(\.builtYear).min() else { return 0 }
        return scale.age(builtYear: oldest)
    }

    /// Ruler touched at a position from 0 (left edge) to 1 (right edge) of the visible window.
    func scrub(toFraction fraction: Double) {
        isPlaying = false
        let year = window.year(atFraction: fraction)
        if year != timeline.selectedYear { timeline.selectedYear = year }
    }

    /// Zoomed-in ruler dragged like a tape: the year under the fixed needle, snapped to the current step.
    func pan(toRawYear raw: Double) {
        isPlaying = false
        let year = window.snapped(raw)
        if year != timeline.selectedYear { timeline.selectedYear = year }
    }

    /// VoiceOver adjustable action: one tick of the current zoom per step.
    func step(by ticks: Int) {
        isPlaying = false
        timeline.selectedYear = window.stepped(timeline.selectedYear, by: ticks)
    }

    func showAllEras() {
        isPlaying = false
        timeline.selectedYear = nil
        zoomSpan = nil
        show(.europeMiddleEast)
    }

    /// "Jump to Era" menu: first ruler tick inside the period, zoomed so the whole period fits right of the needle.
    func jump(to period: DeepTimePeriod) {
        isPlaying = false
        timeline.selectedYear = period.startTick
        zoom(toSpan: DeepTimeWindow.span(showing: period.yearRange, scale: scale))
    }

    /// Moments menu: the exact year of the moment, off the 500-year grid.
    func jump(to moment: TimelineMoment) {
        isPlaying = false
        timeline.selectedYear = moment.year
    }

    // MARK: Autoplay

    /// Play starts from 10,000 BCE when the needle is at (or one step before) today; otherwise from where it is.
    func togglePlay() {
        guard !isPlaying else {
            isPlaying = false
            return
        }
        if selectedYear == nil || selectedYear == window.lastSelectableTick {
            timeline.selectedYear = DeepTimeScale.start
        }
        isPlaying = true
    }

    func stopAutoplay() {
        isPlaying = false
    }

    /// Steps one tick per `autoplayInterval` until today, a stop, or cancellation. Driven by the view's `.task(id:)`.
    func runAutoplay() async {
        while isPlaying {
            do {
                try await Task.sleep(for: autoplayInterval)
            } catch {
                isPlaying = false
                return
            }
            guard isPlaying else { return }
            timeline.selectedYear = window.stepped(timeline.selectedYear, by: 1)
            if timeline.selectedYear == nil { isPlaying = false }
        }
    }

    // MARK: Zoom

    /// What the ruler shows: all of deep time, or a zoomed window centered on the needle.
    var window: DeepTimeWindow {
        DeepTimeWindow(scale: scale, span: zoomSpan, needle: selectedYear)
    }

    var isZoomed: Bool { window.isZoomed }

    /// Pinch: show `span` years. Clamped; the full span zooms all the way out.
    func zoom(toSpan span: Double) {
        let next = DeepTimeWindow(scale: scale, span: span, needle: selectedYear)
        zoomSpan = next.isZoomed ? next.span : nil
    }

    /// Buttons and VoiceOver: `factor` times closer (below 1 zooms out).
    func zoom(by factor: Double) {
        zoom(toSpan: window.span / factor)
    }

    func resetZoom() {
        zoomSpan = nil
    }

    /// Double tap: move to the tapped year and zoom in 4×. Fully zoomed in, it zooms all the way out instead.
    func zoomIn(atFraction fraction: Double) {
        guard !window.isAtMaxZoom else {
            resetZoom()
            return
        }
        scrub(toFraction: fraction)
        zoom(by: Self.doubleTapZoom)
    }

    /// Overview bar tapped or dragged: move the needle there and keep the zoom.
    func jump(toOverviewFraction fraction: Double) {
        isPlaying = false
        let raw = Double(DeepTimeScale.start) + min(max(fraction, 0), 1) * Double(scale.span)
        let year = window.snapped(raw)
        if year != timeline.selectedYear { timeline.selectedYear = year }
    }

    static let doubleTapZoom: Double = 4

    // MARK: Camera

    /// A fly-to for the view. `id` changes on every request, so tapping the same region twice still moves the map.
    struct CameraRequest: Equatable, Sendable {
        enum Target: Equatable, Sendable {
            case region(MapRegion)
            /// Zoom until these places fit, e.g. a tapped cluster.
            case places([Place.ID])
        }

        let id: Int
        let target: Target
    }

    /// Region chip: moves the map only, the timeline stays where it is.
    func show(_ region: MapRegion) {
        request(.region(region))
    }

    /// Cluster tapped: zoom in until its places separate.
    func zoom(to cluster: PinCluster) {
        request(.places(cluster.places.map(\.id)))
    }

    private func request(_ target: CameraRequest.Target) {
        cameraRequest = CameraRequest(id: cameraRequest.id + 1, target: target)
    }

    /// Where the view should move for `request`. `nil` when the places are no longer loaded.
    func camera(for request: CameraRequest) -> MapCameraPosition? {
        switch request.target {
        case .region(let region):
            return region.camera
        case .places(let ids):
            let members = places.filter { ids.contains($0.id) }
            return Self.region(fitting: members).map { .region($0) }
        }
    }

    /// Map finished moving.
    func cameraChanged(longitudeSpan: Double) {
        visibleLongitudeSpan = longitudeSpan
    }

    /// Starting view: Europe and the Middle East.
    static var homeRegion: MKCoordinateRegion { MapRegion.europeMiddleEast.region }

    static var homeCamera: MapCameraPosition { MapRegion.europeMiddleEast.camera }

    /// Region that fits every loaded site with some margin.
    var overviewRegion: MKCoordinateRegion? {
        Self.region(fitting: places)
    }

    /// Region that fits `places` with some margin. `nil` for none.
    static func region(fitting places: [Place]) -> MKCoordinateRegion? {
        let latitudes = places.map(\.latitude)
        let longitudes = places.map(\.longitude)
        guard let minLat = latitudes.min(), let maxLat = latitudes.max(),
              let minLon = longitudes.min(), let maxLon = longitudes.max() else { return nil }
        return MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: (minLat + maxLat) / 2, longitude: (minLon + maxLon) / 2),
            span: MKCoordinateSpan(
                latitudeDelta: max((maxLat - minLat) * 1.4, 0.05),
                longitudeDelta: max((maxLon - minLon) * 1.4, 0.05)
            )
        )
    }

    var overviewCamera: MapCameraPosition? {
        overviewRegion.map { .region($0) }
    }

    /// Close view of a site. The center sits a little south so the site stays visible above the half-height sheet.
    func cameraTarget(for place: Place) -> MapCameraPosition {
        let center = CLLocationCoordinate2D(latitude: place.latitude - 0.0025, longitude: place.longitude)
        return .camera(MapCamera(centerCoordinate: center, distance: 4_000))
    }
}
