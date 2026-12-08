//
//  HardcodedPilgrimContentTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct HardcodedPilgrimContentTests {
    @Test func routeIDsAreUnique() {
        let ids = HardcodedPilgrimContentService.routes.map(\.id)

        #expect(Set(ids).count == ids.count)
    }

    @Test func waypointIDsAreUniqueAndPrefixedWithTheRoute() {
        let routes = HardcodedPilgrimContentService.routes
        let ids = routes.flatMap { $0.waypoints.map(\.id) }

        #expect(Set(ids).count == ids.count)
        for route in routes {
            #expect(route.waypoints.allSatisfy { $0.id.hasPrefix("\(route.id).") })
        }
    }

    @Test func everyRouteMatchesAHistoricRoute() {
        let historicIDs = Set(HardcodedMapLayerService.routes.map(\.id))

        #expect(HardcodedPilgrimContentService.routes.allSatisfy { historicIDs.contains($0.id) })
    }

    @Test func silkRoadCoordinatesMatchTheMap() {
        let mapPoints = HardcodedMapLayerService.silkRoad.legs.flatMap(\.points)

        #expect(HardcodedPilgrimContentService.silkRoad.waypoints.map(\.point) == mapPoints)
    }

    @Test func shipsThreeRoutesInPickerOrder() {
        #expect(HardcodedPilgrimContentService.routes.map(\.id) == ["silkRoad", "tinRoute", "austronesian"])
    }

    @Test func everyWaypointHasAStory() {
        let missing = HardcodedPilgrimContentService.routes.flatMap(\.waypoints).filter { $0.story == nil }.map(\.id)

        #expect(missing.isEmpty)
    }

    @Test func storiesAreDistinctAndHaveTwoToFourParagraphs() {
        let stories = HardcodedPilgrimContentService.routes.flatMap(\.waypoints).compactMap(\.story).map { String(localized: $0) }

        #expect(Set(stories).count == stories.count)
        for story in stories {
            let paragraphs = story.components(separatedBy: "\n\n")
            #expect((2...4).contains(paragraphs.count), "\(story.prefix(40))")
        }
    }

    @Test func tinRouteCoordinatesMatchTheMap() {
        let mapPoints = HardcodedMapLayerService.tinRoute.legs.flatMap(\.points)

        #expect(HardcodedPilgrimContentService.tinRoute.waypoints.map(\.point) == mapPoints)
    }

    /// The map's Austronesian route branches; the pilgrim walks one linear path along its legs.
    @Test func austronesianPathFollowsTheMapLegs() {
        let legs = HardcodedMapLayerService.austronesian.legs.map(\.points)
        let expected = legs[0] + legs[1].dropFirst() + legs[2].dropFirst() + legs[4].dropFirst()
        let waypoints = HardcodedPilgrimContentService.austronesian.waypoints

        #expect(waypoints.count == 13)
        #expect(waypoints.map(\.point) == Array(expected))
        #expect(waypoints.first?.id == "austronesian.taiwan")
        #expect(waypoints.last?.id == "austronesian.hawaii")
    }

    @Test func routesTakeKindAndYearsFromTheMap() {
        for route in HardcodedPilgrimContentService.routes {
            let historic = HardcodedMapLayerService.routes.first { $0.id == route.id }
            #expect(historic?.kind == route.kind)
            #expect(historic.map { $0.startYear...$0.endYear } == route.years)
        }
    }

    @Test func everyPlaceIDExists() {
        let placeIDs = Set(HardcodedPlaceService.places.map(\.id))
        let linked = HardcodedPilgrimContentService.routes.flatMap(\.waypoints).compactMap(\.placeID)

        #expect(linked.allSatisfy { placeIDs.contains($0) })
    }

    @Test func silkRoadIsAbout6809Km() {
        #expect(abs(HardcodedPilgrimContentService.silkRoad.realDistanceKm - 6_809) < 5)
    }

    @Test func tinRouteIsAbout5726Km() {
        #expect(abs(HardcodedPilgrimContentService.tinRoute.realDistanceKm - 5_726) < 5)
    }

    /// Crosses the antimeridian once (Fiji → Tonga); a long-way-round bug would add ~38,000 km.
    @Test func austronesianIsAbout17073Km() {
        #expect(abs(HardcodedPilgrimContentService.austronesian.realDistanceKm - 17_073) < 10)
    }

    @Test func serviceFindsEveryRouteByID() async throws {
        let service = HardcodedPilgrimContentService()

        #expect(try await service.route(id: "tinRoute").waypoints.count == 10)
        #expect(try await service.route(id: "austronesian").waypoints.count == 13)
    }

    @Test func serviceFindsRouteByID() async throws {
        let route = try await HardcodedPilgrimContentService().route(id: "silkRoad")

        #expect(route.waypoints.count == 10)
    }

    @Test func unknownRouteIsNotFound() async {
        await #expect(throws: AppError.notFound) {
            try await HardcodedPilgrimContentService().route(id: "atlantis")
        }
    }

    @Test func mockFailurePropagates() async {
        let service = MockPilgrimContentService(behavior: .failure(.notFound))

        await #expect(throws: AppError.notFound) {
            try await service.fetchRoutes()
        }
    }
}
