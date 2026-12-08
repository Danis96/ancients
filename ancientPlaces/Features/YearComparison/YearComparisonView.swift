//
//  YearComparisonView.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Split map: the left year before the divider, the right year after it.
/// The left map takes every gesture and the right map follows its camera.
struct YearComparisonView: View {
    @State private var viewModel: YearComparisonViewModel
    @State private var leadingPosition: MapCameraPosition = MapRegion.europeMiddleEast.camera
    @State private var trailingPosition: MapCameraPosition = MapRegion.europeMiddleEast.camera

    @Environment(AppRouter.self) private var router
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(viewModel: YearComparisonViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack(alignment: .top) {
            splitMap
                .ignoresSafeArea(edges: .bottom)
            controls
        }
        .overlay { stateOverlay }
        .task { await viewModel.load() }
    }

    private var splitMap: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                YearMap(viewModel: viewModel, side: .right, position: $trailingPosition)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)

                YearMap(viewModel: viewModel, side: .left, position: $leadingPosition)
                    .onMapCameraChange(frequency: .continuous) { context in
                        trailingPosition = .camera(context.camera)
                    }
                    .onMapCameraChange(frequency: .onEnd) { context in
                        viewModel.cameraChanged(longitudeSpan: context.region.span.longitudeDelta)
                    }
                    .mask(alignment: .leading) {
                        Rectangle().frame(width: proxy.size.width * viewModel.divider)
                    }

                SplitDivider(
                    fraction: viewModel.divider,
                    width: proxy.size.width,
                    onMove: { viewModel.moveDivider(to: $0) },
                    onNudge: { viewModel.nudgeDivider(by: $0) }
                )
            }
            .coordinateSpace(.named(SplitDivider.coordinateSpace))
        }
    }

    private var controls: some View {
        VStack(spacing: Spacing.s) {
            HStack(spacing: Spacing.s) {
                Text(L10n.YearCompare.title)
                    .font(.headline)
                    .fontDesign(.rounded)
                    .accessibilityAddTraits(.isHeader)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Button { withAnimation(reduceMotion ? nil : .snappy) { viewModel.swapYears() } } label: {
                    CircleIcon(systemName: "arrow.left.arrow.right")
                }
                .accessibilityLabel(Text(L10n.YearCompare.swap))
                Button { router.dismissModal() } label: { CircleIcon(systemName: "xmark") }
                    .accessibilityLabel(Text(L10n.Common.close))
            }
            .buttonStyle(.plain)
            .padding(.leading, Spacing.m)
            .padding(.trailing, Spacing.s)
            .padding(.vertical, 2)
            .background(.regularMaterial, in: .capsule)

            ViewThatFits(in: .horizontal) {
                HStack(alignment: .top) {
                    sideControl(.left)
                    Spacer(minLength: Spacing.s)
                    sideControl(.right)
                }
                VStack(spacing: Spacing.s) {
                    sideControl(.left)
                    sideControl(.right)
                }
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.top, Spacing.s)
    }

    private func sideControl(_ side: YearComparisonViewModel.Side) -> some View {
        YearSideControl(
            label: side == .left ? L10n.YearCompare.leftSide : L10n.YearCompare.rightSide,
            year: viewModel.year(side),
            standing: viewModel.standingCount(on: side),
            total: viewModel.places.count,
            moments: viewModel.moments,
            canStepBack: viewModel.canStep(side, by: -1),
            canStepForward: viewModel.canStep(side, by: 1),
            onStep: { ticks in withAnimation(reduceMotion ? nil : .snappy) { viewModel.step(side, by: ticks) } },
            onPick: { year in withAnimation(reduceMotion ? nil : .snappy) { viewModel.set(side, to: year) } }
        )
    }

    @ViewBuilder
    private var stateOverlay: some View {
        switch viewModel.state {
        case .idle, .loaded:
            EmptyView()
        case .loading:
            ProgressView { Text(L10n.Map.loading) }
                .padding(Spacing.l)
                .background(.regularMaterial, in: .rect(cornerRadius: 16))
        case .failed(let error):
            ErrorView(title: L10n.Map.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
            .background(.regularMaterial)
        }
    }
}

@MainActor
private func previewComparison(
    left: Int? = -3_000,
    right: Int? = nil,
    service: MockPlaceService = MockPlaceService()
) -> some View {
    YearComparisonView(viewModel: YearComparisonViewModel(
        leftYear: left,
        rightYear: right,
        scale: DeepTimeScale(currentYear: 2026),
        placeService: service,
        mapLayerService: MockMapLayerService(),
        historyEventService: MockHistoryEventService()
    ))
    .environment(AppRouter())
}

#Preview {
    previewComparison()
}

#Preview("Doggerland vs Bronze Age, dark") {
    previewComparison(left: -8_000, right: -1_500)
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    previewComparison()
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewComparison(service: MockPlaceService(behavior: .failure(.network)))
}
