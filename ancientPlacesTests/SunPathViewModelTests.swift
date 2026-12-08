//
//  SunPathViewModelTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

@MainActor
struct SunPathViewModelTests {
    private func makeViewModel(_ id: Place.ID, initialYear: Int? = nil) -> SunPathViewModel {
        SunPathViewModel(placeID: id, initialYear: initialYear, currentYear: 2026, placeService: MockPlaceService())
    }

    private func loaded(_ id: Place.ID, initialYear: Int? = nil) async -> SunPathViewModel {
        let viewModel = makeViewModel(id, initialYear: initialYear)
        await viewModel.load()
        return viewModel
    }

    // MARK: Loading and defaults

    @Test func defaultsToBuildYearAndAlignedSeason() async {
        let viewModel = await loaded("newgrange")
        #expect(viewModel.year == -3200)
        #expect(viewModel.event == .decemberSolstice)
        #expect(viewModel.obliquity == Obliquity.at(year: -3200))
    }

    @Test func timelineYearWins() async {
        let viewModel = await loaded("stonehenge", initialYear: -2000)
        #expect(viewModel.year == -2000)
    }

    @Test func yearIsClampedToRange() async {
        let viewModel = await loaded("stonehenge", initialYear: -50_000)
        #expect(viewModel.year == DeepTimeScale.start)
    }

    @Test func opensWithTheSunOnTheSightline() async throws {
        let viewModel = await loaded("stonehenge")
        let alignment = try #require(viewModel.activeAlignments.first)
        let moment = try #require(viewModel.sightMoment(for: alignment))
        #expect(viewModel.solarTime == moment.solarTime)
    }

    @Test func siteWithoutAlignmentStartsMidMorning() async throws {
        let viewModel = await loaded("giza")
        #expect(viewModel.event == .juneSolstice)
        #expect(viewModel.activeAlignments.isEmpty)
        #expect(viewModel.alignmentElsewhere == nil)
        let sunrise = try #require(viewModel.day?.sunrise)
        #expect(viewModel.solarTime == sunrise.solarTime + 1.5)
    }

    @Test func unknownPlaceFails() async {
        let viewModel = await loaded("nowhere")
        #expect(viewModel.state == .failed(.notFound))
    }

    // MARK: Alignments

    @Test func sightlinesMatchTheirMonuments() async throws {
        let stonehenge = await loaded("stonehenge")
        let midsummer = try #require(stonehenge.activeAlignments.first)
        let offset = try #require(stonehenge.axisOffset(for: midsummer))
        #expect(abs(offset) < 1.5)

        let newgrange = await loaded("newgrange")
        let midwinter = try #require(newgrange.activeAlignments.first)
        let newgrangeOffset = try #require(newgrange.axisOffset(for: midwinter))
        #expect(abs(newgrangeOffset) < 0.5)
    }

    @Test func otherSeasonOffersTheAlignedOne() async {
        let viewModel = await loaded("newgrange")
        viewModel.event = .juneSolstice
        #expect(viewModel.activeAlignments.isEmpty)
        #expect(viewModel.alignmentElsewhere?.event == .decemberSolstice)

        viewModel.showAlignedSeason()
        #expect(viewModel.event == .decemberSolstice)
        #expect(viewModel.alignmentTimes.contains(viewModel.solarTime))
    }

    // MARK: Caching

    @Test func dayRebuildsOnSeasonAndYearButNotOnTime() async {
        let viewModel = await loaded("stonehenge")
        let summer = viewModel.day

        viewModel.scrub(to: 10)
        #expect(viewModel.day == summer)

        viewModel.event = .decemberSolstice
        let winter = viewModel.day
        #expect(winter != summer)

        viewModel.year = 2000
        #expect(viewModel.day != winter)
        #expect(viewModel.obliquity == Obliquity.at(year: 2000))
    }

    @Test func builtYear() async {
        let viewModel = await loaded("stonehenge", initialYear: -1000)
        viewModel.showBuiltYear()
        #expect(viewModel.year == -3000)
    }

    // MARK: Then and today

