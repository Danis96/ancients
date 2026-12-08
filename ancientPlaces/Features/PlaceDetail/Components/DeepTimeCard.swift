//
//  DeepTimeCard.swift
//  ancientPlaces
//

import SwiftUI

/// The site on the 12,000-year ruler, with its era band and an optional note.
struct DeepTimeCard: View {
    let place: Place
    let places: [Place]
    let scale: DeepTimeScale

    var body: some View {
        GroupedCard {
            VStack(alignment: .leading, spacing: Spacing.s) {
                DeepTimeRuler(
                    scale: scale,
                    places: places,
                    highlightedPlaceID: place.id,
                    band: place.era.yearRange
                )
                // ~90 clipped, shadowed thumbnails: flattened into one layer so scrolling only moves a texture.
                .drawingGroup()
                HStack(spacing: 6) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.accentColor.opacity(0.35))
                        .frame(width: 12, height: 8)
                        .accessibilityHidden(true)
                    Text(place.era.title)
                        .font(.subheadline.weight(.semibold))
                        .fontDesign(.rounded)
                }
                if let note = place.deepTimeNote {
                    Text(note)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

#Preview {
    DeepTimeCard(place: HardcodedPlaceService.goboklitepe, places: HardcodedPlaceService.places, scale: DeepTimeScale(currentYear: 2026))
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    DeepTimeCard(place: HardcodedPlaceService.giza, places: HardcodedPlaceService.places, scale: DeepTimeScale(currentYear: 2026))
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
