//
//  AppRouterTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

@MainActor
struct AppRouterTests {
    @Test func presentAndDismissSheet() {
        let router = AppRouter()
        #expect(router.sheet == nil)

        router.present(.placeDetail(id: "giza"))
        #expect(router.sheet == .placeDetail(id: "giza"))

        router.dismissModal()
        #expect(router.sheet == nil)
    }

    @Test func pushAndPop() {
        let router = AppRouter()

        router.push(.placeDetail(id: "giza"))
        router.push(.placeDetail(id: "stonehenge"))
        #expect(router.stack(for: .explore).path.count == 2)

        router.pop()
        #expect(router.stack(for: .explore).path == [.placeDetail(id: "giza")])

        router.popToRoot()
        #expect(router.stack(for: .explore).path.isEmpty)
    }

    @Test func deepLinkParsesPlace() throws {
        let url = try #require(URL(string: "ancientplaces://place/stonehenge"))
        let link = try #require(DeepLink(url: url))

        #expect(link.tab == .explore)
        #expect(link.sheet == .placeDetail(id: "stonehenge"))
        #expect(link.routes.isEmpty)
    }

    @Test(arguments: [
        "https://place/giza",
        "otherapp://place/giza",
        "ancientplaces://place",
        "ancientplaces://religion",
        "ancientplaces://religion?people=egyptians",
        "ancientplaces://settings/giza",
        "ancientplaces://"
    ])
    func deepLinkRejectsInvalid(_ string: String) throws {
        let url = try #require(URL(string: string))
        #expect(DeepLink(url: url) == nil)
    }

    @Test func handleDeepLinkOpensSheet() throws {
        let router = AppRouter()

        router.handle(try #require(URL(string: "ancientplaces://place/giza")))
        #expect(router.sheet == .placeDetail(id: "giza"))

        router.handle(try #require(URL(string: "ancientplaces://place/stonehenge")))
        #expect(router.sheet == .placeDetail(id: "stonehenge"))
    }

    @Test func deepLinkOpensSearch() throws {
        let router = AppRouter()
        router.present(.placeDetail(id: "giza"))

        router.handle(try #require(URL(string: "ancientplaces://search")))

        #expect(router.sheet == .search)
    }

    @Test func deepLinkOpensCompareSites() throws {
        let bothURL = try #require(URL(string: "ancientplaces://compare/goboklitepe/stonehenge"))
        let oneURL = try #require(URL(string: "ancientplaces://compare/giza"))
        let noneURL = try #require(URL(string: "ancientplaces://compare"))

        #expect(DeepLink(url: bothURL)?.sheet == .compareSites(firstID: "goboklitepe", secondID: "stonehenge"))
        #expect(DeepLink(url: oneURL)?.sheet == .compareSites(firstID: "giza", secondID: nil))
        #expect(DeepLink(url: noneURL) == nil)
    }

    @Test func deepLinkParsesReligion() throws {
        let url = try #require(URL(string: "ancientplaces://religion/egyptian"))
        let link = try #require(DeepLink(url: url))

        #expect(link.tab == .explore)
        #expect(link.sheet == .religionDetail(id: "egyptian", peopleID: nil, placeID: nil))
        #expect(link.routes.isEmpty)
    }

    @Test func deepLinkParsesReligionWithBackTargets() throws {
        let url = try #require(URL(string: "ancientplaces://Religion/sumerian?people=sumerians&place=ur"))
        let link = try #require(DeepLink(url: url))

        #expect(link.sheet == .religionDetail(id: "sumerian", peopleID: "sumerians", placeID: "ur"))
    }

    @Test func deepLinkIgnoresEmptyReligionQueryValues() throws {
        let url = try #require(URL(string: "ancientplaces://religion/minoan?people=&place=&other=x"))
        let link = try #require(DeepLink(url: url))

        #expect(link.sheet == .religionDetail(id: "minoan", peopleID: nil, placeID: nil))
    }

    @Test func handleDeepLinkOpensReligionSheet() throws {
        let router = AppRouter()
        router.present(.placeDetail(id: "giza"))

        router.handle(try #require(URL(string: "ancientplaces://religion/malta?people=maltaTempleBuilders&place=ggantija")))

        #expect(router.selectedTab == .explore)
        #expect(router.sheet == .religionDetail(id: "malta", peopleID: "maltaTempleBuilders", placeID: "ggantija"))
    }

    @Test func tabsAreExploreAndPilgrim() {
        #expect(AppTab.allCases == [.explore, .pilgrim])
        #expect(AppTab.pilgrim.icon == "figure.walk")

        let router = AppRouter()
        router.select(.pilgrim)
        #expect(router.selectedTab == .pilgrim)
        #expect(router.stack(for: .pilgrim).path.isEmpty)
    }

    @Test func deepLinkParsesPilgrim() throws {
        let tabOnlyURL = try #require(URL(string: "ancientplaces://pilgrim"))
        let withRouteURL = try #require(URL(string: "ancientplaces://Pilgrim/silkRoad"))
        let tabOnly = try #require(DeepLink(url: tabOnlyURL))
        let withRoute = try #require(DeepLink(url: withRouteURL))

        #expect(tabOnly.tab == .pilgrim)
        #expect(tabOnly.sheet == nil)
        #expect(tabOnly.pilgrimRouteID == nil)
        #expect(withRoute.tab == .pilgrim)
        #expect(withRoute.sheet == nil)
        #expect(withRoute.pilgrimRouteID == "silkRoad")
    }

    @Test func handlePilgrimDeepLinkSelectsTabAndLeavesPrimerToTheTab() throws {
        let router = AppRouter()
        router.present(.placeDetail(id: "giza"))

        router.handle(try #require(URL(string: "ancientplaces://pilgrim/silkRoad")))

        #expect(router.selectedTab == .pilgrim)
        #expect(router.sheet == nil)
        #expect(router.pendingPilgrimRouteID == "silkRoad")

        router.handle(try #require(URL(string: "ancientplaces://place/giza")))
        #expect(router.selectedTab == .explore)
        #expect(router.pendingPilgrimRouteID == nil)
    }

    @Test func presentsPilgrimSheets() {
        let router = AppRouter()

        router.present(.pilgrimPrimer(routeID: "silkRoad"))
        #expect(router.sheet == .pilgrimPrimer(routeID: "silkRoad"))

        router.present(.pilgrimStory(routeID: "silkRoad", waypointIDs: ["silkRoad.lanzhou", "silkRoad.dunhuang"]))
        #expect(router.sheet == .pilgrimStory(routeID: "silkRoad", waypointIDs: ["silkRoad.lanzhou", "silkRoad.dunhuang"]))
    }

    @Test func handleInvalidDeepLinkChangesNothing() throws {
        let router = AppRouter()
        router.present(.placeDetail(id: "giza"))

        router.handle(try #require(URL(string: "ancientplaces://nope/giza")))

        #expect(router.sheet == .placeDetail(id: "giza"))
    }
}

@MainActor
struct PeopleSheetRoutingTests {
    @Test func presentsPeopleSheetAndReturnsToPlace() {
        let router = AppRouter()

        router.present(.peopleDetail(id: "egyptians", placeID: "giza"))
        #expect(router.sheet == .peopleDetail(id: "egyptians", placeID: "giza"))

        router.present(.placeDetail(id: "giza"))
        #expect(router.sheet == .placeDetail(id: "giza"))
    }
}
