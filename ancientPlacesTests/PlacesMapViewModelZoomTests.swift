//
//  PlacesMapViewModelZoomTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

@MainActor
struct PlacesMapViewModelZoomTests {
    private let timeline = TimelineStore(scale: DeepTimeScale(currentYear: 2026))

    private func makeViewModel() -> PlacesMapViewModel {
        PlacesMapViewModel(
            placeService: MockPlaceService(),
            historyEventService: MockHistoryEventService(),
            mapLayerService: MockMapLayerService(),
            timeline: timeline,
            autoplayInterval: .zero
        )
    }

    @Test func startsZoomedOut() {
        let viewModel = makeViewModel()

        #expect(!viewModel.isZoomed)
        #expect(viewModel.zoomSpan == nil)
        #expect(viewModel.window == DeepTimeWindow(scale: viewModel.scale))
    }

    @Test func pinchZoomsAroundTheNeedle() {
        let viewModel = makeViewModel()
        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -3_000))

        viewModel.zoom(toSpan: 1_000)

        #expect(viewModel.isZoomed)
        #expect(viewModel.window.span == 1_000)
        #expect(viewModel.window.fraction(of: -3_000) == 0.5)
        #expect(viewModel.selectedYear == -3_000)
    }

    @Test func zoomingAllTheWayOutClearsTheZoom() {
        let viewModel = makeViewModel()
        viewModel.zoom(toSpan: 500)

        viewModel.zoom(by: 0.01)

        #expect(viewModel.zoomSpan == nil)
        #expect(!viewModel.isZoomed)
    }

    @Test func panningTheTapeSnapsToTheZoomStep() {
        let viewModel = makeViewModel()
        viewModel.scrub(toFraction: viewModel.scale.fraction(of: 1_000))
        viewModel.zoom(toSpan: 300) // 10-year ticks

        viewModel.pan(toRawYear: 1_017.4)
        #expect(viewModel.selectedYear == 1_020)

        viewModel.pan(toRawYear: 9_999)
        #expect(viewModel.selectedYear == nil)
    }

    @Test func singleYearsCanBePickedFullyZoomedIn() {
        let viewModel = makeViewModel()
        viewModel.scrub(toFraction: viewModel.scale.fraction(of: 1_000))
        viewModel.zoom(toSpan: 1)

        viewModel.pan(toRawYear: 1_021.2)

        #expect(viewModel.window.step == 1)
        #expect(viewModel.selectedYear == 1_021)
    }

    @Test func stepUsesTheZoomStep() {
        let viewModel = makeViewModel()
        viewModel.scrub(toFraction: viewModel.scale.fraction(of: 1_000))
        viewModel.zoom(toSpan: 300)

        viewModel.step(by: 1)

        #expect(viewModel.selectedYear == 1_010)
    }

    @Test func doubleTapZoomsInFourTimesThenResets() {
        let viewModel = makeViewModel()

        viewModel.zoomIn(atFraction: viewModel.scale.fraction(of: -3_000))

        #expect(viewModel.selectedYear == -3_000)
        #expect(viewModel.window.span == Double(viewModel.scale.span) / 4)

        viewModel.zoom(toSpan: DeepTimeWindow.minSpan)
        viewModel.zoomIn(atFraction: 0.5)

        #expect(!viewModel.isZoomed)
    }

    @Test func overviewMovesTheNeedleAndKeepsTheZoom() {
        let viewModel = makeViewModel()
        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -3_000))
        viewModel.zoom(toSpan: 1_000)

        viewModel.jump(toOverviewFraction: viewModel.scale.fraction(of: 520))

        #expect(viewModel.selectedYear == 500)
        #expect(viewModel.window.span == 1_000)
    }

    @Test func jumpToEraZoomsToFitThePeriod() {
        let viewModel = makeViewModel()

        viewModel.jump(to: .ironAge)

        #expect(viewModel.selectedYear == -1_000)
        #expect(viewModel.isZoomed)
        #expect(viewModel.window.upperBound >= Double(DeepTimePeriod.ironAge.yearRange.upperBound))
    }

    @Test func showAllErasResetsTheZoom() {
        let viewModel = makeViewModel()
        viewModel.zoom(toSpan: 200)

        viewModel.showAllEras()

        #expect(!viewModel.isZoomed)
        #expect(viewModel.selectedYear == nil)
    }

    @Test func autoplayStepsByTheZoomStep() async {
        let viewModel = makeViewModel()
        viewModel.jump(to: .modern) // 1500, about 1,050 years visible, 50-year ticks
        #expect(viewModel.window.step == 50)

        viewModel.togglePlay()
        await viewModel.runAutoplay()

        #expect(viewModel.selectedYear == nil)
        #expect(!viewModel.isPlaying)
    }

    @Test func meanwhileReachShrinksWhenZoomedIn() async {
        let viewModel = makeViewModel()
        await viewModel.load()
        viewModel.scrub(toFraction: viewModel.scale.fraction(of: -3_000))
        let wide = viewModel.meanwhile

        viewModel.zoom(toSpan: DeepTimeWindow.minSpan)
        viewModel.pan(toRawYear: -2_850)

        #expect(wide != nil)
        // 30 years visible: only events within 10 years count.
        if let event = viewModel.meanwhile {
            #expect(abs(event.year - (viewModel.selectedYear ?? 0)) <= 10)
        }
    }
}
