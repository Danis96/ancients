//
//  JourneyMap.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Whole route in grey, walked part in the accent, stops and the pilgrim.
/// Non-interactive so the page scrolls over it; VoiceOver reads one summary.
/// The marker jumps to its new place on each update (no glide), so Reduce Motion needs nothing extra.
struct JourneyMap: View {
    let journey: PilgrimJourneyState

    var body: some View {
        Map(initialPosition: journey.route.initialMapPosition, interactionModes: []) {
            // Lines are split at the antimeridian (Austronesian Fiji → Tonga), so none wraps the globe.
            ForEach(Array(journey.route.mapLines.enumerated()), id: \.offset) { _, line in
                MapPolyline(coordinates: line.map(\.coordinate))
                    .stroke(Color(.systemGray3), style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
            }
            ForEach(Array(MapPoint.segments(splittingAtAntimeridian: journey.walkedPath).enumerated()), id: \.offset) { _, line in
                MapPolyline(coordinates: line.map(\.coordinate))
                    .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
            }
            ForEach(journey.stops) { stop in
                Annotation(stop.waypoint.name, coordinate: stop.waypoint.point.coordinate, anchor: .center) {
                    StopDot(status: stop.status)
                }
                .annotationTitles(labelledIDs.contains(stop.id) ? .automatic : .hidden)
            }
            Annotation(coordinate: journey.progress.position.coordinate, anchor: .center) {
                PilgrimMarker()
            } label: {
                EmptyView()
            }
        }
        .mapStyle(.standard(elevation: .flat, emphasis: .muted, pointsOfInterest: .excludingAll))
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isImage)
        .accessibilityLabel(Text(accessibilityLabel))
    }

    /// Names on the map: both ends of the route and of the current leg.
    private var labelledIDs: Set<PilgrimWaypoint.ID> {
        let waypoints = journey.route.waypoints
        return Set([waypoints.first, waypoints.last, journey.legStart, journey.progress.nextWaypoint].compactMap { $0?.id })
    }

    private var accessibilityLabel: LocalizedStringResource {
        let percent = journey.progress.percentComplete.formatted(.percent.precision(.fractionLength(0)))
        let from = journey.legStart.map { String(localized: $0.name) } ?? ""
        let to = journey.progress.nextWaypoint.map { String(localized: $0.name) } ?? from
        return L10n.Pilgrim.Journey.mapLabel(String(localized: journey.route.name), percent, from, to)
    }
}

/// Filled = reached, ringed = next, small hollow = locked.
private struct StopDot: View {
    let status: PilgrimStop.Status

    var body: some View {
        switch status {
        case .reached:
            Circle()
                .fill(Color.accentColor)
                .overlay { Circle().strokeBorder(.white, lineWidth: 2) }
                .frame(width: 14, height: 14)
        case .next:
            Circle()
                .fill(.background)
                .overlay { Circle().strokeBorder(Color.accentColor, lineWidth: 2.5) }
                .frame(width: 14, height: 14)
        case .locked:
            Circle()
                .fill(.background)
                .overlay { Circle().strokeBorder(Color(.systemGray2), lineWidth: 2) }
                .frame(width: 10, height: 10)
        }
    }
}

/// `figure.walk` in an accent circle with a white ring.
private struct PilgrimMarker: View {
    var body: some View {
        Image(systemName: "figure.walk")
            .font(.system(size: 13, weight: .bold))
            .foregroundStyle(.white)
            .frame(width: 26, height: 26)
            .background(Color.accentColor, in: .circle)
            .overlay { Circle().strokeBorder(.white, lineWidth: 2.5) }
            .shadow(color: .black.opacity(0.2), radius: 2, y: 1)
    }
}

#Preview {
    JourneyMap(journey: .preview())
        .frame(height: 300)
}

#Preview("Dark") {
    JourneyMap(journey: .preview(steps: 120_000))
        .frame(height: 300)
        .preferredColorScheme(.dark)
}
