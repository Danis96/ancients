//
//  RoutePickerCard.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// A walkable route: small map, name, stats and "Begin Journey".
struct RoutePickerCard: View {
    let route: PilgrimRoute
    let onBegin: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RouteThumbnailMap(route: route)
                .frame(height: 150)
            VStack(alignment: .leading, spacing: Spacing.s) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(route.overline)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                    Text(route.name)
                        .font(.system(.title2, design: .rounded, weight: .bold))
                        .accessibilityAddTraits(.isHeader)
                    if let start = route.waypoints.first, let end = route.waypoints.last {
                        Text(L10n.Pilgrim.fromTo(String(localized: start.name), String(localized: end.name)))
                            .foregroundStyle(.secondary)
                    }
                }
                Divider()
                    .padding(.vertical, 4)
                PilgrimStatsRow(stats: stats, alignment: .leading)
                Button(action: onBegin) {
                    Label {
                        Text(L10n.Pilgrim.Primer.begin)
                    } icon: {
                        Image(systemName: "figure.walk")
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.top, Spacing.s)
            }
            .padding(Spacing.m)
        }
    }

    private var stats: [PilgrimStat] {
        let weeks = JourneyLength.estimatedWeeksRange
        return [
            PilgrimStat(title: L10n.Pilgrim.Stats.stops, value: Text(route.waypoints.count, format: .number)),
            PilgrimStat(title: L10n.Pilgrim.Stats.distance, value: Text(route.distanceText)),
            PilgrimStat(title: L10n.Pilgrim.Length.label, value: Text(L10n.Pilgrim.Picker.weeksRange(weeks.lowerBound, weeks.upperBound)))
        ]
    }
}

/// Non-interactive map of the whole route with its two ends.
private struct RouteThumbnailMap: View {
    let route: PilgrimRoute

    var body: some View {
        Map(initialPosition: route.initialMapPosition, interactionModes: []) {
            ForEach(Array(route.mapLines.enumerated()), id: \.offset) { _, line in
                MapPolyline(coordinates: line.map(\.coordinate))
                    .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
            }
            ForEach(endpoints) { waypoint in
                Annotation(waypoint.name, coordinate: waypoint.point.coordinate, anchor: .center) {
                    Circle()
                        .strokeBorder(Color.accentColor, lineWidth: 2.5)
                        .background(Circle().fill(.background))
                        .frame(width: 12, height: 12)
                }
                .annotationTitles(.hidden)
            }
        }
        .mapStyle(.standard(elevation: .flat, emphasis: .muted, pointsOfInterest: .excludingAll))
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var endpoints: [PilgrimWaypoint] {
        [route.waypoints.first, route.waypoints.last].compactMap { $0 }
    }
}

#Preview {
    List {
        Section {
            RoutePickerCard(route: HardcodedPilgrimContentService.silkRoad) {}
                .listRowInsets(EdgeInsets())
        }
    }
}

#Preview("Across the antimeridian") {
    List {
        Section {
            RoutePickerCard(route: HardcodedPilgrimContentService.austronesian) {}
                .listRowInsets(EdgeInsets())
        }
    }
}

#Preview("Dark, AX5") {
    List {
        Section {
            RoutePickerCard(route: HardcodedPilgrimContentService.tinRoute) {}
                .listRowInsets(EdgeInsets())
        }
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
