//
//  MapLayerTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct MapLayerTests {
    // MARK: Antimeridian

    @Test func lineWithoutCrossingStaysWhole() {
        let line = [MapPoint(0, 10), MapPoint(5, 20), MapPoint(10, 30)]

        #expect(MapPoint.segments(splittingAtAntimeridian: line) == [line])
    }

    @Test func eastwardCrossingSplitsAt180() {
        let segments = MapPoint.segments(splittingAtAntimeridian: [MapPoint(-10, 170), MapPoint(-20, -170)])

        #expect(segments == [
            [MapPoint(-10, 170), MapPoint(-15, 180)],
            [MapPoint(-15, -180), MapPoint(-20, -170)]
        ])
    }

    @Test func westwardCrossingSplitsAt180() {
        let segments = MapPoint.segments(splittingAtAntimeridian: [MapPoint(-20, -170), MapPoint(-10, 170)])

        #expect(segments == [
            [MapPoint(-20, -170), MapPoint(-15, -180)],
            [MapPoint(-15, 180), MapPoint(-10, 170)]
        ])
    }

    @Test func emptyLineHasNoSegments() {
        #expect(MapPoint.segments(splittingAtAntimeridian: []).isEmpty)
    }

    // MARK: Routes

    @Test func routesHiddenToday() {
        for route in HardcodedMapLayerService.routes {
            #expect(!route.isVisible(at: nil))
            #expect(route.lines(at: nil).isEmpty)
        }
    }

    @Test func silkRouteYears() {
        let route = HardcodedMapLayerService.silkRoad

        #expect(!route.isVisible(at: -500))
        #expect(route.isVisible(at: 0))
        #expect(route.isVisible(at: 1_000))
        #expect(!route.isVisible(at: 1_500))
    }

    @Test func tinRouteIsBronzeAge() {
        let route = HardcodedMapLayerService.tinRoute

        #expect(route.isVisible(at: -2_500))
        #expect(route.isVisible(at: -1_000))
        #expect(!route.isVisible(at: -500))
    }

    @Test func austronesianVoyagesGrowLegByLeg() {
        let route = HardcodedMapLayerService.austronesian

        #expect(route.lines(at: -3_000).isEmpty)
        let early = route.lines(at: -2_000)
        let lapita = route.lines(at: -1_000)
        let polynesia = route.lines(at: 1_000)

        #expect(early.count == 1)
        #expect(lapita.count > early.count)
        #expect(polynesia.count > lapita.count)
        #expect(route.lines(at: 2_000).isEmpty)
    }

    @Test func pacificLegsNeverJumpAcrossTheMap() {
        for line in HardcodedMapLayerService.austronesian.lines(at: 1_000) {
            for (a, b) in zip(line, line.dropFirst()) {
                #expect(abs(a.longitude - b.longitude) <= 180)
            }
        }
    }

    // MARK: Overlays

    @Test func overlaysHiddenToday() {
        for overlay in HardcodedMapLayerService.overlays {
            #expect(!overlay.isVisible(at: nil))
        }
    }

    @Test func doggerlandDrownedBy6000BCE() {
        let overlay = HardcodedMapLayerService.doggerland

        #expect(overlay.isVisible(at: -10_000))
        #expect(overlay.isVisible(at: -6_500))
        #expect(!overlay.isVisible(at: -6_000))
    }

    @Test func greenSaharaDuringHumidPeriod() {
        let overlay = HardcodedMapLayerService.greenSahara

        #expect(!overlay.isVisible(at: -9_500))
        #expect(overlay.isVisible(at: -5_000))
        #expect(!overlay.isVisible(at: -3_000))
    }

    // MARK: Data

    @Test func allPointsAreValidCoordinates() {
        let routePoints = HardcodedMapLayerService.routes.flatMap { $0.legs.flatMap(\.points) + [$0.labelPoint] }
        let overlayPoints = HardcodedMapLayerService.overlays.flatMap { $0.outline + [$0.labelPoint] }

        for point in routePoints + overlayPoints {
            #expect((-90...90).contains(point.latitude))
            #expect((-180...180).contains(point.longitude))
        }
    }

    @Test func shapesHaveEnoughPoints() {
        for route in HardcodedMapLayerService.routes {
            for leg in route.legs { #expect(leg.points.count >= 2) }
        }
        for overlay in HardcodedMapLayerService.overlays {
            #expect(overlay.outline.count >= 3)
        }
    }

    @Test func idsAreUnique() {
        let ids = HardcodedMapLayerService.routes.map(\.id) + HardcodedMapLayerService.overlays.map(\.id)

        #expect(Set(ids).count == ids.count)
    }
}
