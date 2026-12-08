//
//  JourneyCompleteView.swift
//  ancientPlaces
//

import SwiftUI

/// The last stop was reached: summary, the road walked, start over or reread the stories.
struct JourneyCompleteView: View {
    let journey: PilgrimJourneyState
    let onNewJourney: () -> Void
    let onReadStories: () -> Void

    @ScaledMetric(relativeTo: .largeTitle) private var sealSize: CGFloat = 80

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.m) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: sealSize))
                    .foregroundStyle(.tint)
                    .accessibilityHidden(true)
                    .padding(.top, Spacing.l)
                VStack(spacing: Spacing.s) {
                    Text(L10n.Pilgrim.completeTitle)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.tint)
                        .textCase(.uppercase)
                    if let end = journey.route.waypoints.last {
                        Text(L10n.Pilgrim.Complete.reached(String(localized: end.name)))
                            .font(.system(.largeTitle, design: .rounded, weight: .bold))
                            .accessibilityAddTraits(.isHeader)
                    }
                    if let start = journey.route.waypoints.first {
                        Text(L10n.Pilgrim.Complete.message(String(localized: start.name)))
                            .foregroundStyle(.secondary)
                    }
                }
                .multilineTextAlignment(.center)
                GroupedCard {
                    PilgrimStatsRow(stats: stats)
                }
                .padding(.top, Spacing.s)
                VStack(alignment: .leading, spacing: Spacing.s) {
                    Text(L10n.Pilgrim.Complete.road)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                        .padding(.horizontal, Spacing.m)
                        .accessibilityAddTraits(.isHeader)
                    GroupedCard {
                        Text(stopNames.formatted(.list(type: .and, width: .narrow)))
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(.horizontal, Spacing.m)
            .padding(.bottom, Spacing.l)
        }
        .background(Color(.systemGroupedBackground))
        .safeAreaInset(edge: .bottom) {
            VStack(spacing: 4) {
                Button(action: onNewJourney) {
                    Text(L10n.Pilgrim.newJourney)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                Button(action: onReadStories) {
                    Text(L10n.Pilgrim.Complete.readAgain)
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s)
            .background(.bar)
        }
    }

    private var stats: [PilgrimStat] {
        [
            PilgrimStat(title: L10n.Pilgrim.Stats.steps, value: Text(journey.progress.walkedSteps, format: .number)),
            PilgrimStat(title: L10n.Pilgrim.Stats.days, value: Text(journey.daysOnTheRoad, format: .number)),
            PilgrimStat(title: L10n.Pilgrim.Stats.stops, value: Text(journey.reachedCount, format: .number))
        ]
    }

    private var stopNames: [String] {
        journey.route.waypoints.map { String(localized: $0.name) }
    }
}

#Preview {
    NavigationStack {
        JourneyCompleteView(journey: .previewComplete, onNewJourney: {}, onReadStories: {})
            .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview("Dark, AX5") {
    NavigationStack {
        JourneyCompleteView(journey: .previewComplete, onNewJourney: {}, onReadStories: {})
            .toolbar(.hidden, for: .navigationBar)
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
