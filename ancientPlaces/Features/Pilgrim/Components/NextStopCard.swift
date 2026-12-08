//
//  NextStopCard.swift
//  ancientPlaces
//

import SwiftUI

/// The stop being walked towards: name, steps left, progress through the current leg, today's steps.
struct NextStopCard: View {
    let next: PilgrimWaypoint
    let number: Int
    let total: Int
    let from: PilgrimWaypoint?
    let stepsToGo: Int
    let fraction: Double
    let todaySteps: Int

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        GroupedCard {
            VStack(alignment: .leading, spacing: Spacing.s) {
                Text(L10n.Pilgrim.Journey.nextStop(number, total))
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)
                rowLayout {
                    Text(next.name)
                        .font(.system(.title, design: .rounded, weight: .bold))
                        .accessibilityAddTraits(.isHeader)
                    if !dynamicTypeSize.isAccessibilitySize {
                        Spacer(minLength: Spacing.s)
                    }
                    Text(L10n.Pilgrim.Journey.stepsToGo(stepsToGo))
                        .font(.system(.headline, design: .rounded))
                        .foregroundStyle(.tint)
                }
                ProgressView(value: fraction)
                    .tint(.accentColor)
                    .accessibilityLabel(Text(legName))
                    .accessibilityValue(Text(fraction, format: .percent.precision(.fractionLength(0))))
                rowLayout {
                    if let from {
                        Text(from.name)
                    }
                    if !dynamicTypeSize.isAccessibilitySize {
                        Spacer(minLength: Spacing.s)
                    }
                    Text(L10n.Pilgrim.todaySteps(todaySteps))
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
    }

    /// Side by side; stacked at accessibility sizes so long names and numbers keep their room.
    private var rowLayout: AnyLayout {
        dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 4))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline, spacing: 0))
    }

    private var legName: LocalizedStringResource {
        L10n.Pilgrim.fromTo(from.map { String(localized: $0.name) } ?? "", String(localized: next.name))
    }
}

#Preview {
    let journey = PilgrimJourneyState.preview()
    NextStopCard(
        next: journey.route.waypoints[3],
        number: 4,
        total: 10,
        from: journey.route.waypoints[2],
        stepsToGo: 3_240,
        fraction: 0.82,
        todaySteps: 6_812
    )
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, AX5") {
    let journey = PilgrimJourneyState.preview()
    NextStopCard(
        next: journey.route.waypoints[7],
        number: 8,
        total: 10,
        from: journey.route.waypoints[6],
        stepsToGo: 24_500,
        fraction: 0.1,
        todaySteps: 12_345
    )
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
