//
//  SitePickerMenu.swift
//  ancientPlaces
//

import SwiftUI

/// Grouped-style row showing the chosen site (or "Choose a Site") that opens a menu of every site, oldest first.
struct SitePickerMenu: View {
    let label: LocalizedStringResource
    let selected: Place?
    let places: [Place]
    let onSelect: (Place.ID) -> Void

    @ScaledMetric(relativeTo: .body) private var thumbnailSize: CGFloat = 36

    var body: some View {
        Menu {
            ForEach(places) { place in
                Button { onSelect(place.id) } label: {
                    if place.id == selected?.id {
                        Label { Text(place.name) } icon: { Image(systemName: "checkmark") }
                    } else {
                        Text(place.name)
                    }
                }
            }
        } label: {
            HStack(spacing: Spacing.m - 4) {
                if let selected {
                    PlaceImageView(image: selected.image, aspectRatio: 1)
                        .frame(width: thumbnailSize, height: thumbnailSize)
                        .clipShape(.circle)
                    VStack(alignment: .leading, spacing: 0) {
                        Text(selected.name)
                            .font(.body.weight(.semibold))
                            .fontDesign(.rounded)
                            .foregroundStyle(.primary)
                        Text(L10n.Common.approxYear(selected.builtYear))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundStyle(Color.accentColor)
                        .frame(width: thumbnailSize, height: thumbnailSize)
                    Text(L10n.SiteCompare.choose)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                }
                Spacer(minLength: Spacing.s)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s + 2)
            .frame(minHeight: 44)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(label))
        .accessibilityValue(selected.map { Text($0.name) } ?? Text(L10n.SiteCompare.choose))
    }
}

#Preview {
    GroupedCard(padding: 0) {
        VStack(spacing: 0) {
            SitePickerMenu(label: L10n.SiteCompare.first, selected: HardcodedPlaceService.goboklitepe, places: HardcodedPlaceService.places) { _ in }
            Divider()
            SitePickerMenu(label: L10n.SiteCompare.second, selected: nil, places: HardcodedPlaceService.places) { _ in }
        }
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, large text") {
    SitePickerMenu(label: L10n.SiteCompare.first, selected: HardcodedPlaceService.machupicchu, places: HardcodedPlaceService.places) { _ in }
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
