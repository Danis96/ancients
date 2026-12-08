//
//  ReligionGallery.swift
//  ancientPlaces
//

import SwiftUI

/// Swipeable photos shown whole, with the caption and credit of the photo in view.
struct ReligionGallery: View {
    let images: [ReligionImage]
    @Binding var selectedIndex: Int
    let selected: ReligionImage?

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            TabView(selection: $selectedIndex) {
                ForEach(Array(images.enumerated()), id: \.element.id) { index, item in
                    PlaceImageView(image: item.image, aspectRatio: 4.0 / 3.0, contentMode: .fit)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: images.count > 1 ? .always : .never))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .aspectRatio(4.0 / 3.0, contentMode: .fit)
            .clipShape(.rect(cornerRadius: 12))
            // The photos are decorative; the caption below carries the meaning.
            .accessibilityHidden(true)

            if let selected {
                VStack(alignment: .leading, spacing: 2) {
                    Text(selected.caption)
                    Text(L10n.PlaceDetail.photoCredit(selected.credit))
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
                .accessibilityElement(children: .combine)
                .animation(nil, value: selectedIndex)
            }
        }
    }
}

#Preview {
    ReligionGallery(
        images: HardcodedPlaceService.minoanReligion.gallery,
        selectedIndex: .constant(0),
        selected: HardcodedPlaceService.minoanReligion.gallery.first
    )
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ReligionGallery(
        images: HardcodedPlaceService.maltaReligion.gallery,
        selectedIndex: .constant(2),
        selected: HardcodedPlaceService.maltaReligion.gallery.last
    )
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
