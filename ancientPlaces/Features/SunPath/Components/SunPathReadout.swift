//
//  SunPathReadout.swift
//  ancientPlaces
//

import SwiftUI

/// How close the sun comes to the monument's axis, then time, height and direction of the sun.
struct SunPathReadout: View {
    let viewModel: SunPathViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            GroupedCard {
                VStack(alignment: .leading, spacing: Spacing.m) {
                    AlignmentReadout(viewModel: viewModel)
                    Divider()
                    SunValues(time: viewModel.solarTime, sun: viewModel.sun)
                }
            }
            Text(L10n.SunPath.footnote)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .padding(.horizontal, Spacing.m)
        }
    }
}

/// "June solstice sunrise · 0.6° from the monument's axis", or a hint to switch season.
private struct AlignmentReadout: View {
    let viewModel: SunPathViewModel

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        if !viewModel.activeAlignments.isEmpty {
            VStack(alignment: .leading, spacing: Spacing.s) {
                ForEach(viewModel.activeAlignments, id: \.self) { alignment in
                    SightlineRow(alignment: alignment, offset: viewModel.axisOffset(for: alignment))
                }
            }
        } else if let other = viewModel.alignmentElsewhere {
            HStack(alignment: .firstTextBaseline) {
                Text(L10n.SunPath.alignedElsewhere(String(localized: L10n.SunPath.sightline(other.event, isRising: other.isRising))))
                    .font(.subheadline)
                Spacer(minLength: Spacing.s)
                Button {
                    withAnimation(reduceMotion ? nil : .smooth(duration: 0.6)) { viewModel.showAlignedSeason() }
                } label: {
                    Text(L10n.SunPath.show)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.capsule)
            }
        } else {
            Text(L10n.SunPath.noAlignment)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

private struct SightlineRow: View {
    let alignment: SolarAlignment
    let offset: Double?

    var body: some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                Text(L10n.SunPath.sightline(alignment.event, isRising: alignment.isRising))
                    .font(.headline)
                if let offset {
                    Text(offsetText(offset))
                        .font(.subheadline.monospacedDigit())
                        .foregroundStyle(.secondary)
                        .contentTransition(.numericText(value: abs(offset)))
                }
            }
        } icon: {
            Image(systemName: alignment.isRising ? "sunrise.fill" : "sunset.fill")
                .foregroundStyle(.orange)
        }
        .accessibilityElement(children: .combine)
    }

    private func offsetText(_ offset: Double) -> LocalizedStringResource {
        abs(offset) < SunPathViewModel.onAxisTolerance
            ? L10n.SunPath.onAxis
            : L10n.SunPath.fromAxis(SunPathFormat.degrees(abs(offset), fractionDigits: 1))
    }
}

/// Solar time, sun height and direction.
private struct SunValues: View {
    let time: Double
    let sun: SunPosition?

    var body: some View {
        VStack(spacing: Spacing.s) {
            LabeledContent {
                Text(SunPathFormat.time(time)).monospacedDigit()
            } label: {
                Text(L10n.SunPath.solarTime)
            }
            if let sun {
                LabeledContent {
                    if sun.altitude > SolarCalculator.standardHorizon {
                        Text(SunPathFormat.degrees(max(sun.altitude, 0))).monospacedDigit()
                    } else {
                        Text(L10n.SunPath.belowHorizon)
                    }
                } label: {
                    Text(L10n.SunPath.altitude)
                }
                LabeledContent {
                    Text(SunPathFormat.direction(sun.azimuth)).monospacedDigit()
                } label: {
                    Text(L10n.SunPath.direction)
                }
            }
        }
        .font(.subheadline)
    }
}

#Preview {
    let viewModel = SunPathViewModel(placeID: "stonehenge", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunPathReadout(viewModel: viewModel)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task { await viewModel.load() }
}

#Preview("Dark, large text, no alignment") {
    let viewModel = SunPathViewModel(placeID: "giza", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunPathReadout(viewModel: viewModel)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task { await viewModel.load() }
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
