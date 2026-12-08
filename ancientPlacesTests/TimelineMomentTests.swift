//
//  TimelineMomentTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@MainActor
struct TimelineMomentTests {
    private let timeline = TimelineStore(scale: DeepTimeScale(currentYear: 2026))

    private func makeViewModel(_ events: MockHistoryEventService = MockHistoryEventService()) -> PlacesMapViewModel {
        PlacesMapViewModel(
            placeService: MockPlaceService(),
            historyEventService: events,
            mapLayerService: MockMapLayerService(),
            timeline: timeline
        )
    }

    @Test func momentsAreOldestFirstWithUniqueIDs() {
        let moments = HardcodedHistoryEventService.moments

        #expect(moments.map(\.year) == moments.map(\.year).sorted())
        #expect(Set(moments.map(\.id)).count == moments.count)
        #expect(moments.allSatisfy { $0.year >= DeepTimeScale.start && $0.year <= 2026 })
    }

    @Test func loadsMoments() async {
        let viewModel = makeViewModel()

        await viewModel.load()

        #expect(viewModel.moments == HardcodedHistoryEventService.moments)
    }

    @Test func momentsFailingLeavesMapWorking() async {
        let viewModel = makeViewModel(MockHistoryEventService(behavior: .failure(.network)))

        await viewModel.load()

        #expect(viewModel.moments.isEmpty)
        #expect(viewModel.places.count == HardcodedPlaceService.places.count)
    }

    @Test func jumpUsesTheExactYearAndStopsPlaying() async throws {
        let viewModel = makeViewModel()
        await viewModel.load()
        viewModel.togglePlay()
        let pyramid = try #require(viewModel.moments.first { $0.id == "greatPyramid" })

        viewModel.jump(to: pyramid)

        #expect(viewModel.selectedYear == -2_560)
        #expect(!viewModel.isPlaying)
        #expect(viewModel.phase(for: HardcodedPlaceService.giza) == .beingBuilt)
    }

    @Test func steppingFromAMomentSnapsToTheGrid() async throws {
        let viewModel = makeViewModel()
        await viewModel.load()
        let collapse = try #require(viewModel.moments.first { $0.id == "bronzeCollapse" })

        viewModel.jump(to: collapse)
        viewModel.step(by: 1)

        #expect(viewModel.selectedYear == -1_000)
    }
}
