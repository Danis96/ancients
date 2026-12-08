//
//  TimelineZoomBar.swift
//  ancientPlaces
//

import SwiftUI

/// Shown while the ruler is zoomed in: a thin overview of all of deep time with the visible part highlighted,
/// how many years are visible, and a button to zoom all the way out. Dragging the overview moves the needle.
struct TimelineZoomBar: View {
    let window: DeepTimeWindow
    let needleYear: Int?
    /// Position from 0 (10,000 BCE) to 1 (now) on the overview.
    let onJump: (Double) -> Void
    let onReset: () -> Void

    @State private var isDragging = false

    private var scale: DeepTimeScale { window.scale }

    var body: some View {
        HStack(spacing: Spacing.s) {
            overview
            Text(L10n.TimelineZoom.span(DeepTimeScale.rounded(Int(window.span.rounded()))))
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .fixedSize()
                .contentTransition(.numericText())
            Button(action: onReset) {
                Image(systemName: "arrow.down.right.and.arrow.up.left")
                    .font(.footnote.weight(.semibold))
                    .frame(width: 28, height: 28)
                    .contentShape(.rect)
            }
            .buttonStyle(.borderless)
            .accessibilityLabel(Text(L10n.TimelineZoom.reset))
        }
        .dynamicTypeSize(...DynamicTypeSize.accessibility2)
    }

    /// Fraction of all of deep time, clamped to the bar.
    private func fraction(_ year: Double) -> Double {
        min(max((year - Double(DeepTimeScale.start)) / Double(scale.span), 0), 1)
    }

    private var overview: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let start = fraction(window.lowerBound) * width
            let end = fraction(window.upperBound) * width
            let needleX = scale.fraction(of: needleYear) * width
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(.quaternarySystemFill))
                    .frame(height: 6)
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color.accentColor.opacity(0.3))
                    .overlay { RoundedRectangle(cornerRadius: 3).strokeBorder(Color.accentColor, lineWidth: 1) }
                    .frame(width: max(end - start, 6), height: 12)
                    .offset(x: min(start, width - 6))
                Capsule()
                    .fill(Color.accentColor)
                    .frame(width: 2, height: 16)
                    .offset(x: min(max(needleX - 1, 0), width - 2))
            }
            .frame(maxHeight: .infinity)
            .contentShape(.rect)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        isDragging = true
                        guard width > 0 else { return }
                        onJump(value.location.x / width)
                    }
                    .onEnded { _ in isDragging = false }
            )
        }
        .frame(height: 28)
        .sensoryFeedback(.selection, trigger: needleYear) { _, _ in isDragging }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(L10n.TimelineZoom.overviewLabel))
        .accessibilityValue(Text(L10n.Timeline.year(needleYear)))
        .accessibilityHint(Text(L10n.TimelineZoom.overviewHint))
        .accessibilityAdjustableAction { direction in
            let step = 1.0 / 24
            let current = scale.fraction(of: needleYear)
            switch direction {
            case .increment: onJump(current + step)
            case .decrement: onJump(current - step)
            @unknown default: break
            }
        }
    }
}

#Preview("Zoom bar") {
    @Previewable @State var year: Int? = -1_500
    let scale = DeepTimeScale(currentYear: 2026)
    let window = DeepTimeWindow(scale: scale, span: 800, needle: year)
    TimelineZoomBar(
        window: window,
        needleYear: year,
        onJump: { year = window.snapped(Double(DeepTimeScale.start) + $0 * Double(scale.span)) },
        onReset: {}
    )
    .padding(Spacing.m)
}

#Preview("Zoom bar, dark, large text") {
    let scale = DeepTimeScale(currentYear: 2026)
    TimelineZoomBar(
        window: DeepTimeWindow(scale: scale, span: 3_000, needle: 500),
        needleYear: 500,
        onJump: { _ in },
        onReset: {}
    )
    .padding(Spacing.m)
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility2)
}
