//
//  SunArcCard.swift
//  ancientPlaces
//

import SwiftUI

/// The day's sun arc. Drag anywhere on it to move the sun; sunrise and sunset times below.
struct SunArcCard: View {
    let viewModel: SunPathViewModel
    let place: Place

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GroupedCard {
            VStack(spacing: Spacing.s) {
                GeometryReader { geometry in
                    SunArcGraph(
                        latitude: place.latitude,
                        declination: viewModel.declination,
                        solarTime: viewModel.solarTime,
                        sightTimes: viewModel.alignmentTimes
                    )
                    .contentShape(.rect)
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                viewModel.scrub(to: Double(value.location.x / max(geometry.size.width, 1)) * 24)
                            }
                            .onEnded { _ in
                                withAnimation(reduceMotion ? nil : .snappy) { viewModel.endScrub() }
                            }
                    )
                }
                .frame(height: 120)
                .accessibilityElement()
                .accessibilityLabel(Text(L10n.SunPath.timeOfDay))
                .accessibilityValue(Text(accessibilityValue))
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment: viewModel.step(byHours: 0.25)
                    case .decrement: viewModel.step(byHours: -0.25)
                    @unknown default: break
                    }
                }

                SunRiseSetRow(day: viewModel.day)
            }
        }
    }

    private var accessibilityValue: LocalizedStringResource {
        let time = SunPathFormat.time(viewModel.solarTime)
        guard let sun = viewModel.sun, sun.altitude > SolarCalculator.standardHorizon else {
            return L10n.SunPath.arcValueBelow(time: time)
        }
        return L10n.SunPath.arcValue(
            time: time,
            altitude: SunPathFormat.degrees(max(sun.altitude, 0)),
            direction: SunPathFormat.direction(sun.azimuth)
        )
    }
}

/// "5:02 ☀︎ … ☀︎ 20:58", or a line for the midnight sun and polar night.
private struct SunRiseSetRow: View {
    let day: SolarDay?

    var body: some View {
        if let day, let sunrise = day.sunrise, let sunset = day.sunset {
            HStack {
                Label { Text(SunPathFormat.time(sunrise.solarTime)) } icon: { Image(systemName: "sunrise.fill") }
                Spacer()
                Label { Text(SunPathFormat.time(sunset.solarTime)) } icon: { Image(systemName: "sunset.fill") }
            }
            .font(.subheadline.monospacedDigit())
            .foregroundStyle(.secondary)
            .contentTransition(.numericText())
        } else if let day {
            Text(day.isPolarDay ? L10n.SunPath.polarDay : L10n.SunPath.polarNight)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    let viewModel = SunPathViewModel(placeID: "stonehenge", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunArcCard(viewModel: viewModel, place: HardcodedPlaceService.stonehenge)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task { await viewModel.load() }
}

#Preview("Dark, large text") {
    let viewModel = SunPathViewModel(placeID: "newgrange", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunArcCard(viewModel: viewModel, place: HardcodedPlaceService.newgrange)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task { await viewModel.load() }
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
