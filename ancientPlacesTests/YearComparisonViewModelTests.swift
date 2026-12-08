//
//  YearComparisonViewModelTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@MainActor
struct YearComparisonViewModelTests {
    private func loaded(left: Int? = -3_000, right: Int? = nil, layers: MockMapLayerService = MockMapLayerService()) async -> YearComparisonViewModel {
        let viewModel = YearComparisonViewModel(
            leftYear: left,
            rightYear: right,
            scale: DeepTimeScale(currentYear: 2026),
            placeService: MockPlaceService(),
            mapLayerService: layers,
            historyEventService: MockHistoryEventService()
        )
        await viewModel.load()
        return viewModel
    }

    @Test func defaultYears() {
        #expect(YearComparisonViewModel.defaultYears(selected: -1_500) == (-1_500, nil))
        #expect(YearComparisonViewModel.defaultYears(selected: nil) == (-3_000, nil))
    }

    @Test func loadsPlacesLayersAndMoments() async {
        let viewModel = await loaded()

        #expect(viewModel.places.count == HardcodedPlaceService.places.count)
        #expect(viewModel.moments == HardcodedHistoryEventService.moments)
    }

    @Test func eachSideHasItsOwnPhases() async {
        let viewModel = await loaded()

        // Jericho, Ġgantija, Newgrange, Stonehenge, Carnac, Skara Brae, Sannai-Maruyama, Ħal Saflieni, Budj Bim,
        // Troy and Akrotiri in 3000 BCE; everything today.
        #expect(viewModel.standingCount(on: .left) == 11)
        #expect(viewModel.standingCount(on: .right) == HardcodedPlaceService.places.count)
        #expect(viewModel.phase(for: HardcodedPlaceService.giza, on: .left) == .future(yearsUntil: 440))
        #expect(viewModel.phase(for: HardcodedPlaceService.giza, on: .right) == .standing(age: 4_600))
    }

    @Test func layersFollowEachSidesYear() async {
        let viewModel = await loaded(left: -8_000, right: nil)

        let leftOverlays = viewModel.visibleOverlays(on: .left).map(\.id)
        #expect(!leftOverlays.isEmpty)
        #expect(leftOverlays == viewModel.overlays.filter { $0.isVisible(at: -8_000) }.map(\.id))
        #expect(viewModel.visibleOverlays(on: .right).map(\.id) == viewModel.overlays.filter { $0.isVisible(at: nil) }.map(\.id))
        #expect(viewModel.visibleRoutes(on: .right).map(\.id) == viewModel.routes.filter { $0.isVisible(at: nil) }.map(\.id))
    }

    @Test func steppingStopsAtTheEnds() async {
        let viewModel = await loaded(left: -10_000, right: nil)

        #expect(!viewModel.canStep(.left, by: -1))
        #expect(!viewModel.canStep(.right, by: 1))

        viewModel.step(.left, by: 1)
        viewModel.step(.right, by: -1)

        #expect(viewModel.leftYear == -9_500)
        #expect(viewModel.rightYear == 2_000)
    }

    @Test func pickAndSwap() async {
        let viewModel = await loaded()

        viewModel.set(.right, to: 476)
        viewModel.swapYears()

        #expect(viewModel.leftYear == 476)
        #expect(viewModel.rightYear == -3_000)
    }

    @Test func dividerIsClamped() async {
        let viewModel = await loaded()

        viewModel.moveDivider(to: -1)
        #expect(viewModel.divider == YearComparisonViewModel.dividerRange.lowerBound)

        viewModel.moveDivider(to: 2)
        #expect(viewModel.divider == YearComparisonViewModel.dividerRange.upperBound)

        viewModel.moveDivider(to: 0.5)
        viewModel.nudgeDivider(by: -2)
        #expect(abs(viewModel.divider - 0.3) < 0.000_1)
    }

    @Test func zoomingInSeparatesPins() async {
        let viewModel = await loaded()

        viewModel.cameraChanged(longitudeSpan: 0.01)

        #expect(viewModel.pins.count == HardcodedPlaceService.places.count)
    }
}
