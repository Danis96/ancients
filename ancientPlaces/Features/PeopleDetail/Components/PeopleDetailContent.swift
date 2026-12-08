//
//  PeopleDetailContent.swift
//  ancientPlaces
//

import SwiftUI

/// Photo, name, period and region, then About and Religion cards. The Religion card opens the religion sheet.
struct PeopleDetailContent: View {
    let people: People
    let onBack: (() -> Void)?
    let onClose: () -> Void
    let onOpenReligion: () -> Void

    @ScaledMetric(relativeTo: .title) private var nameSize: CGFloat = 30

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.l) {
            VStack(alignment: .leading, spacing: Spacing.m) {
                header
                PlaceImageView(image: people.image)
                    .clipShape(.rect(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text(people.imageCaption)
                    Text(L10n.PlaceDetail.photoCredit(people.imageCredit))
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }

            GroupedCard(padding: 0) {
                VStack(spacing: 0) {
                    infoRow(L10n.People.period, people.period, icon: "clock")
                    Divider().padding(.leading, Spacing.m)
                    infoRow(L10n.People.region, people.region, icon: "mappin.and.ellipse")
                }
            }

            PlaceSection(title: L10n.People.about) {
                GroupedCard { Text(people.summary).font(.body) }
            }

            PlaceSection(title: L10n.People.religion) {
                PeopleReligionCard(people: people, onOpen: onOpenReligion)
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.top, Spacing.m)
        .padding(.bottom, Spacing.l)
    }

    private var header: some View {
        HStack(alignment: .top, spacing: Spacing.s) {
            if let onBack {
                Button(action: onBack) { CircleIcon(systemName: "chevron.left") }
                    .accessibilityLabel(Text(L10n.People.back))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(people.name)
                    .font(.system(size: nameSize, weight: .bold, design: .rounded))
                    .accessibilityAddTraits(.isHeader)
                Text(people.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button(action: onClose) { CircleIcon(systemName: "xmark") }
                .accessibilityLabel(Text(L10n.Common.close))
        }
        .buttonStyle(.plain)
    }

    private func infoRow(_ title: LocalizedStringResource, _ value: LocalizedStringResource, icon: String) -> some View {
        LabeledContent {
            Text(value).multilineTextAlignment(.trailing)
        } label: {
            Label { Text(title) } icon: { Image(systemName: icon) }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.vertical, Spacing.s + 4)
    }
}

#Preview {
    ScrollView {
        PeopleDetailContent(people: HardcodedPlaceService.egyptians, onBack: {}, onClose: {}, onOpenReligion: {})
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ScrollView {
        PeopleDetailContent(people: HardcodedPlaceService.minoans, onBack: nil, onClose: {}, onOpenReligion: {})
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
