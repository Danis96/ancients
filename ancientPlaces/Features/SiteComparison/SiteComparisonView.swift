//
//  SiteComparisonView.swift
//  ancientPlaces
//

import SwiftUI

/// Sheet: two site pickers, then which is older, a shared lifespan axis and how the two lives overlap.
struct SiteComparisonView: View {
    @State private var viewModel: SiteComparisonViewModel
    @Environment(AppRouter.self) private var router
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(viewModel: SiteComparisonViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .task { await viewModel.load() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .failed(let error):
            ErrorView(title: L10n.Map.errorTitle, error: error) {
                Task { await viewModel.load() }
            }
        case .loaded:
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.l) {
                    header
                    pickers
                    result
                }
                .padding(Spacing.m)
                .animation(reduceMotion ? nil : .snappy, value: viewModel.comparison)
            }
        }
    }

    private var header: some View {
        HStack(alignment: .center, spacing: Spacing.s) {
            Text(L10n.SiteCompare.title)
                .font(.title2.weight(.bold))
                .fontDesign(.rounded)
                .accessibilityAddTraits(.isHeader)
                .frame(maxWidth: .infinity, alignment: .leading)
            Button { router.dismissModal() } label: { CircleIcon(systemName: "xmark") }
                .buttonStyle(.plain)
                .accessibilityLabel(Text(L10n.Common.close))
        }
    }

    private var pickers: some View {
        GroupedCard(padding: 0) {
            VStack(spacing: 0) {
                SitePickerMenu(label: L10n.SiteCompare.first, selected: viewModel.first, places: viewModel.places) {
                    viewModel.choose($0, for: .first)
                }
                HStack {
                    Divider().frame(maxWidth: .infinity)
                    Button { viewModel.swap() } label: {
                        CircleIcon(systemName: "arrow.up.arrow.down")
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text(L10n.SiteCompare.swap))
                    .disabled(viewModel.first == nil || viewModel.second == nil)
                }
                .padding(.trailing, Spacing.s)
                SitePickerMenu(label: L10n.SiteCompare.second, selected: viewModel.second, places: viewModel.places) {
                    viewModel.choose($0, for: .second)
                }
            }
        }
    }

    @ViewBuilder
    private var result: some View {
        if let comparison = viewModel.comparison, let headline = viewModel.headline {
            VStack(alignment: .leading, spacing: Spacing.m) {
                Text(headline)
                    .font(.title3.weight(.semibold))
                    .fontDesign(.rounded)
                    .fixedSize(horizontal: false, vertical: true)

                GroupedCard {
                    LifespanBars(comparison: comparison, currentYear: viewModel.scale.currentYear)
                }

                GroupedCard {
                    VStack(alignment: .leading, spacing: Spacing.m) {
                        ForEach(Array(viewModel.details.enumerated()), id: \.offset) { index, line in
                            Label {
                                Text(line)
                                    .fixedSize(horizontal: false, vertical: true)
                            } icon: {
                                Image(systemName: index == 0 && viewModel.details.count > 1 ? "hammer" : "clock")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .transition(.opacity)
        } else {
            ContentUnavailableView {
                Label { Text(L10n.SiteCompare.choose) } icon: { Image(systemName: "arrow.left.arrow.right") }
            } description: {
                Text(L10n.SiteCompare.chooseMessage)
            }
        }
    }
}

@MainActor
private func previewCompare(_ first: Place.ID?, _ second: Place.ID?, service: MockPlaceService = MockPlaceService()) -> some View {
    Color.clear.sheet(isPresented: .constant(true)) {
        SiteComparisonView(viewModel: SiteComparisonViewModel(
            firstID: first,
            secondID: second,
            scale: DeepTimeScale(currentYear: 2026),
            placeService: service
        ))
        .presentationDetents([.medium, .large])
    }
    .environment(AppRouter())
}

#Preview {
    previewCompare("goboklitepe", "stonehenge")
}

#Preview("Overlap, dark") {
    previewCompare("giza", "stonehenge")
        .preferredColorScheme(.dark)
}

#Preview("One site, long text") {
    previewCompare("machupicchu", nil)
        .dynamicTypeSize(.accessibility3)
}

#Preview("Error") {
    previewCompare("giza", "ur", service: MockPlaceService(behavior: .failure(.network)))
}
