//
//  DeepTimeRulerAxis.swift
//  ancientPlaces
//

import SwiftUI

/// Axis of the deep-time ruler: shaded periods, ticks, tape ends and year labels for the visible window.
struct DeepTimeRulerAxis: View {
    let window: DeepTimeWindow
    let periods: [DeepTimePeriod]
    let width: CGFloat

    private var scale: DeepTimeScale { window.scale }

    var body: some View {
        ZStack(alignment: .topLeading) {
            canvas
            labels
        }
        .frame(width: width, height: DeepTimeRuler.Metrics.height, alignment: .topLeading)
    }

    private func x(for year: Int?) -> CGFloat {
        window.fraction(of: year) * width
    }

    // MARK: Canvas

    private var canvas: some View {
        let metrics = DeepTimeRuler.Metrics.self
        let major = Set(window.labelTicks)
        let nowX = x(for: nil)
        let startX = x(for: DeepTimeScale.start)
        return Canvas { context, _ in
            for (index, period) in periods.enumerated() where index.isMultiple(of: 2) {
                let start = max(x(for: period.yearRange.lowerBound), 0)
                let end = min(x(for: period.yearRange.upperBound == Int.max ? nil : period.yearRange.upperBound + 1), width)
                guard end > start else { continue }
                let rect = CGRect(x: start, y: metrics.axisY - metrics.periodBand / 2, width: end - start, height: metrics.periodBand)
                context.fill(Path(rect), with: .color(Color(.quaternarySystemFill)))
            }

            var axis = Path()
            axis.move(to: CGPoint(x: max(startX, 0), y: metrics.axisY))
            axis.addLine(to: CGPoint(x: min(nowX, width), y: metrics.axisY))
            context.stroke(axis, with: .color(Color(.tertiaryLabel)), lineWidth: 1.5)

            var tickPath = Path()
            let nowVisible = (0...width).contains(nowX)
            for tick in window.ticks + (nowVisible ? [scale.currentYear] : []) {
                let tickX = min(max(x(for: tick), 0.5), width - 0.5)
                let isMajor = major.contains(tick) || tick == scale.currentYear
                tickPath.move(to: CGPoint(x: tickX, y: metrics.axisY))
                tickPath.addLine(to: CGPoint(x: tickX, y: metrics.axisY + (isMajor ? metrics.majorTick : metrics.minorTick)))
            }
            context.stroke(tickPath, with: .color(Color(.tertiaryLabel)), lineWidth: 1)

            // Zoomed in, the ends of time show as end caps on the tape.
            guard window.isZoomed else { return }
            var caps = Path()
            for capX in [startX, nowX] where (0...width).contains(capX) {
                caps.move(to: CGPoint(x: capX, y: metrics.axisY - metrics.periodBand / 2))
                caps.addLine(to: CGPoint(x: capX, y: metrics.axisY + metrics.majorTick))
            }
            context.stroke(caps, with: .color(Color(.secondaryLabel)), lineWidth: 2)
        }
        .frame(width: width, height: metrics.height)
    }

    // MARK: Labels

    private struct AxisLabel: Identifiable {
        let year: Int
        let fraction: Double
        var id: Int { year }
    }

    /// Labels on screen. The one right before "Now" is dropped when they would collide.
    private var visibleLabels: [AxisLabel] {
        let labelWidth = DeepTimeRuler.Metrics.labelWidth
        var labels = window.labelTicks.map { AxisLabel(year: $0, fraction: window.fraction(of: $0)) }
        let now = AxisLabel(year: scale.currentYear, fraction: window.fraction(of: nil))
        if (0...1).contains(now.fraction) {
            guard window.isZoomed else { return labels + [now] }
            labels.removeAll { ($0.fraction - now.fraction) * width > -labelWidth * 0.8 && $0.year != now.year }
            labels.append(now)
        }
        return labels.filter { (-0.001...1.001).contains($0.fraction) }
    }

    private var labels: some View {
        let labelWidth = DeepTimeRuler.Metrics.labelWidth
        return ForEach(visibleLabels) { label in
            let alignment: Alignment = label.fraction * width < labelWidth / 2
                ? .leading
                : (label.fraction * width > width - labelWidth / 2 ? .trailing : .center)
            let offset: CGFloat = switch alignment {
            case .leading: label.fraction * width
            case .trailing: label.fraction * width - labelWidth
            default: label.fraction * width - labelWidth / 2
            }
            text(for: label.year)
                .font(.caption2.monospacedDigit())
                .foregroundStyle(.secondary)
                .fixedSize()
                .frame(width: labelWidth, alignment: alignment)
                .offset(x: offset, y: DeepTimeRuler.Metrics.labelY)
        }
    }

    private func text(for tick: Int) -> Text {
        if tick == scale.currentYear { return Text(L10n.Timeline.rulerNow) }
        guard window.isZoomed else {
            switch tick {
            case DeepTimeScale.start: return Text(L10n.Timeline.rulerStart(-tick))
            case 0: return Text(L10n.Timeline.rulerFirstCE)
            default: return Text(-tick, format: .number.grouping(.never))
            }
        }
        return Text(L10n.Timeline.year(tick))
    }
}
