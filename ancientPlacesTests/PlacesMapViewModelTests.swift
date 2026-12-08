//
//  PlacesMapViewModelTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@MainActor
struct PlacesMapViewModelTests {
    private let timeline = TimelineStore(scale: DeepTimeScale(currentYear: 2026))

    private func makeViewModel(
        _ service: MockPlaceService = MockPlaceService(),
        events: MockHistoryEventService = MockHistoryEventService(),
        layers: MockMapLayerService = MockMapLayerService(),
        interval: Duration = .zero
    ) -> PlacesMapViewModel {
        PlacesMapViewModel(
            placeService: service,
            historyEventService: events,
            mapLayerService: layers,
            timeline: timeline,
            autoplayInterval: interval
        )
    }

    @Test func loadSuccess() async {
        let viewModel = makeViewModel()
        #expect(viewModel.state == .idle)

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.places))
        #expect(viewModel.places.count == HardcodedPlaceService.places.count)
    }

    @Test func loadFailure() async {
        let viewModel = makeViewModel(MockPlaceService(behavior: .failure(.network)))

        await viewModel.load()

        #expect(viewModel.state == .failed(.network))
        #expect(viewModel.places.isEmpty)
    }

    @Test func loadCancellationDoesNotFail() async {
        let viewModel = makeViewModel(MockPlaceService(delay: .seconds(3600)))

        let task = Task { await viewModel.load() }
        await Task.yield()
        task.cancel()
        await task.value

        #expect(viewModel.state == .idle)
    }

    @Test func selectionResolvesPlace() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        viewModel.selectedPlaceID = "stonehenge"
        #expect(viewModel.selectedPlace?.id == "stonehenge")

        viewModel.selectedPlaceID = "unknown"
        #expect(viewModel.selectedPlace == nil)

        viewModel.selectedPlaceID = nil
        #expect(viewModel.selectedPlace == nil)
    }

    @Test func overviewRegionFitsAllPlaces() async throws {
        let viewModel = makeViewModel()
        #expect(viewModel.overviewRegion == nil)
        await viewModel.load()

        let region = try #require(viewModel.overviewRegion)
        for place in viewModel.places {
            #expect(abs(place.latitude - region.center.latitude) <= region.span.latitudeDelta / 2)
            #expect(abs(place.longitude - region.center.longitude) <= region.span.longitudeDelta / 2)
        }
    }

    @Test func cameraTargetIsNearPlace() throws {
        let viewModel = makeViewModel()
        let place = HardcodedPlaceService.giza

        let camera = try #require(viewModel.cameraTarget(for: place).camera)

        #expect(abs(camera.centerCoordinate.latitude - place.latitude) < 0.05)
        #expect(camera.centerCoordinate.longitude == place.longitude)
    }

    // MARK: Timeline

    @Test func todayShowsEverySiteStanding() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        #expect(!viewModel.isScrubbed)
        #expect(viewModel.standingCount == HardcodedPlaceService.places.count)
        #expect(viewModel.phase(for: HardcodedPlaceService.stonehenge) == .standing(age: 5_000))
        #expect(viewModel.historySpan == 11_500)
    }

    @Test func scrubbingTo3000BCE() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -3_000))

        #expect(viewModel.selectedYear == -3_000)
        // Jericho, Ġgantija, Newgrange, Stonehenge, Carnac, Skara Brae, Sannai-Maruyama, Ħal Saflieni, Budj Bim,
        // Troy and Akrotiri (being built). Göbekli Tepe is abandoned by then.
        #expect(viewModel.standingCount == 11)
        #expect(viewModel.phase(for: HardcodedPlaceService.goboklitepe) == .standing(age: 6_500))
        #expect(viewModel.phase(for: HardcodedPlaceService.stonehenge) == .beingBuilt)
        #expect(viewModel.phase(for: HardcodedPlaceService.giza) == .future(yearsUntil: 440))
    }

    @Test func scrubbingBeforeEverySite() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        viewModel.scrub(toFraction: 0)

        #expect(viewModel.selectedYear == -10_000)
        #expect(viewModel.standingCount == 0)
        #expect(viewModel.phase(for: HardcodedPlaceService.goboklitepe) == .future(yearsUntil: 500))
    }

    @Test func showAllErasReturnsToToday() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        viewModel.scrub(toFraction: 0.5)
        #expect(viewModel.isScrubbed)

        viewModel.showAllEras()

        #expect(viewModel.selectedYear == nil)
        #expect(timeline.selectedYear == nil)
    }

    @Test func showAllErasRequestsHomeCamera() {
        let viewModel = makeViewModel()
        #expect(viewModel.cameraRequest.id == 0)

        viewModel.show(.asia)
        viewModel.showAllEras()

        #expect(viewModel.cameraRequest.id == 2)
        #expect(viewModel.cameraRequest.target == .region(.europeMiddleEast))
    }

    @Test func scrubbingDoesNotRequestHomeCamera() {
        let viewModel = makeViewModel()

        viewModel.scrub(toFraction: 0.3)
        viewModel.scrub(toFraction: 1)

        #expect(viewModel.cameraRequest.id == 0)
    }

    @Test func showRegionMovesMapButKeepsTimeline() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        viewModel.scrub(toFraction: 0.5)
        let year = viewModel.selectedYear

        viewModel.show(.americas)

        #expect(viewModel.cameraRequest.target == .region(.americas))
        #expect(viewModel.cameraRequest.id == 1)
        #expect(viewModel.selectedYear == year)
        #expect(viewModel.isScrubbed)
    }

    @Test func showingSameRegionTwiceRequestsAgain() {
        let viewModel = makeViewModel()

        viewModel.show(.asia)
        let first = viewModel.cameraRequest
        viewModel.show(.asia)

        #expect(viewModel.cameraRequest != first)
    }

    @Test func showRegionDoesNotStopAutoplay() {
        let viewModel = makeViewModel()
        viewModel.togglePlay()

        viewModel.show(.americas)

        #expect(viewModel.isPlaying)
    }

    @Test func regionsInChipOrder() {
        #expect(MapRegion.allCases == [.europeMiddleEast, .americas, .asia])
    }

    @Test(arguments: [
        ("laventa", MapRegion.americas), ("teotihuacan", .americas), ("chichenitza", .americas),
        ("cahokia", .americas), ("chaco", .americas), ("caral", .americas), ("chavin", .americas),
        ("nazca", .americas), ("tiwanaku", .americas), ("machupicchu", .americas),
        ("mohenjodaro", .asia),
    ])
    func regionCoversItsSites(id: String, region: MapRegion) throws {
        let place = try #require(HardcodedPlaceService.places.first { $0.id == id })
        let bounds = region.region

        #expect(abs(place.latitude - bounds.center.latitude) <= bounds.span.latitudeDelta / 2)
        #expect(abs(place.longitude - bounds.center.longitude) <= bounds.span.longitudeDelta / 2)
    }

    @Test(arguments: ["stonehenge", "newgrange", "giza", "goboklitepe", "jericho", "ur", "knossos", "ggantija"])
    func homeRegionCoversEuropeAndMiddleEast(id: String) throws {
        let place = try #require(HardcodedPlaceService.places.first { $0.id == id })
        let region = PlacesMapViewModel.homeRegion

        #expect(abs(place.latitude - region.center.latitude) <= region.span.latitudeDelta / 2)
        #expect(abs(place.longitude - region.center.longitude) <= region.span.longitudeDelta / 2)
    }

    @Test func mapStylesInMenuOrder() {
        #expect(MapStyleOption.allCases == [.standard, .muted, .satellite, .hybrid])
    }

    @Test func stepMovesOneTick() {
        let viewModel = makeViewModel()

        viewModel.step(by: -1)
        #expect(viewModel.selectedYear == 2_000)
        viewModel.step(by: -2)
        #expect(viewModel.selectedYear == 1_000)
        viewModel.step(by: 2)
        #expect(viewModel.selectedYear == 2_000)
        viewModel.step(by: 1)
        #expect(viewModel.selectedYear == nil)
    }

    // MARK: Periods & Meanwhile

    @Test func currentPeriodFollowsTheNeedle() {
        let viewModel = makeViewModel()
        #expect(viewModel.currentPeriod == nil)

        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -3_000))
        #expect(viewModel.currentPeriod == .bronzeAge)
    }

    @Test func jumpToPeriodLandsOnItsFirstTick() {
        let viewModel = makeViewModel()

        viewModel.jump(to: .ironAge)

        #expect(viewModel.selectedYear == -1_000)
        #expect(viewModel.currentPeriod == .ironAge)
    }

    @Test func meanwhileShowsNearbyEventOnlyWhenScrubbed() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        #expect(!viewModel.events.isEmpty)
        #expect(viewModel.meanwhile == nil)

        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -3_000))

        #expect(viewModel.meanwhile?.id == "egypt")
    }

    @Test func eventFailureStillLoadsPlaces() async {
        let viewModel = makeViewModel(events: MockHistoryEventService(behavior: .failure(.network)))

        await viewModel.load()

        #expect(viewModel.places.count == HardcodedPlaceService.places.count)
        #expect(viewModel.events.isEmpty)
    }

    // MARK: Abandonment

    @Test func abandonedSitesDoNotCountAsStanding() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -7_500))

        #expect(viewModel.phase(for: HardcodedPlaceService.goboklitepe) == .abandoned(yearsAgo: 500))
        #expect(!viewModel.placesBuilt(from: -8_000, to: -7_500).contains(HardcodedPlaceService.goboklitepe))
    }

    @Test func placesBuiltListsNewlyStandingSites() async {
        let viewModel = makeViewModel()
        await viewModel.load()

        let built = viewModel.placesBuilt(from: -3_500, to: -3_000).map(\.id)

        #expect(built.contains("stonehenge"))
        #expect(!built.contains("giza"))
        #expect(viewModel.placesBuilt(from: -3_000, to: -3_500).isEmpty)
    }

    // MARK: Autoplay

    @Test func playFromTodayStartsAtTheBeginning() {
        let viewModel = makeViewModel()

        viewModel.togglePlay()

        #expect(viewModel.isPlaying)
        #expect(viewModel.selectedYear == DeepTimeScale.start)
    }

    @Test func playFromMidTimelineKeepsTheYear() {
        let viewModel = makeViewModel()
        viewModel.jump(to: .bronzeAge)

        viewModel.togglePlay()

        #expect(viewModel.selectedYear == -3_000)
        #expect(viewModel.isPlaying)
    }

    @Test func playFromLastTickRestarts() {
        let viewModel = makeViewModel()
        viewModel.step(by: -1)
        #expect(viewModel.selectedYear == 2_000)

        viewModel.togglePlay()

        #expect(viewModel.selectedYear == DeepTimeScale.start)
    }

    @Test func autoplayRunsToTodayAndStops() async {
        let viewModel = makeViewModel()
        viewModel.jump(to: .modern)
        viewModel.togglePlay()

        await viewModel.runAutoplay()

        #expect(viewModel.selectedYear == nil)
        #expect(!viewModel.isPlaying)
    }

    @Test func togglePlayPauses() {
        let viewModel = makeViewModel()
        viewModel.togglePlay()

        viewModel.togglePlay()

        #expect(!viewModel.isPlaying)
        #expect(viewModel.selectedYear == DeepTimeScale.start)
    }

    @Test func userInputStopsAutoplay() {
        let viewModel = makeViewModel()

        viewModel.togglePlay()
        viewModel.scrub(toFraction: 0.5)
        #expect(!viewModel.isPlaying)

        viewModel.togglePlay()
        viewModel.step(by: 1)
        #expect(!viewModel.isPlaying)

        viewModel.togglePlay()
        viewModel.jump(to: .ironAge)
        #expect(!viewModel.isPlaying)

        viewModel.togglePlay()
        viewModel.showAllEras()
        #expect(!viewModel.isPlaying)

        viewModel.togglePlay()
        viewModel.stopAutoplay()
        #expect(!viewModel.isPlaying)
    }

    @Test func cancellingAutoplayStopsPlaying() async {
        let viewModel = makeViewModel(interval: .seconds(3600))
        viewModel.togglePlay()

        let task = Task { await viewModel.runAutoplay() }
        await Task.yield()
        task.cancel()
        await task.value

        #expect(!viewModel.isPlaying)
        #expect(viewModel.selectedYear == DeepTimeScale.start)
    }
}
