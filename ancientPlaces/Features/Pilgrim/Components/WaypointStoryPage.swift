//
//  WaypointStoryPage.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// One reached stop: map of the place, "Stop 3 of 10 · Reached Dec 5", name, story.
/// A waypoint without a story (`story == nil`, e.g. new content) shows a calm "coming soon" note.
struct WaypointStoryPage: View {
    let waypoint: PilgrimWaypoint
    let overline: LocalizedStringResource

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hasAppeared = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // The catalog has no photo of any stop yet, so the header is a map of the place.
                StopMap(waypoint: waypoint)
                    .frame(height: 230)
                VStack(alignment: .leading, spacing: Spacing.s) {
                    Label {
                        Text(overline)
                            .font(.footnote.weight(.semibold))
                            .textCase(.uppercase)
                    } icon: {
                        Image(systemName: "checkmark.circle.fill")
                            .symbolEffect(.bounce, value: hasAppeared)
                    }
                    .foregroundStyle(.tint)
                    Text(waypoint.name)
                        .font(.system(.largeTitle, design: .rounded, weight: .bold))
                        .accessibilityAddTraits(.isHeader)
                    if let story = waypoint.story {
                        Text(story)
                            .padding(.top, Spacing.s)
                    } else {
                        StoryComingSoon()
                            .padding(.top, Spacing.s)
                    }
                }
                .padding(Spacing.m)
            }
        }
        .onAppear {
            // One bounce on the checkmark when the page first shows; none with Reduce Motion.
            if !reduceMotion { hasAppeared = true }
        }
    }
}

/// Non-interactive map centred on the stop.
private struct StopMap: View {
    let waypoint: PilgrimWaypoint

    var body: some View {
        Map(initialPosition: .region(region), interactionModes: []) {
            Annotation(waypoint.name, coordinate: waypoint.point.coordinate, anchor: .center) {
                Image(systemName: "checkmark")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white)
                    .frame(width: 24, height: 24)
                    .background(Color.accentColor, in: .circle)
                    .overlay { Circle().strokeBorder(.white, lineWidth: 2) }
            }
            .annotationTitles(.hidden)
        }
        .mapStyle(.standard(elevation: .flat, emphasis: .muted, pointsOfInterest: .excludingAll))
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var region: MKCoordinateRegion {
        MKCoordinateRegion(center: waypoint.point.coordinate, span: MKCoordinateSpan(latitudeDelta: 6, longitudeDelta: 6))
    }
}

/// Stand-in until the stop's story is written.
private struct StoryComingSoon: View {
    var body: some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                Text(L10n.Pilgrim.Story.comingSoonTitle)
                    .font(.headline)
                Text(L10n.Pilgrim.Story.comingSoon)
                    .foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: "book.closed")
                .foregroundStyle(.secondary)
        }
        .padding(Spacing.m)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground), in: .rect(cornerRadius: 12))
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    WaypointStoryPage(
        waypoint: HardcodedPilgrimContentService.silkRoad.waypoints[2],
        overline: L10n.Pilgrim.Story.stopReached(3, 10, Date.now.formatted(.dateTime.month(.abbreviated).day()))
    )
}

#Preview("Dark, AX5") {
    WaypointStoryPage(
        waypoint: HardcodedPilgrimContentService.silkRoad.waypoints[7],
        overline: L10n.Pilgrim.Story.stop(8, 10)
    )
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
