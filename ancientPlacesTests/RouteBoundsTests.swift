//
//  RouteBoundsTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct RouteBoundsTests {
    @Test func emptyHasNoBounds() {
        #expect(RouteBounds(points: []) == nil)
    }

    @Test func boxesPointsWithPadding() throws {
        let bounds = try #require(RouteBounds(points: [MapPoint(10, 20), MapPoint(30, 60)], padding: 1))

        #expect(bounds.center == MapPoint(20, 40))
        #expect(bounds.latitudeDelta == 20)
        #expect(bounds.longitudeDelta == 40)
    }

    @Test func pacificRouteIsFramedOverTheAntimeridian() throws {
        let points = HardcodedPilgrimContentService.austronesian.waypoints.map(\.point)
        let bounds = try #require(RouteBounds(points: points, padding: 1))

        // 121°E (Taiwan) to 149.4°W (Society Islands) the short way: about 89.6° wide, centred east of 160°E.
        #expect(abs(bounds.longitudeDelta - 89.6) < 0.01)
        #expect(abs(bounds.center.longitude - 165.8) < 0.01)
        #expect(RouteBounds.crossesAntimeridian(points))
    }

    @Test func centreLongitudeIsNormalized() throws {
        let bounds = try #require(RouteBounds(points: [MapPoint(0, 170), MapPoint(0, -150)], padding: 1))

        #expect(abs(bounds.center.longitude - -170) < 0.000_1)
        #expect(abs(bounds.longitudeDelta - 40) < 0.000_1)
    }

    @Test func silkRoadDoesNotCrossTheAntimeridian() {
        #expect(!RouteBounds.crossesAntimeridian(HardcodedPilgrimContentService.silkRoad.waypoints.map(\.point)))
    }
}
