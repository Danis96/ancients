//
//  WaypointRow.swift
//  ancientPlaces
//

import SwiftUI

/// One stop in "The Road": reached (opens its story), next (progress ring) or locked.
struct WaypointRow: View {
    let stop: PilgrimStop
    let onOpenStory: () -> Void

    var body: some View {
        switch stop.status {
        case .reached(let date):
            Button(action: onOpenStory) {
                RowContent(
                    title: Text(stop.waypoint.name),
                    subtitle: Text(L10n.Pilgrim.Journey.reached(date.formatted(.dateTime.month(.abbreviated).day()))),
                    showsChevron: true
                ) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.tint)
                }
            }
            .buttonStyle(.plain)
            .accessibilityElement(children: .combine)
        case .next(let fraction):
            RowContent(
                title: Text(stop.waypoint.name).fontWeight(.semibold),
                subtitle: Text(L10n.Pilgrim.Journey.wayDone(fraction.formatted(.percent.precision(.fractionLength(0))))),
                showsChevron: false
            ) {
                ProgressRing(fraction: fraction)
            }
            .accessibilityElement(children: .combine)
        case .locked(let previous):
            RowContent(
                title: Text(stop.waypoint.name),
                subtitle: Text(L10n.Pilgrim.Journey.unlockHint(String(localized: previous.name))),
                showsChevron: false
            ) {
                Image(systemName: "lock.fill")
                    .font(.body)
            }
            .foregroundStyle(.secondary)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(Text(stop.waypoint.name))
            .accessibilityValue(Text(L10n.Pilgrim.Journey.lockedValue(String(localized: previous.name))))
        }
    }
}

/// Icon column, two lines of text, optional chevron. At least 44 pt tall.
private struct RowContent<Icon: View>: View {
    let title: Text
    let subtitle: Text
    let showsChevron: Bool
    @ViewBuilder let icon: Icon

    @ScaledMetric(relativeTo: .body) private var iconWidth: CGFloat = 28

    var body: some View {
        HStack(spacing: Spacing.m) {
            icon
                .frame(width: iconWidth)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                title
                subtitle
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            if showsChevron {
                Image(systemName: "chevron.forward")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.vertical, 10)
        .frame(minHeight: 44)
        .contentShape(.rect)
    }
}

/// Determinate ring for the leg in progress.
private struct ProgressRing: View {
    let fraction: Double
    @ScaledMetric(relativeTo: .body) private var diameter: CGFloat = 22

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color(.systemFill), lineWidth: 3)
            Circle()
                .trim(from: 0, to: fraction)
                .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
        .frame(width: diameter, height: diameter)
    }
}

#Preview {
    let stops = PilgrimJourneyState.preview().stops
    ScrollView {
        VStack(spacing: 0) {
            ForEach(stops) { stop in
                WaypointRow(stop: stop) {}
                Divider()
            }
        }
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12))
        .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, AX5") {
    let stops = PilgrimJourneyState.preview().stops
    ScrollView {
        VStack(spacing: 0) {
            ForEach(stops.prefix(5)) { stop in
                WaypointRow(stop: stop) {}
                Divider()
            }
        }
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12))
        .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
