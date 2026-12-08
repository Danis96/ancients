//
//  SearchFilterBar.swift
//  ancientPlaces
//

import SwiftUI

/// Era, Kind and Region menus (multi-select), plus "Clear Filters" while any is on.
/// Scrolls sideways when the text is large.
struct SearchFilterBar: View {
    let viewModel: PlaceSearchViewModel

    var body: some View {
        let filter = viewModel.filter

        ScrollView(.horizontal) {
            HStack(spacing: Spacing.s) {
                FilterMenu(title: L10n.Search.filterEra, selectedCount: filter.eras.count) {
                    ForEach(viewModel.availableEras, id: \.self) { era in
                        Toggle(isOn: Binding(get: { viewModel.filter.eras.contains(era) }, set: { _ in viewModel.toggle(era) })) {
                            Text(era.title)
                        }
                    }
                }
                FilterMenu(title: L10n.Search.filterKind, selectedCount: filter.kinds.count) {
                    ForEach(viewModel.availableKinds) { kind in
                        Toggle(isOn: Binding(get: { viewModel.filter.kinds.contains(kind) }, set: { _ in viewModel.toggle(kind) })) {
                            Label { Text(kind.title) } icon: { Image(systemName: kind.icon) }
                        }
                    }
                }
                FilterMenu(title: L10n.Search.filterRegion, selectedCount: filter.regions.count) {
                    ForEach(viewModel.availableRegions) { region in
                        Toggle(isOn: Binding(get: { viewModel.filter.regions.contains(region) }, set: { _ in viewModel.toggle(region) })) {
                            Text(region.title)
                        }
                    }
                }
                if filter.isActive {
                    Button { viewModel.clearFilters() } label: {
                        Text(L10n.Search.clearFilters)
                            .font(.subheadline.weight(.semibold))
                            .lineLimit(1)
                            .frame(minHeight: 44)
                    }
                    .buttonStyle(.borderless)
                    .transition(.opacity)
                }
            }
            .animation(.snappy, value: filter.isActive)
        }
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
    }
}

/// Capsule menu, tinted while it has chosen values. Stays open while toggling, for picking several.
private struct FilterMenu<Content: View>: View {
    let title: LocalizedStringResource
    let selectedCount: Int
    @ViewBuilder let content: () -> Content

    var body: some View {
        Menu {
            content()
                .menuActionDismissBehavior(.disabled)
        } label: {
            HStack(spacing: 4) {
                Text(label)
                    .lineLimit(1)
                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .accessibilityHidden(true)
            }
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(isActive ? Color.accentColor : .primary)
            .padding(.horizontal, Spacing.m - 4)
            .padding(.vertical, 6)
            .background(
                isActive ? AnyShapeStyle(Color.accentColor.opacity(0.15)) : AnyShapeStyle(Color(.tertiarySystemFill)),
                in: .capsule
            )
            .frame(minHeight: 44)
            .contentShape(.rect)
        }
        .accessibilityLabel(Text(title))
        .accessibilityValue(isActive ? Text(selectedCount, format: .number) : Text(L10n.Search.filterNoneSelected))
    }

    private var isActive: Bool { selectedCount > 0 }

    private var label: LocalizedStringResource {
        isActive ? L10n.Search.filterWithCount(String(localized: title), selectedCount) : title
    }
}

@MainActor
private func previewBar(_ filter: PlaceFilter = PlaceFilter()) -> some View {
    let viewModel = PlaceSearchViewModel(
        placeService: MockPlaceService(),
        locationService: MockLocationService(),
        discovery: DiscoveryStore(filter: filter)
    )
    return SearchFilterBar(viewModel: viewModel)
        .padding(Spacing.m)
        .task { await viewModel.load() }
}

#Preview {
    previewBar()
}

#Preview("Active, dark") {
    previewBar(PlaceFilter(eras: [.neolithic, .bronzeAge], kinds: [.tomb]))
        .preferredColorScheme(.dark)
}

#Preview("Large text") {
    previewBar(PlaceFilter(regions: [.americas]))
        .dynamicTypeSize(.accessibility3)
}
