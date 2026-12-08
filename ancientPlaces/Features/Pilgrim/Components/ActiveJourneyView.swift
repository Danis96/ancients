//
//  ActiveJourneyView.swift
//  ancientPlaces
//

import SwiftUI

/// Journey in progress: map edge to edge under the status bar, next stop, stats, the road.
struct ActiveJourneyView: View {
    let journey: PilgrimJourneyState
    let onOpenStory: (PilgrimWaypoint.ID) -> Void
    let onAbandon: () -> Void

    private let mapHeight: CGFloat = 300

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(spacing: 0) {
                    JourneyMap(journey: journey)
                        .frame(height: mapHeight + proxy.safeAreaInsets.top)
                        .overlay(alignment: .top) {
                            JourneyMapHeader(
                                title: L10n.Pilgrim.Journey.header(String(localized: journey.route.name), journey.daysOnTheRoad),
                                onAbandon: onAbandon
                            )
                            .padding(.horizontal, Spacing.m)
                            .padding(.top, proxy.safeAreaInsets.top + Spacing.s)
                        }
                    VStack(alignment: .leading, spacing: Spacing.m) {
                        if let next = journey.progress.nextWaypoint, let number = journey.nextStopNumber {
                            NextStopCard(
                                next: next,
                                number: number,
                                total: journey.route.waypoints.count,
                                from: journey.legStart,
                                stepsToGo: journey.progress.stepsToNext,
                                fraction: journey.progress.fractionInLeg,
                                todaySteps: journey.todaySteps
                            )
                        }
                        if let hint = journey.stepsHint {
                            NoStepsCard(hint: hint)
                        }
                        GroupedCard {
                            PilgrimStatsRow(stats: stats)
                        }
                        RoadSection(stops: journey.stops, onOpenStory: onOpenStory)
                    }
                    .padding(.horizontal, Spacing.m)
                    // The first card overlaps the bottom of the map a little, like Maps' place cards.
                    .padding(.top, -Spacing.l)
                    .padding(.bottom, Spacing.l)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
        .background(Color(.systemGroupedBackground))
    }

    private var stats: [PilgrimStat] {
        [
            PilgrimStat(title: L10n.Pilgrim.Stats.walked, value: Text(journey.progress.walkedSteps, format: .number)),
            PilgrimStat(
                title: L10n.Pilgrim.Stats.done,
                value: Text(journey.progress.percentComplete, format: .percent.precision(.fractionLength(0)))
            ),
            PilgrimStat(
                title: L10n.Pilgrim.Stats.stops,
                value: Text(L10n.Pilgrim.Stats.stopsValue(journey.reachedCount, journey.route.waypoints.count))
            )
        ]
    }
}

/// "Silk Road · Day 6" and the "…" menu, floating on the map.
private struct JourneyMapHeader: View {
    let title: LocalizedStringResource
    let onAbandon: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.s) {
            Text(title)
                .font(.system(.headline, design: .rounded))
                .padding(.horizontal, 14)
                .padding(.vertical, Spacing.s)
                .frame(minHeight: 44)
                .background(.regularMaterial, in: .capsule)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            Menu {
                Button(role: .destructive, action: onAbandon) {
                    Label {
                        Text(L10n.Pilgrim.abandon)
                    } icon: {
                        Image(systemName: "xmark.circle")
                    }
                }
            } label: {
                Image(systemName: "ellipsis")
                    .font(.body.weight(.semibold))
                    .frame(width: 44, height: 44)
                    .background(.regularMaterial, in: .circle)
            }
            .accessibilityLabel(Text(L10n.Pilgrim.Journey.options))
        }
    }
}

/// "The Road": every stop of the route in one grouped card.
private struct RoadSection: View {
    let stops: [PilgrimStop]
    let onOpenStory: (PilgrimWaypoint.ID) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text(L10n.Pilgrim.Journey.roadHeader)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
                .padding(.horizontal, Spacing.m)
                .accessibilityAddTraits(.isHeader)
            VStack(spacing: 0) {
                ForEach(stops) { stop in
                    WaypointRow(stop: stop) { onOpenStory(stop.id) }
                    if stop.id != stops.last?.id {
                        Divider()
                            .padding(.leading, 60)
                    }
                }
            }
            .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12))
        }
        .padding(.top, Spacing.s)
    }
}

#Preview {
    NavigationStack {
        ActiveJourneyView(journey: .preview(), onOpenStory: { _ in }, onAbandon: {})
            .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview("No steps, dark") {
    NavigationStack {
        ActiveJourneyView(journey: .preview(steps: 0, todaySteps: 0, daysOnTheRoad: 1, hint: .checkHealthAccess), onOpenStory: { _ in }, onAbandon: {})
            .toolbar(.hidden, for: .navigationBar)
    }
    .preferredColorScheme(.dark)
}

#Preview("AX5") {
    NavigationStack {
        ActiveJourneyView(journey: .preview(steps: 150_000), onOpenStory: { _ in }, onAbandon: {})
            .toolbar(.hidden, for: .navigationBar)
    }
    .dynamicTypeSize(.accessibility5)
}
