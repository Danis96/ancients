//
//  PlaceDetailViewModelTests.swift
//  ancientPlacesTests
//

import CoreGraphics
import Testing
@testable import ancientPlaces

@MainActor
struct PlaceDetailViewModelTests {
    private let timeline = TimelineStore(scale: DeepTimeScale(currentYear: 2026))

    private func makeViewModel(
        _ id: Place.ID,
        _ service: MockPlaceService = MockPlaceService(),
        lookAround: MockLookAroundService = MockLookAroundService(),
        mapSnapshot: MockMapSnapshotService = MockMapSnapshotService()
    ) -> PlaceDetailViewModel {
        PlaceDetailViewModel(
            id: id,
            placeService: service,
            lookAroundService: lookAround,
            mapSnapshotService: mapSnapshot,
            timeline: timeline
        )
    }

    private let snapshotSize = MapSnapshotSize(width: 300, height: 140, displayScale: 2, isDark: false)

    @Test func noLookAroundCoverageKeepsCardHidden() async {
        let viewModel = makeViewModel("giza")

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.giza))
        #expect(viewModel.lookAroundScene == nil)
    }

    @Test func lookAroundErrorDoesNotFailPlace() async {
        let viewModel = makeViewModel("giza", lookAround: MockLookAroundService(behavior: .failure(.network)))

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.giza))
        #expect(viewModel.lookAroundScene == nil)
    }

    @Test func cancellingDuringLookAroundKeepsPlaceLoaded() async {
        let viewModel = makeViewModel("giza", lookAround: MockLookAroundService(behavior: .delayed(.seconds(3600))))

        let task = Task { await viewModel.load() }
        while viewModel.state != .loaded(HardcodedPlaceService.giza) { await Task.yield() }
        task.cancel()
        await task.value

        #expect(viewModel.state == .loaded(HardcodedPlaceService.giza))
        #expect(viewModel.lookAroundScene == nil)
    }

    @Test func placeErrorSkipsLookAround() async {
        let viewModel = makeViewModel("atlantis", lookAround: MockLookAroundService(behavior: .delayed(.seconds(3600))))

        await viewModel.load()

        #expect(viewModel.state == .failed(.notFound))
    }

    @Test func loadsPlaceById() async {
        let viewModel = makeViewModel("giza")

        await viewModel.load()

        #expect(viewModel.state == .loaded(HardcodedPlaceService.giza))
    }

    @Test func unknownIdFailsWithNotFound() async {
        let viewModel = makeViewModel("atlantis")

        await viewModel.load()

        #expect(viewModel.state == .failed(.notFound))
    }

    @Test func cancellationDoesNotFail() async {
        let viewModel = makeViewModel("giza", MockPlaceService(delay: .seconds(3600)))

        let task = Task { await viewModel.load() }
        await Task.yield()
        task.cancel()
        await task.value

        #expect(viewModel.state == .idle)
    }

    @Test func comparisonsAreTheOtherSitesOldestFirst() async {
        let viewModel = makeViewModel("goboklitepe")
        await viewModel.load()

        let comparisons = viewModel.comparisons

        #expect(comparisons.map { $0.id } == ["stonehenge", "giza"])
        #expect(comparisons.map { $0.years } == [6_500, 6_900])
        #expect(comparisons.allSatisfy { $0.isLater })
    }

    @Test func comparisonsBeforeAndAfter() async {
        let viewModel = makeViewModel("stonehenge")
        await viewModel.load()

        let comparisons = viewModel.comparisons

        #expect(comparisons.map { $0.id } == ["goboklitepe", "giza"])
        #expect(comparisons[0] == PlaceComparison(place: HardcodedPlaceService.goboklitepe, years: 6_500, isLater: false))
        #expect(comparisons[1].years == 440)
        #expect(comparisons[1].isLater)
    }

    @Test func comparisonsAreEmptyBeforeLoad() {
        #expect(makeViewModel("giza").comparisons.isEmpty)
    }

    @Test func mapSnapshotLoadsAfterPlace() async throws {
        let viewModel = makeViewModel("giza")
        await viewModel.loadMapSnapshot(size: snapshotSize)
        #expect(viewModel.mapSnapshot == nil)

        await viewModel.load()
        await viewModel.loadMapSnapshot(size: snapshotSize)

        let image = try #require(viewModel.mapSnapshot)
        #expect(image.size == CGSize(width: 300, height: 140))
    }

    @Test func mapSnapshotErrorKeepsPlaceholder() async {
        let viewModel = makeViewModel("giza", mapSnapshot: MockMapSnapshotService(behavior: .failure(.network)))

        await viewModel.load()
        await viewModel.loadMapSnapshot(size: snapshotSize)

        #expect(viewModel.state == .loaded(HardcodedPlaceService.giza))
        #expect(viewModel.mapSnapshot == nil)
    }

    @Test func ageIsRoundedToday() {
        let viewModel = makeViewModel("giza")

        #expect(viewModel.age(of: HardcodedPlaceService.giza) == 4_600)
        #expect(viewModel.age(of: HardcodedPlaceService.goboklitepe) == 11_500)
    }

    @Test func showInTimeMovesNeedleToBuildYear() async {
        let viewModel = makeViewModel("stonehenge")
        viewModel.showInTime()
        #expect(timeline.selectedYear == nil)

        await viewModel.load()
        viewModel.showInTime()

        #expect(timeline.selectedYear == -3_000)
    }

    @Test func mapsURLHasCoordinates() throws {
        let viewModel = makeViewModel("giza")

        let url = try #require(viewModel.mapsURL(for: HardcodedPlaceService.giza))

        #expect(url.host() == "maps.apple.com")
        #expect(url.query()?.contains("ll=29.9792,31.1342") == true)
    }
}
