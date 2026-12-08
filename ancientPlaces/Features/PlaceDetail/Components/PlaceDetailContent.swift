//
//  PlaceDetailContent.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Apple Maps place card. Medium detent: header, quick facts, actions, photo.
/// Large detent continues with About, In Deep Time, comparisons, details, location, Look Around and the photo credit.
/// Look Around arrives late, so it sits below the location card: its insertion never shifts content being read.
struct PlaceDetailContent: View {
    let place: Place
    let age: Int
    let allPlaces: [Place]
    let people: [People]
    let comparisons: [PlaceComparison]
    var lookAroundScene: MKLookAroundScene?
    /// Static location map; a placeholder shows until it is drawn.
    var mapSnapshot: UIImage?
    let scale: DeepTimeScale
    let mapsURL: URL?
    let onClose: () -> Void
    let onShowInTime: () -> Void
    let onSelectPlace: (Place.ID) -> Void
    let onSelectPeople: (People.ID) -> Void
    /// Opens Compare Sites with this place and, optionally, another.
    var onCompare: (Place.ID?) -> Void = { _ in }
    /// Opens Sun Path for this place.
    var onOpenSunPath: () -> Void = {}
    /// The location map's size or appearance changed: draw a new picture for it.
    var onMapSizeChange: (MapSnapshotSize) async -> Void = { _ in }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.l) {
            VStack(alignment: .leading, spacing: Spacing.m) {
                PlaceHeader(place: place, shareURL: mapsURL, onCompare: { onCompare(nil) }, onClose: onClose)
                PlaceQuickFacts(place: place, age: age)
                PlaceActions(mapsURL: mapsURL, onShowInTime: onShowInTime)
                PlaceImageView(image: place.image, maxPointSize: 600)
                    .clipShape(.rect(cornerRadius: 12))
            }

            PlaceSection(title: L10n.PlaceDetail.about) {
                GroupedCard { Text(place.summary).font(.body) }
            }

            PlaceSunPathRow(alignment: place.solarAlignments.first, onOpen: onOpenSunPath)

            if !people.isEmpty {
                PlaceSection(title: L10n.People.sectionTitle) {
                    PlacePeopleList(people: people, onSelect: onSelectPeople)
                }
            }

            PlaceSection(title: L10n.Life.title) {
                PlaceLifeCard(place: place, currentYear: scale.currentYear)
            }

            PlaceSection(title: L10n.PlaceDetail.inDeepTime) {
                DeepTimeCard(place: place, places: allPlaces, scale: scale)
            }

            if !comparisons.isEmpty {
                PlaceSection(title: L10n.PlaceDetail.otherPlaces) {
                    PlaceComparisons(comparisons: comparisons, onSelect: onSelectPlace, onCompare: { onCompare($0) })
                }
            }

            if !place.facts.isEmpty {
                PlaceSection(title: L10n.PlaceDetail.details) {
                    PlaceFactsCard(facts: place.facts)
                }
            }

            PlaceSection(title: L10n.PlaceDetail.location) {
                PlaceLocationCard(place: place, mapsURL: mapsURL, snapshot: mapSnapshot, onSizeChange: onMapSizeChange)
            }

            if let lookAroundScene {
                PlaceSection(title: L10n.PlaceDetail.lookAround) {
                    PlaceLookAroundCard(scene: lookAroundScene, placeName: place.name)
                }
            }

            Text(L10n.PlaceDetail.photoCredit(String(localized: place.imageCredit)))
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, Spacing.m)
        .padding(.top, Spacing.m)
        .padding(.bottom, Spacing.l)
    }
}

@MainActor
private func previewContent(_ place: Place) -> some View {
    ScrollView {
        PlaceDetailContent(
            place: place,
            age: 5_000,
            allPlaces: HardcodedPlaceService.places,
            people: place.peopleIds.compactMap { id in HardcodedPlaceService.peoples.first { $0.id == id } },
            comparisons: [PlaceComparison(place: HardcodedPlaceService.giza, years: 440, isLater: true)],
            scale: DeepTimeScale(currentYear: 2026),
            mapsURL: URL(string: "https://maps.apple.com"),
            onClose: {},
            onShowInTime: {},
            onSelectPlace: { _ in },
            onSelectPeople: { _ in }
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview {
    previewContent(HardcodedPlaceService.stonehenge)
}

#Preview("Dark, long text") {
    previewContent(HardcodedPlaceService.goboklitepe)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
