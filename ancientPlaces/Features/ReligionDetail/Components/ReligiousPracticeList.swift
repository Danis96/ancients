//
//  ReligiousPracticeList.swift
//  ancientPlaces
//

import SwiftUI

/// Rituals as rows with a symbol, a title and a short description.
struct ReligiousPracticeList: View {
    let practices: [ReligiousPractice]

    @ScaledMetric(relativeTo: .body) private var iconWidth: CGFloat = 28

    var body: some View {
        GroupedCard(padding: 0) {
            VStack(spacing: 0) {
                ForEach(practices) { practice in
                    row(practice)
                    if practice.id != practices.last?.id {
                        Divider().padding(.leading, Spacing.m + iconWidth + Spacing.m - 4)
                    }
                }
            }
        }
    }

    private func row(_ practice: ReligiousPractice) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: Spacing.m - 4) {
            Image(systemName: practice.symbol)
                .foregroundStyle(.tint)
                .frame(width: iconWidth)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(practice.title)
                    .font(.headline)
                Text(practice.detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, Spacing.m)
        .padding(.vertical, Spacing.s + 4)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ScrollView {
        ReligiousPracticeList(practices: HardcodedPlaceService.egyptianReligion.practices)
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ScrollView {
        ReligiousPracticeList(practices: HardcodedPlaceService.boyneReligion.practices)
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