    @Test func comparingIsOffByDefaultAndNeedsAPastYear() async {
        let viewModel = await loaded("stonehenge")
        #expect(!viewModel.comparesToday)
        #expect(viewModel.canCompare)

        viewModel.comparesToday = true
        #expect(viewModel.isComparing)

        viewModel.year = 2026
        #expect(!viewModel.canCompare)
        #expect(!viewModel.isComparing)
    }

    @Test func newgrangeSunriseMovedNorthAndOffTheAxis() async throws {
        let viewModel = await loaded("newgrange")
        let focus = try #require(viewModel.horizonFocus)
        #expect(focus.isRising)
        #expect(focus.axis == 137.7)
        #expect(abs(focus.then - 137.8) < 0.1)
        #expect(abs(focus.today - 136.35) < 0.15)
        #expect(focus.movedNorth)
        #expect(abs(abs(focus.shift) - 1.45) < 0.15)
        #expect(abs(try #require(focus.thenOffset)) < 0.3)
        #expect(abs(try #require(focus.todayOffset)) > 1.2)
    }

    @Test func stonehengeMidsummerSunriseMovedSouth() async throws {
        let viewModel = await loaded("stonehenge")
        let focus = try #require(viewModel.horizonFocus)
        #expect(focus.axis == 49.9)
        #expect(!focus.movedNorth)
        #expect(abs(focus.shift) > 0.8 && abs(focus.shift) < 1.4)
    }

    @Test func midwinterSunsetMovedNorth() async throws {
        let viewModel = await loaded("stonehenge")
        viewModel.event = .decemberSolstice
        let focus = try #require(viewModel.horizonFocus)
        #expect(!focus.isRising)
        #expect(focus.axis == 229.9)
        #expect(focus.movedNorth)
    }

    @Test func siteWithoutAxisFocusesOnSunrise() async throws {
        let viewModel = await loaded("giza")
        let focus = try #require(viewModel.horizonFocus)
        #expect(focus.isRising)
        #expect(focus.axis == nil)
        #expect(focus.thenOffset == nil)
    }

    @Test func todayDoesNotDependOnTheChosenYear() async {
        let viewModel = await loaded("newgrange")
        let today = viewModel.horizonFocus?.today
        viewModel.year = -1000
        #expect(viewModel.horizonFocus?.today == today)
        viewModel.year = 2026
        #expect(viewModel.horizonFocus?.today == viewModel.horizonFocus?.then)
    }

    // MARK: Scrubbing

    @Test func scrubIsClampedToTheDay() async {
        let viewModel = await loaded("giza")
        viewModel.scrub(to: -3)
        #expect(viewModel.solarTime == 0)
        viewModel.scrub(to: 30)
        #expect(viewModel.solarTime == 24)
    }

    @Test func passingTheSightlineFiresOnce() async throws {
        let viewModel = await loaded("stonehenge")
        let moment = try #require(viewModel.alignmentTimes.first)
        viewModel.scrub(to: moment - 1)
        let hits = viewModel.alignmentHits

        viewModel.scrub(to: moment + 0.05)
        #expect(viewModel.alignmentHits == hits + 1)

        // Released just past it: snaps back without a second haptic.
        viewModel.endScrub()
        #expect(viewModel.solarTime == moment)
        #expect(viewModel.alignmentHits == hits + 1)
    }

    @Test func releasingNearTheSightlineSnaps() async throws {
        let viewModel = await loaded("stonehenge")
        let moment = try #require(viewModel.alignmentTimes.first)
        viewModel.scrub(to: moment - 2)
        viewModel.endScrub()
        viewModel.scrub(to: moment - 0.1)
        let hits = viewModel.alignmentHits

        viewModel.endScrub()
        #expect(viewModel.solarTime == moment)
        #expect(viewModel.alignmentHits == hits + 1)
    }

    @Test func releasingFarFromTheSightlineStays() async throws {
        let viewModel = await loaded("stonehenge")
        let moment = try #require(viewModel.alignmentTimes.first)
        viewModel.scrub(to: moment + 1)
        viewModel.endScrub()
        #expect(viewModel.solarTime == moment + 1)
    }

