//
//  LegCostTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct LegCostTests {
    private let silkRoad = HardcodedPilgrimContentService.silkRoad

    @Test(arguments: JourneyLength.allCases)
    func legsSumToTotal(length: JourneyLength) {
        let plan = PilgrimRoutePlan(route: silkRoad, length: length)

        #expect(plan.legCosts.count == silkRoad.waypoints.count - 1)
        #expect(plan.legCosts.reduce(0, +) == length.totalSteps)
        #expect(plan.cumulativeSteps.first == 0)
        #expect(plan.cumulativeSteps.last == length.totalSteps)
    }

    @Test(arguments: JourneyLength.allCases)
    func everyLegCostsAtLeastTheMinimum(length: JourneyLength) {
        let plan = PilgrimRoutePlan(route: silkRoad, length: length)

        #expect(plan.legCosts.allSatisfy { $0 >= LegCost.minimumCost })
    }

    @Test(arguments: JourneyLength.allCases)
    func legsAreRoundedTo500(length: JourneyLength) {
        let plan = PilgrimRoutePlan(route: silkRoad, length: length)

        #expect(plan.legCosts.allSatisfy { $0 % LegCost.roundingStep == 0 })
    }

    @Test func silkRoadStandardBlendsEqualAndDistanceShares() {
        let costs = PilgrimRoutePlan(route: silkRoad, length: .standard).legCosts
        let shortest = costs.min() ?? 0
        let longest = costs.max() ?? 0

        // Palmyra → Antioch (last leg, takes the rounding remainder) and Dunhuang → Kashgar.
        #expect(abs(shortest - 15_000) <= 1_000)
        #expect(longest == 34_500)
        #expect(costs[2] == longest)
        #expect(costs[8] == shortest)
    }

    @Test func roundingGoesToNearest500() {
        #expect(LegCost.rounded(15_011) == 15_000)
        #expect(LegCost.rounded(15_250) == 15_500)
        #expect(LegCost.rounded(15_249) == 15_000)
    }

    @Test func tinyLegIsRaisedToMinimum() {
        let costs = LegCost.costs(legKm: [1, 1_000, 1_000, 1_000], totalSteps: 100_000)

        #expect(costs[0] == LegCost.minimumCost)
        #expect(costs.reduce(0, +) == 100_000)
    }

    @Test func equalLegsSplitEvenly() {
        #expect(LegCost.costs(legKm: [100, 100, 100, 100], totalSteps: 200_000) == [50_000, 50_000, 50_000, 50_000])
    }

    @Test func noLegsCostNothing() {
        #expect(LegCost.costs(legKm: [], totalSteps: 200_000).isEmpty)
    }

    @Test func greatCircleDistance() {
        // One degree of latitude on a 6,371 km sphere.
        let km = LegCost.distanceKm(from: MapPoint(0, 0), to: MapPoint(1, 0))

        #expect(abs(km - 111.19) < 0.01)
    }

    @Test func distanceTakesTheShortWayAcrossTheAntimeridian() {
        let km = LegCost.distanceKm(from: MapPoint(0, 179.5), to: MapPoint(0, -179.5))

        #expect(abs(km - 111.19) < 0.01)
    }

    @Test func fijiToTongaIsAbout812Km() {
        // Fiji → Tonga, the Austronesian leg over 180°: about 812 km, not most of the way round the Earth.
        let km = LegCost.distanceKm(from: MapPoint(-17.70, 178.00), to: MapPoint(-21.20, -175.20))

        #expect(abs(km - 812) < 5)
    }

    @Test func antimeridianDistanceIsSymmetric() {
        let east = MapPoint(-17.70, 178.00)
        let west = MapPoint(-21.20, -175.20)

        #expect(abs(LegCost.distanceKm(from: east, to: west) - LegCost.distanceKm(from: west, to: east)) < 0.000_1)
    }

    @Test(arguments: HardcodedPilgrimContentService.routes.map(\.id), JourneyLength.allCases)
    func everyRoutePlanSumsToTheTotal(routeID: String, length: JourneyLength) throws {
        let route = try #require(HardcodedPilgrimContentService.routes.first { $0.id == routeID })
        let plan = PilgrimRoutePlan(route: route, length: length)

        #expect(plan.legCosts.reduce(0, +) == length.totalSteps)
        #expect(plan.legCosts.allSatisfy { $0 >= LegCost.minimumCost && $0 % LegCost.roundingStep == 0 })
    }
}
