//
//  PilgrimPreviewData.swift
//  ancientPlaces
//

#if DEBUG
import Foundation

/// Sample journeys for component previews.
extension PilgrimJourneyState {
    static func preview(
        steps: Int = 46_760,
        length: JourneyLength = .standard,
        todaySteps: Int = 6_812,
        daysOnTheRoad: Int = 6,
        hint: PilgrimStepsHint? = nil
    ) -> PilgrimJourneyState {
        let route = HardcodedPilgrimContentService.silkRoad
        let progress = PilgrimProgress(plan: PilgrimRoutePlan(route: route, length: length), walkedSteps: steps)
        let start = Date.now.addingTimeInterval(-Double(daysOnTheRoad - 1) * 86_400)
        let reached = progress.reachedWaypointIDs.enumerated().map { index, id in
            JourneyRecord.ReachedWaypoint(waypointID: id, reachedAt: start.addingTimeInterval(Double(index) * 86_400))
        }
        let journey = JourneyRecord(
            id: UUID(),
            routeID: route.id,
            length: length,
            startDate: start,
            reached: reached,
            completedAt: progress.isComplete ? .now : nil
        )
        return PilgrimJourneyState(
            journey: journey,
            progress: progress,
            todaySteps: todaySteps,
            daysOnTheRoad: daysOnTheRoad,
            stepsHint: hint
        )
    }

    static var previewComplete: PilgrimJourneyState {
        preview(steps: JourneyLength.standard.totalSteps, todaySteps: 9_120, daysOnTheRoad: 23)
    }
}
#endif
