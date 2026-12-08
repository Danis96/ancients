//
//  HorizonCard.swift
//  ancientPlaces
//

import SwiftUI

/// Zoomed-in strip of horizon around the sightline: the monument's axis, the sun in the chosen year and,
/// when comparing, the sun today. A one-degree shift that is a few pixels on the map fills half the card here.
struct HorizonCard: View {
    let viewModel: SunPathViewModel

    var body: some View {
        if let focus = viewModel.horizonFocus {
            let yearLabel = String(localized: L10n.Timeline.year(viewModel.year))
            GroupedCard {
                VStack(alignment: .leading, spacing: Spacing.s) {
                    HStack(alignment: .firstTextBaseline) {
                        Text(L10n.SunPath.horizon)
                            .font(.headline)
                            .accessibilityAddTraits(.isHeader)
                        Spacer(minLength: Spacing.s)
                        Text(L10n.SunPath.sightline(viewModel.event, isRising: focus.isRising))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.trailing)
                    }

                    HorizonRuler(
                        then: focus.then,
                        today: focus.today,
                        todayOpacity: viewModel.isComparing ? 1 : 0,
                        axis: focus.axis
                    )
                    .frame(height: 72)
                    .accessibilityElement()
                    .accessibilityLabel(Text(L10n.SunPath.horizon))
                    .accessibilityValue(Text(accessibilityValue(focus, yearLabel: yearLabel)))

                    HorizonLegend(yearLabel: yearLabel, showsToday: viewModel.isComparing, showsAxis: focus.axis != nil)

                    if viewModel.isComparing {
                        ShiftSummary(focus: focus, yearLabel: yearLabel)
                            .transition(.opacity)
                    }
                }
            }
        }
    }

    private func accessibilityValue(_ focus: HorizonFocus, yearLabel: String) -> String {
        var parts: [String] = []
        if let axis = focus.axis {
            parts.append(String(localized: L10n.SunPath.rulerAxis(SunPathFormat.degrees(axis, fractionDigits: 1))))
        }
        parts.append(String(localized: L10n.SunPath.rulerSun(yearLabel, SunPathFormat.degrees(focus.then, fractionDigits: 1))))
        if viewModel.isComparing {
            let today = String(localized: L10n.SunPath.today)
            parts.append(String(localized: L10n.SunPath.rulerSun(today, SunPathFormat.degrees(focus.today, fractionDigits: 1))))
        }
        return parts.formatted(.list(type: .and))
    }
}

/// The strip itself. Bearings grow to the right, as seen facing the horizon. Scale adapts smoothly so both suns fit.
struct HorizonRuler: View, Animatable {
    var then: Double
    var today: Double
    var todayOpacity: Double
    let axis: Double?

    var animatableData: AnimatablePair<Double, AnimatablePair<Double, Double>> {
        get { AnimatablePair(then, AnimatablePair(today, todayOpacity)) }
        set {
            then = newValue.first
            today = newValue.second.first
            todayOpacity = newValue.second.second
        }
    }

    private static let inset: CGFloat = 16

