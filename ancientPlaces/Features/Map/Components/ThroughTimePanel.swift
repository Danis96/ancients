//
//  ThroughTimePanel.swift
//  ancientPlaces
//

import SwiftUI

/// Bottom panel over the map: big year readout, period and sites standing, play/pause,
/// "All eras" and region chips, a "Meanwhile" line and the deep-time ruler.
struct ThroughTimePanel: View {
    let viewModel: PlacesMapViewModel

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOverEnabled
    /// The pinch hint under the ruler goes away for good after the first zoom.
    @AppStorage("timeline.hasZoomed") private var hasZoomed = false

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(L10n.Timeline.title)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .accessibilityAddTraits(.isHeader)
                    TimelineYearReadout(
                        year: viewModel.selectedYear,
                        scale: viewModel.scale,
                        isPlaying: viewModel.isPlaying
                    )
                    TimelineSubtitleMenu(text: subtitle, current: viewModel.currentPeriod) { period in
                        viewModel.jump(to: period)
                    }
                }
                Spacer(minLength: Spacing.s)
                TimelinePlayButton(isPlaying: viewModel.isPlaying) { viewModel.togglePlay() }
            }

            MapShortcutChips(
                isScrubbed: viewModel.isScrubbed,
                selectedYear: viewModel.selectedYear,
                moments: viewModel.moments,
                onAllEras: { viewModel.showAllEras() },
                onMoment: { viewModel.jump(to: $0) },
                onRegion: { viewModel.show($0) }
            )
            .padding(.horizontal, -6) // Line the visible capsule up with the text above.

            MeanwhileLine(event: viewModel.meanwhile)
                .animation(reduceMotion ? nil : .easeInOut(duration: 0.3), value: viewModel.meanwhile?.id)

            if viewModel.isZoomed {
                TimelineZoomBar(
                    window: viewModel.window,
                    needleYear: viewModel.selectedYear,
                    onJump: { viewModel.jump(toOverviewFraction: $0) },
                    onReset: { withAnimation(.snappy) { viewModel.resetZoom() } }
                )
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            DeepTimeRuler(
                scale: viewModel.scale,
                window: viewModel.window,
                places: viewModel.places,
                needle: .init(
                    year: viewModel.selectedYear,
                    isPlaying: viewModel.isPlaying,
                    onScrub: { viewModel.scrub(toFraction: $0) },
                    onStep: { viewModel.step(by: $0) },
                    onPan: { viewModel.pan(toRawYear: $0) },
                    onZoom: { viewModel.zoom(toSpan: $0) },
                    onDoubleTap: { fraction in withAnimation(.snappy) { viewModel.zoomIn(atFraction: fraction) } }
                ),
                periods: DeepTimePeriod.allCases
            )
            // Only the needle glides with autoplay; text and layout must not slide along with it.
            .animation(needleAnimation, value: viewModel.selectedYear)
            .padding(.top, viewModel.isZoomed ? 0 : Spacing.s)

            if !hasZoomed {
                Text(L10n.TimelineZoom.gestureHint)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .frame(maxWidth: .infinity)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, Spacing.m + 4)
        .padding(.top, Spacing.m)
        .padding(.bottom, Spacing.s)
        .background {
            UnevenRoundedRectangle(topLeadingRadius: 16, topTrailingRadius: 16)
                .fill(.regularMaterial)
                .shadow(color: .black.opacity(0.12), radius: 8, y: -1)
                .ignoresSafeArea(edges: .bottom)
        }
        .animation(textAnimation, value: viewModel.selectedYear)
        .animation(.snappy, value: viewModel.isZoomed)
        .onChange(of: viewModel.isZoomed) { _, zoomed in
            if zoomed { hasZoomed = true }
        }
        .sensoryFeedback(trigger: viewModel.standingCount) { old, new in
            new > old ? .impact(weight: .medium) : nil
        }
        .onChange(of: viewModel.selectedYear) { old, new in
            announceBuiltSites(from: old, to: new)
        }
    }

    private var subtitle: LocalizedStringResource {
        if viewModel.isScrubbed {
            let standing = L10n.Timeline.standing(viewModel.standingCount, of: viewModel.places.count)
            guard let period = viewModel.currentPeriod else { return standing }
            return L10n.Common.separated(String(localized: period.title), String(localized: standing))
        }
        return L10n.Common.separated(
            String(localized: L10n.Timeline.placeCount(viewModel.places.count)),
            String(localized: L10n.Timeline.historySpan(viewModel.historySpan))
        )
    }

    /// Readout, subtitle and chips: a snappy change on a manual jump, an instant swap during autoplay.
    private var textAnimation: Animation? {
        reduceMotion || viewModel.isPlaying ? nil : .snappy
    }

    /// Linear glide between autoplay steps, a snappy jump otherwise, none with Reduce Motion.
    private var needleAnimation: Animation? {
        if reduceMotion { return nil }
        guard viewModel.isPlaying else { return .snappy }
        let interval = viewModel.autoplayInterval.components
        return .linear(duration: Double(interval.seconds) + Double(interval.attoseconds) / 1e18)
    }

    /// While playing, VoiceOver hears which sites appear instead of every tick.
    private func announceBuiltSites(from old: Int?, to new: Int?) {
        guard voiceOverEnabled, viewModel.isPlaying else { return }
        let names = viewModel.placesBuilt(from: old, to: new).map { String(localized: $0.name) }
        guard !names.isEmpty else { return }
        let announcement = L10n.Timeline.builtAnnouncement(
            year: String(localized: L10n.Timeline.year(new)),
            names: names.formatted(.list(type: .and))
        )
        AccessibilityNotification.Announcement(String(localized: announcement)).post()
    }
}

private struct PanelPreview: View {
    @State private var viewModel: PlacesMapViewModel

    init(year: Int?) {
        _viewModel = State(initialValue: PlacesMapViewModel(
            placeService: MockPlaceService(),
            historyEventService: MockHistoryEventService(),
            mapLayerService: MockMapLayerService(),
            timeline: TimelineStore(scale: DeepTimeScale(currentYear: 2026), selectedYear: year)
        ))
    }

    var body: some View {
        VStack {
            Spacer()
            ThroughTimePanel(viewModel: viewModel)
        }
        .background(Color(.systemTeal).opacity(0.3))
        .task { await viewModel.load() }
        .task(id: viewModel.isPlaying) {
            if viewModel.isPlaying { await viewModel.runAutoplay() }
        }
    }
}

#Preview("Today") {
    PanelPreview(year: nil)
}

#Preview("3000 BCE, dark") {
    PanelPreview(year: -3_000)
        .preferredColorScheme(.dark)
}

#Preview("Large text") {
    PanelPreview(year: -9_500)
        .dynamicTypeSize(.accessibility3)
}
