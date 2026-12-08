//
//  SunPathControls.swift
//  ancientPlaces
//

import SwiftUI

/// Season picker, year stepper with "Built", "Compare with Today", and Play Day.
struct SunPathControls: View {
    @Bindable var viewModel: SunPathViewModel

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// Rays and arc sweep to the new sky instead of jumping.
    private var sweep: Animation? { reduceMotion ? nil : .smooth(duration: 0.6) }

    var body: some View {
        GroupedCard {
            VStack(alignment: .leading, spacing: Spacing.m) {
                Picker(selection: $viewModel.event.animation(sweep)) {
                    ForEach(SolarEvent.allCases) { event in
                        Text(L10n.SunPath.eventShort(event))
                            .accessibilityLabel(Text(L10n.SunPath.event(event)))
                            .tag(event)
                    }
                } label: {
                    Text(L10n.SunPath.season)
                }
                .pickerStyle(.segmented)

                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(L10n.SunPath.event(viewModel.event))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(L10n.Timeline.year(viewModel.year))
                            .font(.system(.title2, design: .rounded, weight: .semibold))
                            .monospacedDigit()
                            .contentTransition(.numericText(value: Double(viewModel.year)))
                    }
                    Spacer(minLength: Spacing.s)
                    Stepper(value: $viewModel.year.animation(sweep), in: viewModel.yearRange, step: 100) {
                        Text(L10n.SunPath.year)
                    }
                    .labelsHidden()
                    .accessibilityValue(Text(L10n.Timeline.year(viewModel.year)))
                }

                ViewThatFits(in: .horizontal) {
                    HStack(spacing: Spacing.s) { SunPathButtons(viewModel: viewModel, sweep: sweep) }
                    VStack(alignment: .leading, spacing: Spacing.s) { SunPathButtons(viewModel: viewModel, sweep: sweep) }
                }
            }
        }
    }
}

private struct SunPathButtons: View {
    @Bindable var viewModel: SunPathViewModel
    let sweep: Animation?

    var body: some View {
        Button { withAnimation(sweep) { viewModel.showBuiltYear() } } label: { Text(L10n.SunPath.built) }
            .buttonStyle(.bordered)
            .buttonBorderShape(.capsule)
        Toggle(isOn: $viewModel.comparesToday.animation(sweep ?? .default)) {
            Label { Text(L10n.SunPath.compareToday) } icon: { Image(systemName: "clock.arrow.2.circlepath") }
        }
        .toggleStyle(.button)
        .buttonStyle(.bordered)
        .buttonBorderShape(.capsule)
        .disabled(!viewModel.canCompare)
        Spacer(minLength: 0)
        Button(action: viewModel.togglePlay) {
            Label {
                Text(viewModel.isPlaying ? L10n.SunPath.pause : L10n.SunPath.play)
            } icon: {
                Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                    .contentTransition(.symbolEffect(.replace))
            }
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
    }
}

#Preview {
    let viewModel = SunPathViewModel(placeID: "stonehenge", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunPathControls(viewModel: viewModel)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task { await viewModel.load() }
}

#Preview("Dark, large text") {
    let viewModel = SunPathViewModel(placeID: "stonehenge", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunPathControls(viewModel: viewModel)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task { await viewModel.load() }
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