    @Test func noSightlineNoSnap() async {
        let viewModel = await loaded("giza")
        viewModel.scrub(to: 6)
        viewModel.endScrub()
        #expect(viewModel.solarTime == 6)
        #expect(viewModel.alignmentHits == 0)
    }

    // MARK: Play Day

    @Test func playStartsBeforeSunriseAndPausesOnTheSightline() async throws {
        let viewModel = await loaded("stonehenge")
        let moment = try #require(viewModel.alignmentTimes.first)
        viewModel.scrub(to: 23)
        viewModel.endScrub()

        viewModel.togglePlay()
        #expect(viewModel.isPlaying)
        #expect(viewModel.solarTime == viewModel.playRange.lowerBound)

        let hits = viewModel.alignmentHits
        var date = Date(timeIntervalSinceReferenceDate: 0)
        viewModel.tick(at: date)
        while viewModel.alignmentHits == hits, viewModel.isPlaying {
            date += 1.0 / 60
            viewModel.tick(at: date)
        }
        #expect(viewModel.solarTime == moment)

        // Holds on the sightline, then moves on.
        date += SunPathViewModel.holdDuration / 2
        viewModel.tick(at: date)
        #expect(viewModel.solarTime == moment)
        date += SunPathViewModel.holdDuration
        viewModel.tick(at: date)
        date += 1.0 / 60
        viewModel.tick(at: date)
        #expect(viewModel.solarTime > moment)
    }

    @Test func playStopsAfterSunset() async {
        let viewModel = await loaded("giza")
        viewModel.togglePlay()
        var date = Date(timeIntervalSinceReferenceDate: 0)
        for _ in 0 ..< 2_000 where viewModel.isPlaying {
            date += 1.0 / 60
            viewModel.tick(at: date)
        }
        #expect(!viewModel.isPlaying)
        #expect(viewModel.solarTime == viewModel.playRange.upperBound)
    }

    @Test func longFrameGapDoesNotSkipTheDay() async {
        let viewModel = await loaded("giza")
        viewModel.togglePlay()
        let start = viewModel.solarTime
        let date = Date(timeIntervalSinceReferenceDate: 0)
        viewModel.tick(at: date)
        viewModel.tick(at: date + 60)
        let range = viewModel.playRange
        let maxStep = (range.upperBound - range.lowerBound) / SunPathViewModel.playDuration * 0.1
        #expect(viewModel.solarTime - start <= maxStep + 1e-9)
    }

    @Test func scrubbingPausesPlay() async {
        let viewModel = await loaded("giza")
        viewModel.togglePlay()
        viewModel.scrub(to: 12)
        #expect(!viewModel.isPlaying)
    }
}

@MainActor
struct SunPathSightlineTests {
    @Test func leavingTheSightlineIsSilent() async throws {
        let viewModel = SunPathViewModel(placeID: "stonehenge", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
        await viewModel.load()
        let moment = try #require(viewModel.alignmentTimes.first)
        #expect(viewModel.solarTime == moment)

        viewModel.scrub(to: moment - 1)
        #expect(viewModel.alignmentHits == 0)
    }
}

/// English text from the String Catalog for the Sun Path screen.
struct SunPathLocalizationTests {
    private func text(_ resource: LocalizedStringResource) -> String {
        var resource = resource
        resource.locale = Locale(identifier: "en_US")
        return String(localized: resource)
    }

    @Test func sightlineAndOffset() {
        #expect(text(L10n.SunPath.sightline(.juneSolstice, isRising: true)) == "June solstice sunrise")
        #expect(text(L10n.SunPath.fromAxis("0.6°")) == "0.6° from the monument's axis")
        #expect(text(L10n.SunPath.shift("1.4°", since: "3200 BCE", isRising: true, north: true)) == "Since 3200 BCE, the sunrise point has moved 1.4° north.")
        #expect(text(L10n.SunPath.thenToday(then: "0.1°", today: "1.4°")) == "From the axis: 0.1° then, 1.4° today")
        #expect(text(L10n.SunPath.arcValue(time: "5:02", altitude: "3°", direction: "50° NE")) == "5:02 solar time, sun 3° high, 50° NE")
    }
}