    var body: some View {
        Canvas { context, size in
            let center = axis ?? then
            let spread = max(abs(AngleMath.signedDifference(from: center, to: then)),
                             abs(AngleMath.signedDifference(from: center, to: today)) * todayOpacity)
            let halfSpan = max(2, spread + 0.75)
            let baseline = size.height * 0.55
            let scale = (size.width / 2 - Self.inset) / halfSpan
            func x(_ azimuth: Double) -> CGFloat {
                size.width / 2 + AngleMath.signedDifference(from: center, to: azimuth) * scale
            }

            context.fill(Path(CGRect(x: 0, y: baseline, width: size.width, height: size.height - baseline)),
                         with: .color(Color(.tertiarySystemFill)))

            let labelStep = halfSpan > 6 ? 2.0 : 1.0
            let first = (center - halfSpan).rounded(.up)
            for degree in stride(from: first, through: center + halfSpan, by: 0.5) {
                let isMajor = degree.truncatingRemainder(dividingBy: 1) == 0
                var tick = Path()
                tick.move(to: CGPoint(x: x(degree), y: baseline))
                tick.addLine(to: CGPoint(x: x(degree), y: baseline + (isMajor ? 8 : 4)))
                context.stroke(tick, with: .color(Color(.tertiaryLabel)), lineWidth: 1)
                if isMajor, degree.truncatingRemainder(dividingBy: labelStep) == 0 {
                    let label = Text(verbatim: SunPathFormat.degrees(AngleMath.normalized(degree)))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    context.draw(label, at: CGPoint(x: x(degree), y: baseline + 10), anchor: .top)
                }
            }

            var horizon = Path()
            horizon.move(to: CGPoint(x: 0, y: baseline))
            horizon.addLine(to: CGPoint(x: size.width, y: baseline))
            context.stroke(horizon, with: .color(Color(.separator)), lineWidth: 1)

            if let axis {
                var line = Path()
                line.move(to: CGPoint(x: x(axis), y: 2))
                line.addLine(to: CGPoint(x: x(axis), y: baseline))
                context.stroke(line, with: .color(.primary.opacity(0.7)), style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
            }

            if todayOpacity > 0.01 {
                var ring = context
                ring.opacity = todayOpacity
                ring.stroke(Self.halfDisc(at: CGPoint(x: x(today), y: baseline), radius: 10), with: .color(.orange), lineWidth: 2.5)
            }
            context.fill(Self.halfDisc(at: CGPoint(x: x(then), y: baseline), radius: 11), with: .color(.orange))
        }
    }

    /// A sun half above the horizon line.
    private static func halfDisc(at center: CGPoint, radius: CGFloat) -> Path {
        var path = Path()
        path.addArc(center: center, radius: radius, startAngle: .degrees(180), endAngle: .degrees(0), clockwise: false)
        path.closeSubpath()
        return path
    }
}

/// ◖ year  ◠ Today  ┆ Axis
private struct HorizonLegend: View {
    let yearLabel: String
    let showsToday: Bool
    let showsAxis: Bool

    var body: some View {
        HStack(spacing: Spacing.m) {
            HStack(spacing: 4) {
                Circle().fill(.orange).frame(width: 9, height: 9)
                Text(verbatim: yearLabel)
            }
            if showsToday {
                HStack(spacing: 4) {
                    Circle().stroke(.orange, lineWidth: 2).frame(width: 9, height: 9)
                    Text(L10n.SunPath.today)
                }
                .transition(.opacity)
            }
            if showsAxis {
                HStack(spacing: 4) {
                    Capsule().fill(.primary.opacity(0.7)).frame(width: 2, height: 11)
                    Text(L10n.SunPath.legendAxis)
                }
            }
        }
        .font(.caption)
        .foregroundStyle(.secondary)
        .accessibilityHidden(true)
    }
}

/// "Since 3200 BCE, the sunrise point has moved 1.4° north." and the offsets from the axis then and today.
private struct ShiftSummary: View {
    let focus: HorizonFocus
    let yearLabel: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(shiftText)
                .font(.subheadline)
            if let then = focus.thenOffset, let today = focus.todayOffset {
                Text(L10n.SunPath.thenToday(
                    then: SunPathFormat.degrees(abs(then), fractionDigits: 1),
                    today: SunPathFormat.degrees(abs(today), fractionDigits: 1)
                ))
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.secondary)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private var shiftText: LocalizedStringResource {
        guard abs(focus.shift) >= 0.05 else { return L10n.SunPath.noShift }
        return L10n.SunPath.shift(
            SunPathFormat.degrees(abs(focus.shift), fractionDigits: 1),
            since: yearLabel,
            isRising: focus.isRising,
            north: focus.movedNorth
        )
    }
}

#Preview {
    let viewModel = SunPathViewModel(placeID: "newgrange", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    HorizonCard(viewModel: viewModel)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task {
            await viewModel.load()
            viewModel.comparesToday = true
        }
}

#Preview("Dark, large text, no axis") {
    let viewModel = SunPathViewModel(placeID: "giza", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    HorizonCard(viewModel: viewModel)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .task {
            await viewModel.load()
            viewModel.comparesToday = true
        }
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
