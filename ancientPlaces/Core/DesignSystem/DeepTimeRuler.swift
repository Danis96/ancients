//
//  DeepTimeRuler.swift
//  ancientPlaces
//

import SwiftUI

/// Horizontal ruler from 10,000 BCE to now: ticks, site thumbnails at their build year,
/// and either a draggable needle with shaded period bands (map) or a highlighted site with its era band (place card).
///
/// With a `window` that is zoomed in, the ruler becomes a tape: the needle stays in the middle and dragging slides
/// the years under it. Pinch zooms, double tap zooms in 4× (or all the way out when fully zoomed in).
struct DeepTimeRuler: View {
    /// Draggable needle. The ruler only reports positions; the owner turns them into years.
    struct Needle {
        let year: Int?
        /// Autoplay is moving the needle; ticks give haptic feedback as when dragging.
        var isPlaying = false
        /// Touch at a position from 0 (left edge) to 1 (right edge) of the visible window.
        let onScrub: (Double) -> Void
        let onStep: (Int) -> Void
        /// Zoomed in: the raw year that should sit under the needle while the tape is dragged.
        var onPan: ((Double) -> Void)?
        /// Pinch: the number of years the ruler should show.
        var onZoom: ((Double) -> Void)?
        /// Double tap at a position from 0 to 1.
        var onDoubleTap: ((Double) -> Void)?
    }

    enum Metrics {
        static let thumbnail: CGFloat = 22
        static let axisY: CGFloat = 34
        static let minorTick: CGFloat = 5
        static let majorTick: CGFloat = 9
        static let labelY: CGFloat = 48
        static let height: CGFloat = 62
        static let knob: CGFloat = 16
        static let periodBand: CGFloat = 18
        static let labelWidth: CGFloat = 80
        static let minNameWidth: CGFloat = 56
    }

    let scale: DeepTimeScale
    /// Visible part of the ruler. `nil` shows all of deep time.
    var window: DeepTimeWindow?
    let places: [Place]
    var needle: Needle?
    var highlightedPlaceID: Place.ID?
    var band: ClosedRange<Int>?
    /// Broad periods shaded behind the axis, alternating, so the eye can tell them apart.
    var periods: [DeepTimePeriod] = []

    @GestureState private var isDragging = false
    /// Raw year under the needle when a tape drag began.
    @State private var panStartYear: Double?
    /// Span when a pinch began.
    @State private var pinchStartSpan: Double?
    /// A pinch happened during this touch: ignore the remaining finger until it lifts, so the tape doesn't jump.
    @State private var isDragBlocked = false

