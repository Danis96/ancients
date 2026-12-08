//
//  SplitDivider.swift
//  ancientPlaces
//

import SwiftUI

/// Vertical line with a round handle between the two halves of the split map.
/// Drag anywhere on its 44 pt strip; VoiceOver adjusts it in 10 % steps.
struct SplitDivider: View {
    /// 0 at the leading edge, 1 at the trailing edge.
    let fraction: Double
    let width: CGFloat
    let onMove: (Double) -> Void
    let onNudge: (Int) -> Void

    @ScaledMetric(relativeTo: .body) private var handleSize: CGFloat = 44

    var body: some View {
        ZStack {
            Rectangle()
                .fill(.white)
                .frame(width: 3)
                .shadow(color: .black.opacity(0.3), radius: 2)
            Image(systemName: "arrow.left.and.right")
                .font(.footnote.weight(.bold))
                .foregroundStyle(.primary)
                .frame(width: handleSize, height: handleSize)
                .background(.regularMaterial, in: .circle)
                .overlay { Circle().strokeBorder(.white, lineWidth: 2) }
                .shadow(color: .black.opacity(0.25), radius: 4, y: 1)
        }
        .frame(width: stripWidth)
        .frame(maxHeight: .infinity)
        .contentShape(.rect)
        .offset(x: width * CGFloat(fraction) - stripWidth / 2)
        .gesture(
            DragGesture(minimumDistance: 0, coordinateSpace: .named(Self.coordinateSpace))
                .onChanged { value in
                    guard width > 0 else { return }
                    onMove(Double(value.location.x / width))
                }
        )
        .accessibilityElement()
        .accessibilityLabel(Text(L10n.YearCompare.divider))
        .accessibilityValue(Text(fraction, format: .percent.precision(.fractionLength(0))))
        .accessibilityHint(Text(L10n.YearCompare.dividerHint))
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: onNudge(1)
            case .decrement: onNudge(-1)
            @unknown default: break
            }
        }
    }

    /// Drag strip: the handle, but never under the 44 pt minimum tap width.
    private var stripWidth: CGFloat { max(handleSize, 44) }

    /// Name of the full-width space the drag location is measured in. Set it on the split map's container.
    static let coordinateSpace = "yearComparison.split"
}

private struct DividerPreview: View {
    @State private var fraction = 0.5

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                HStack(spacing: 0) {
                    Color(.systemBrown).opacity(0.3)
                    Color(.systemTeal).opacity(0.3)
                }
                SplitDivider(fraction: fraction, width: proxy.size.width) { fraction = min(max($0, 0.1), 0.9) } onNudge: { fraction += Double($0) * 0.1 }
            }
            .coordinateSpace(.named(SplitDivider.coordinateSpace))
        }
    }
}

#Preview {
    DividerPreview()
}

#Preview("Dark, large text") {
    DividerPreview()
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
