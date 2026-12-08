//
//  ReligionDetailContent.swift
//  ancientPlaces
//

import SwiftUI

/// Header and gallery, then overview, evidence, figures, practices, afterlife, facts and sacred places.
struct ReligionDetailContent: View {
    let religion: Religion
    let sacredPlaces: [Place]
    @Binding var selectedImageIndex: Int
    let selectedImage: ReligionImage?
    let onBack: (() -> Void)?
    let onClose: () -> Void
    let onSelectPlace: (Place.ID) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.l) {
            VStack(alignment: .leading, spacing: Spacing.m) {
                ReligionHeader(religion: religion, onBack: onBack, onClose: onClose)
                if !religion.gallery.isEmpty {
                    ReligionGallery(images: religion.gallery, selectedIndex: $selectedImageIndex, selected: selectedImage)
                }
            }

            PlaceSection(title: L10n.Religion.overview) {
                GroupedCard { Text(religion.overview).font(.body) }
            }

            PlaceSection(title: L10n.Religion.howWeKnow) {
                ReligionEvidenceCard(evidence: religion.evidence, note: religion.evidenceNote)
            }

            if !religion.figures.isEmpty {
                PlaceSection(title: L10n.Religion.figures) {
                    SacredFigureGrid(figures: religion.figures)
                }
            }

            if !religion.practices.isEmpty {
                PlaceSection(title: L10n.Religion.practices) {
                    ReligiousPracticeList(practices: religion.practices)
                }
            }

            PlaceSection(title: L10n.Religion.afterlife) {
                GroupedCard {
                    Label {
                        Text(religion.afterlife).font(.body)
                    } icon: {
                        Image(systemName: "moon.stars").foregroundStyle(.tint)
                    }
                }
            }

            ReligionFactsCard(established: religion.established, debated: religion.debated)

            if !sacredPlaces.isEmpty {
                PlaceSection(title: L10n.Religion.sacredPlaces) {
                    SacredPlaceList(places: sacredPlaces, onSelect: onSelectPlace)
                }
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.top, Spacing.m)
        .padding(.bottom, Spacing.l)
    }
}

/// Name and tradition with Back and Close buttons.
private struct ReligionHeader: View {
    let religion: Religion
    let onBack: (() -> Void)?
    let onClose: () -> Void

    @ScaledMetric(relativeTo: .title) private var nameSize: CGFloat = 30

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.s) {
            if let onBack {
                Button(action: onBack) { CircleIcon(systemName: "chevron.left") }
                    .accessibilityLabel(Text(L10n.Religion.back))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(religion.name)
                    .font(.system(size: nameSize, weight: .bold, design: .rounded))
                    .accessibilityAddTraits(.isHeader)
                Text(religion.tradition)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button(action: onClose) { CircleIcon(systemName: "xmark") }
                .accessibilityLabel(Text(L10n.Common.close))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ScrollView {
        ReligionDetailContent(
            religion: HardcodedPlaceService.egyptianReligion,
            sacredPlaces: [HardcodedPlaceService.giza, HardcodedPlaceService.djoser],
            selectedImageIndex: .constant(0),
            selectedImage: HardcodedPlaceService.egyptianReligion.gallery.first,
            onBack: {},
            onClose: {},
            onSelectPlace: { _ in }
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ScrollView {
        ReligionDetailContent(
            religion: HardcodedPlaceService.maltaReligion,
            sacredPlaces: [HardcodedPlaceService.ggantija],
            selectedImageIndex: .constant(0),
            selectedImage: HardcodedPlaceService.maltaReligion.gallery.first,
            onBack: nil,
            onClose: {},
            onSelectPlace: { _ in }
        )
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