    private var visible: DeepTimeWindow { window ?? DeepTimeWindow(scale: scale) }

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            ZStack(alignment: .topLeading) {
                if let band { bandView(band, width: width) }
                DeepTimeRulerAxis(window: visible, periods: periods, width: width)
                DeepTimeRulerThumbnails(window: visible, places: places, highlightedPlaceID: highlightedPlaceID, width: width)
                if let needle { needleView(needle, width: width) }
            }
            .frame(width: width, alignment: .leading)
            // Zoomed in, the tape is cut at the edges; zoomed out, the knob and shadows may overhang.
            .mask { Rectangle().padding(.horizontal, visible.isZoomed ? 0 : -Metrics.knob) }
            .contentShape(.rect)
            .gesture(dragGesture(width: width), isEnabled: needle != nil)
            .simultaneousGesture(pinchGesture, isEnabled: needle?.onZoom != nil)
            .simultaneousGesture(doubleTapGesture(width: width), isEnabled: needle?.onDoubleTap != nil)
        }
        .frame(height: Metrics.height)
        .dynamicTypeSize(...DynamicTypeSize.xLarge)
        // The tape jumps tick by tick; a sliding animation would lag behind the canvas.
        .transaction { transaction in
            if visible.isZoomed { transaction.animation = nil }
        }
        .sensoryFeedback(.selection, trigger: needle?.year) { _, _ in isDragging || needle?.isPlaying == true }
        .sensoryFeedback(.impact(weight: .light), trigger: visible.step) { _, _ in pinchStartSpan != nil }
        .onChange(of: isDragging) { _, dragging in
            if !dragging {
                panStartYear = nil
                isDragBlocked = false
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(L10n.Timeline.rulerLabel))
        .accessibilityValue(Text(L10n.Timeline.year(needle?.year)))
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: needle?.onStep(1)
            case .decrement: needle?.onStep(-1)
            @unknown default: break
            }
        }
        .accessibilityAction(named: Text(L10n.TimelineZoom.zoomIn)) {
            needle?.onZoom?(visible.span / DeepTimeRuler.accessibilityZoom)
        }
        .accessibilityAction(named: Text(L10n.TimelineZoom.zoomOut)) {
            needle?.onZoom?(visible.span * DeepTimeRuler.accessibilityZoom)
        }
        .accessibilityHidden(needle == nil)
    }

    static let accessibilityZoom: Double = 4

    // MARK: Parts

    private func x(for year: Int?, width: CGFloat) -> CGFloat {
        visible.fraction(of: year) * width
    }

    private func bandView(_ band: ClosedRange<Int>, width: CGFloat) -> some View {
        let start = x(for: band.lowerBound, width: width)
        let end = x(for: band.upperBound, width: width)
        return RoundedRectangle(cornerRadius: 3)
            .fill(Color.accentColor.opacity(0.2))
            .frame(width: max(end - start, 4), height: 14)
            .offset(x: start, y: Metrics.axisY - 7)
    }

    private func needleView(_ needle: Needle, width: CGFloat) -> some View {
        let needleX = x(for: needle.year, width: width)
        return ZStack(alignment: .top) {
            Capsule()
                .fill(Color.accentColor)
                .frame(width: 2, height: Metrics.axisY + Metrics.majorTick)
            Circle()
                .fill(.white)
                .frame(width: Metrics.knob, height: Metrics.knob)
                .shadow(color: .black.opacity(0.25), radius: 2, y: 1)
                .overlay { Circle().strokeBorder(Color.accentColor, lineWidth: 1.5) }
                .offset(y: Metrics.axisY - Metrics.knob / 2)
        }
        .frame(width: Metrics.knob)
        .offset(x: min(max(needleX, 1), width - 1) - Metrics.knob / 2)
    }

    // MARK: Gestures

    /// Zoomed out, the needle follows the finger. Zoomed in, the tape slides under a fixed needle.
    private func dragGesture(width: CGFloat) -> some Gesture {
        DragGesture(minimumDistance: 0)
            .updating($isDragging) { _, state, _ in state = true }
            .onChanged { value in
                guard width > 0, !isDragBlocked, let needle else { return }
                guard visible.isZoomed, let onPan = needle.onPan else {
                    needle.onScrub(value.location.x / width)
                    return
                }
                let start = panStartYear ?? Double(needle.year ?? scale.currentYear)
                if panStartYear == nil { panStartYear = start }
                onPan(start - value.translation.width / width * visible.span)
            }
    }

    private var pinchGesture: some Gesture {
        MagnifyGesture()
            .onChanged { value in
                let start = pinchStartSpan ?? visible.span
                if pinchStartSpan == nil {
                    pinchStartSpan = start
                    isDragBlocked = true
                }
                needle?.onZoom?(start / max(value.magnification, 0.01))
            }
            .onEnded { _ in pinchStartSpan = nil }
    }

    private func doubleTapGesture(width: CGFloat) -> some Gesture {
        SpatialTapGesture(count: 2)
            .onEnded { value in
                guard width > 0 else { return }
                needle?.onDoubleTap?(value.location.x / width)
            }
    }
}

#Preview("Needle") {
    @Previewable @State var year: Int? = -3_000
    let scale = DeepTimeScale(currentYear: 2026)
    DeepTimeRuler(
        scale: scale,
        places: HardcodedPlaceService.places,
        needle: .init(
            year: year,
            onScrub: { year = scale.year(atFraction: $0) },
            onStep: { year = scale.stepped(year, by: $0) }
        ),
        periods: DeepTimePeriod.allCases
    )
    .padding(Spacing.m)
}

#Preview("Zoomed tape, dark") {
    @Previewable @State var year: Int? = 1_000
    @Previewable @State var span: Double = 400
    let scale = DeepTimeScale(currentYear: 2026)
    let window = DeepTimeWindow(scale: scale, span: span, needle: year)
    DeepTimeRuler(
        scale: scale,
        window: window,
        places: HardcodedPlaceService.places,
        needle: .init(
            year: year,
            onScrub: { year = window.year(atFraction: $0) },
            onStep: { year = window.stepped(year, by: $0) },
            onPan: { year = window.snapped($0) },
            onZoom: { span = $0 },
            onDoubleTap: { _ in span = window.isAtMaxZoom ? .infinity : window.span / 4 }
        ),
        periods: DeepTimePeriod.allCases
    )
    .padding(Spacing.m)
    .preferredColorScheme(.dark)
}

#Preview("Highlighted, dark, large text") {
    DeepTimeRuler(
        scale: DeepTimeScale(currentYear: 2026),
        places: HardcodedPlaceService.places,
        highlightedPlaceID: "goboklitepe",
        band: Era.prePotteryNeolithic.yearRange
    )
    .padding(Spacing.m)
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
