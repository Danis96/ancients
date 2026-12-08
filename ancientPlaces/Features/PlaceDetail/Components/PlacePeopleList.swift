//
//  PlacePeopleList.swift
//  ancientPlaces
//

import SwiftUI

/// Rows with a photo, name and period that open the people's sheet.
struct PlacePeopleList: View {
    let people: [People]
    let onSelect: (People.ID) -> Void

    var body: some View {
        GroupedCard(padding: 0) {
            VStack(spacing: 0) {
                ForEach(people) { item in
                    row(item)
                    if item.id != people.last?.id {
                        Divider().padding(.leading, Spacing.m + 44 + Spacing.m - 4)
                    }
                }
            }
        }
    }

    private func row(_ item: People) -> some View {
        Button {
            onSelect(item.id)
        } label: {
            HStack(spacing: Spacing.m - 4) {
                PlaceImageView(image: item.image, aspectRatio: 1, maxPointSize: 44)
                    .frame(width: 44, height: 44)
                    .clipShape(.circle)
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.name)
                        .font(.body)
                        .foregroundStyle(.primary)
                    Text(L10n.Common.separated(String(localized: item.period), String(localized: item.religion)))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s + 2)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PlacePeopleList(people: [HardcodedPlaceService.egyptians]) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    PlacePeopleList(people: [HardcodedPlaceService.minoans, HardcodedPlaceService.maltaTempleBuilders]) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
