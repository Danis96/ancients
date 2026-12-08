//
//  PeopleReligionCard.swift
//  ancientPlaces
//

import SwiftUI

/// Religion name and summary, with a row that opens the religion sheet. The whole card is the button.
struct PeopleReligionCard: View {
    let people: People
    let onOpen: () -> Void

    var body: some View {
        Button(action: onOpen) {
            GroupedCard(padding: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: Spacing.s) {
                        Label {
                            Text(people.religion).font(.headline)
                        } icon: {
                            Image(systemName: "sparkles").foregroundStyle(.tint)
                        }
                        Text(people.religionSummary)
                            .font(.body)
                            .multilineTextAlignment(.leading)
                    }
                    .padding(Spacing.m)

                    Divider().padding(.leading, Spacing.m)

                    HStack(spacing: Spacing.s) {
                        Text(L10n.Religion.learnMore)
                            .foregroundStyle(.tint)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Image(systemName: "chevron.right")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.tertiary)
                            .accessibilityHidden(true)
                    }
                    .padding(.horizontal, Spacing.m)
                    .padding(.vertical, Spacing.s + 4)
                }
            }
            .foregroundStyle(.primary)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityHint(Text(L10n.Religion.learnMoreHint))
    }
}

#Preview {
    PeopleReligionCard(people: HardcodedPlaceService.egyptians) {}
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    PeopleReligionCard(people: HardcodedPlaceService.minoans) {}
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
