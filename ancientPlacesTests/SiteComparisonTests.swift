//
//  SiteComparisonTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct SiteComparisonTests {
    private func compare(_ first: Place, _ second: Place) -> SiteComparison {
        SiteComparison(first, second, currentYear: 2026)
    }

    @Test func olderSiteAbandonedBeforeYoungerWasBuilt() {
        let result = compare(HardcodedPlaceService.stonehenge, HardcodedPlaceService.goboklitepe)

        #expect(result.older == HardcodedPlaceService.goboklitepe)
        #expect(result.younger == HardcodedPlaceService.stonehenge)
        #expect(result.yearsApart == 6_500)
        #expect(result.atYoungerBuild == .abandoned(yearsAgo: 5_000))
        #expect(result.overlap == .never(gapYears: 5_000))
    }

    @Test func bothStillStanding() {
        let result = compare(HardcodedPlaceService.giza, HardcodedPlaceService.stonehenge)

        #expect(result.older == HardcodedPlaceService.stonehenge)
        #expect(result.yearsApart == 440)
        #expect(result.atYoungerBuild == .standing(age: 440))
        #expect(result.overlap == .together(years: 4_600, stillStanding: true))
    }

    @Test func builtAroundTheSameTime() {
        let result = compare(HardcodedPlaceService.mohenjodaro, HardcodedPlaceService.giza)

        #expect(result.older == HardcodedPlaceService.giza)
        #expect(result.atYoungerBuild == .sameTime)
        #expect(result.overlap == .together(years: 700, stillStanding: false))
    }

    @Test func orderDoesNotMatter() {
        #expect(compare(HardcodedPlaceService.caral, HardcodedPlaceService.machupicchu)
            == compare(HardcodedPlaceService.machupicchu, HardcodedPlaceService.caral))
    }

    @Test func acrossTheCommonEra() {
        let result = compare(HardcodedPlaceService.caral, HardcodedPlaceService.machupicchu)

        // -2600 to 1450 is 4,049 calendar years (no year 0).
        #expect(result.yearsApart == 4_000)
        #expect(result.atYoungerBuild == .abandoned(yearsAgo: 3_200))
        #expect(result.overlap == .never(gapYears: 3_200))
    }
}

@MainActor
struct SiteComparisonViewModelTests {
    private func loaded(_ first: Place.ID?, _ second: Place.ID?) async -> SiteComparisonViewModel {
        let viewModel = SiteComparisonViewModel(
            firstID: first,
            secondID: second,
            scale: DeepTimeScale(currentYear: 2026),
            placeService: MockPlaceService()
        )
        await viewModel.load()
        return viewModel
    }

    @Test func placesAreOldestFirst() async {
        let viewModel = await loaded("giza", nil)

        #expect(viewModel.places.first?.id == "goboklitepe")
        #expect(viewModel.places.map(\.builtYear) == viewModel.places.map(\.builtYear).sorted())
    }

    @Test func oneSiteHasNoResult() async {
        let viewModel = await loaded("giza", nil)

        #expect(viewModel.comparison == nil)
        #expect(viewModel.headline == nil)
        #expect(viewModel.details.isEmpty)
    }

    @Test func sameSiteTwiceIsIgnored() async {
        let viewModel = await loaded("giza", "giza")

        #expect(viewModel.second == nil)
        #expect(viewModel.comparison == nil)
    }

    @Test func headlineAndDetails() async throws {
        let viewModel = await loaded("stonehenge", "goboklitepe")

        let headline = String(localized: try #require(viewModel.headline))
        #expect(headline.hasPrefix("Göbekli Tepe is"))
        #expect(headline.hasSuffix("years older than Stonehenge."))
        #expect(viewModel.details.count == 2)
        #expect(String(localized: viewModel.details[0]).contains("had been abandoned"))
        #expect(String(localized: viewModel.details[1]).hasPrefix("They never stood at the same time"))
    }

    @Test func sameTimeHasOnlyOverlapLine() async throws {
        let viewModel = await loaded("giza", "mohenjodaro")

        #expect(String(localized: try #require(viewModel.headline)).hasSuffix("were built around the same time."))
        #expect(viewModel.details.count == 1)
    }

    @Test func choosingTheOtherSlotsSiteSwaps() async {
        let viewModel = await loaded("giza", "ur")

        viewModel.choose("ur", for: .first)

        #expect(viewModel.id(.first) == "ur")
        #expect(viewModel.id(.second) == "giza")
    }

    @Test func swap() async {
        let viewModel = await loaded("giza", nil)

        viewModel.swap()

        #expect(viewModel.id(.first) == nil)
        #expect(viewModel.id(.second) == "giza")
    }

    @Test func loadFailure() async {
        let viewModel = SiteComparisonViewModel(
            firstID: "giza",
            secondID: "ur",
            scale: DeepTimeScale(currentYear: 2026),
            placeService: MockPlaceService(behavior: .failure(.network))
        )

        await viewModel.load()

        #expect(viewModel.state == .failed(.network))
        #expect(viewModel.comparison == nil)
    }
}
