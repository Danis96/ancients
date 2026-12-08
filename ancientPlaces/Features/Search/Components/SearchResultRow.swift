//
//  SearchResultRow.swift
//  ancientPlaces
//

import SwiftUI

/// Photo thumbnail, name, era · country, and the build year (or the distance for Nearby rows).
/// At accessibility text sizes the trailing value moves under the subtitle.
struct SearchResultRow: View {
    let place: Place
    /// Meters from the user. `nil` shows the build year instead.
    var distance: Double? = nil
    let action: () -> Void

    @ScaledMetric(relativeTo: .body) private var thumbnailSize: CGFloat = 44
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.m - 4) {
                PlaceImageView(image: place.image, aspectRatio: 1)
                    .frame(width: thumbnailSize, height: thumbnailSize)
                    .clipShape(.rect(cornerRadius: 8))

                VStack(alignment: .leading, spacing: 2) {
                    Text(place.name)
                        .font(.body.weight(.semibold))
                        .fontDesign(.rounded)
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if dynamicTypeSize.isAccessibilitySize {
                        trailing
                    }
                }

                if !dynamicTypeSize.isAccessibilitySize {
                    Spacer(minLength: Spacing.s)
                    trailing
                }
            }
            .contentShape(.rect)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(L10n.Map.markerLabel(
            name: String(localized: place.name),
            era: String(localized: place.era.title),
            country: String(localized: place.country)
        )))
        .accessibilityValue(trailing)
        .accessibilityAddTraits(.isButton)
    }

    private var subtitle: LocalizedStringResource {
        L10n.Common.separated(String(localized: place.era.title), String(localized: place.country))
    }

    private var trailing: Text {
        let text = if let distance {
            Text(Measurement(value: distance, unit: UnitLength.meters), format: .measurement(width: .abbreviated, usage: .road))
        } else {
            Text(L10n.Common.approxYear(place.builtYear))
        }
        return text
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .monospacedDigit()
    }
}

#Preview {
    List {
        SearchResultRow(place: HardcodedPlaceService.stonehenge) {}
        SearchResultRow(place: HardcodedPlaceService.giza, distance: 3_512_000) {}
    }
}

#Preview("Dark, large text") {
    List {
        SearchResultRow(place: HardcodedPlaceService.goboklitepe) {}
        SearchResultRow(place: HardcodedPlaceService.newgrange, distance: 452_300) {}
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
