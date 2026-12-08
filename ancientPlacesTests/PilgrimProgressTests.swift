//
//  PilgrimProgressTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct PilgrimProgressTests {
    private let plan = PilgrimRoutePlan(route: HardcodedPilgrimContentService.silkRoad, length: .standard)
    private var ids: [PilgrimWaypoint.ID] { plan.route.waypoints.map(\.id) }

    @Test func zeroStepsIsOnTheFirstLeg() {
        let progress = PilgrimProgress(plan: plan, walkedSteps: 0)

        #expect(progress.currentLegIndex == 0)
        #expect(progress.fractionInLeg == 0)
        #expect(progress.stepsToNext == plan.legCosts[0])
        #expect(progress.percentComplete == 0)
        #expect(progress.reachedWaypointIDs == [ids[0]])
        #expect(progress.position == plan.route.waypoints[0].point)
        #expect(progress.nextWaypoint?.id == ids[1])
        #expect(!progress.isComplete)
    }

    @Test func negativeStepsCountAsZero() {
        let progress = PilgrimProgress(plan: plan, walkedSteps: -50)

        #expect(progress.walkedSteps == 0)
        #expect(progress.currentLegIndex == 0)
    }

    @Test func oneStepShortDoesNotUnlock() {
        let progress = PilgrimProgress(plan: plan, walkedSteps: plan.cumulativeSteps[1] - 1)

        #expect(progress.reachedWaypointIDs == [ids[0]])
        #expect(progress.stepsToNext == 1)
    }

    @Test func exactBoundaryUnlocks() {
        let progress = PilgrimProgress(plan: plan, walkedSteps: plan.cumulativeSteps[1])

        #expect(progress.reachedWaypointIDs == Array(ids.prefix(2)))
        #expect(progress.currentLegIndex == 1)
        #expect(progress.fractionInLeg == 0)
        #expect(progress.stepsToNext == plan.legCosts[1])
        #expect(progress.position == plan.route.waypoints[1].point)
    }

    @Test func severalWaypointsUnlockAtOnce() {
        let progress = PilgrimProgress(plan: plan, walkedSteps: plan.cumulativeSteps[4] + 10)

        #expect(progress.reachedWaypointIDs == Array(ids.prefix(5)))
        #expect(progress.currentLegIndex == 4)
        #expect(progress.nextWaypoint?.id == ids[5])
    }

    @Test(arguments: [0, 1, 50_000])
    func totalOrMoreCompletes(extra: Int) {
        let progress = PilgrimProgress(plan: plan, walkedSteps: plan.totalSteps + extra)

        #expect(progress.isComplete)
        #expect(progress.reachedWaypointIDs == ids)
        #expect(progress.currentLegIndex == plan.legCosts.count - 1)
        #expect(progress.fractionInLeg == 1)
        #expect(progress.stepsToNext == 0)
        #expect(progress.percentComplete == 1)
        #expect(progress.position == plan.route.waypoints[ids.count - 1].point)
        #expect(progress.nextWaypoint == nil)
    }

    @Test func positionIsInterpolatedAlongTheLeg() {
        let halfway = plan.cumulativeSteps[2] + plan.legCosts[2] / 2
        let progress = PilgrimProgress(plan: plan, walkedSteps: halfway)
        let start = plan.route.waypoints[2].point
        let end = plan.route.waypoints[3].point

        #expect(progress.currentLegIndex == 2)
        #expect(abs(progress.fractionInLeg - 0.5) < 0.000_1)
        #expect(abs(progress.position.latitude - (start.latitude + end.latitude) / 2) < 0.000_1)
        #expect(abs(progress.position.longitude - (start.longitude + end.longitude) / 2) < 0.000_1)
    }

    @Test func percentFollowsTotalSteps() {
        let progress = PilgrimProgress(plan: plan, walkedSteps: plan.totalSteps / 4)

        #expect(abs(progress.percentComplete - 0.25) < 0.000_1)
    }

    @Test func interpolationTakesTheShortWayAcrossTheAntimeridian() {
        let point = PilgrimProgress.interpolate(from: MapPoint(0, 170), to: MapPoint(10, -170), fraction: 0.75)

        #expect(abs(point.latitude - 7.5) < 0.000_1)
        #expect(abs(point.longitude - -175) < 0.000_1)
    }

    @Test func austronesianPositionCrossesTheAntimeridianBetweenFijiAndTonga() throws {
        let route = HardcodedPilgrimContentService.austronesian
        let plan = PilgrimRoutePlan(route: route, length: .standard)
        let fiji = try #require(route.waypoints.firstIndex { $0.id == "austronesian.fiji" })
        let midLeg = plan.cumulativeSteps[fiji] + plan.legCosts[fiji] / 2

        let progress = PilgrimProgress(plan: plan, walkedSteps: midLeg)

        #expect(progress.currentLegIndex == fiji)
        // Fiji 178°E → Tonga 175.2°W: halfway is just past 180°, near -178.6°, never near 0°.
        #expect(abs(progress.position.longitude) > 178)
        #expect(progress.position.longitude >= -180 && progress.position.longitude < 180)
        #expect(progress.position.latitude < -17.7 && progress.position.latitude > -21.2)
    }

    @Test func walkedPathAcrossTheAntimeridianSplitsIntoTwoLines() throws {
        let route = HardcodedPilgrimContentService.austronesian
        let plan = PilgrimRoutePlan(route: route, length: .standard)
        let tonga = try #require(route.waypoints.firstIndex { $0.id == "austronesian.tonga" })
        let progress = PilgrimProgress(plan: plan, walkedSteps: plan.cumulativeSteps[tonga] + 1)
        let path = route.waypoints.prefix(progress.currentLegIndex + 1).map(\.point) + [progress.position]

        let lines = MapPoint.segments(splittingAtAntimeridian: path)

        #expect(lines.count == 2)
        #expect(lines.allSatisfy { line in zip(line, line.dropFirst()).allSatisfy { abs($1.longitude - $0.longitude) <= 180 } })
    }
}
