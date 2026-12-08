//
//  DeepTimeRulerThumbnails.swift
//  ancientPlaces
//

import SwiftUI

/// Round site photos at their build year on the ruler. Zoomed in, sites with room beside them also show their name.
struct DeepTimeRulerThumbnails: View {
    let window: DeepTimeWindow
    let places: [Place]
    let highlightedPlaceID: Place.ID?
    let width: CGFloat

    private struct Item: Identifiable {
        let place: Place
        let centerX: CGFloat
        /// Room for a name to the right, 0 when there is none.
        let nameWidth: CGFloat
        var id: Place.ID { place.id }
    }

    private var items: [Item] {
        let size = DeepTimeRuler.Metrics.thumbnail
        let half = size / 2
        let visible = places
            .map { (place: $0, x: window.fraction(of: $0.builtYear) * width) }
            .filter { window.isZoomed ? (-half...(width + half)).contains($0.x) : true }
            .sorted { $0.x < $1.x }
        return visible.enumerated().map { index, entry in
            let centerX = min(max(entry.x, half), width - half)
            let nextX = index + 1 < visible.count ? visible[index + 1].x - half : width
            let room = nextX - (centerX + half) - 6
            let showsName = window.isZoomed && room >= DeepTimeRuler.Metrics.minNameWidth
            return Item(place: entry.place, centerX: centerX, nameWidth: showsName ? room : 0)
        }
    }

    var body: some View {
        ForEach(items) { item in
            thumbnail(item)
        }
    }

    private func thumbnail(_ item: Item) -> some View {
        let size = DeepTimeRuler.Metrics.thumbnail
        let isHighlighted = highlightedPlaceID == item.place.id
        let isDimmed = highlightedPlaceID != nil && !isHighlighted
        return HStack(spacing: 4) {
            PlaceImageView(image: item.place.image, aspectRatio: 1, maxPointSize: size)
                .frame(width: size, height: size)
                .clipShape(.circle)
                .overlay {
                    Circle().strokeBorder(isHighlighted ? Color.accentColor : .white, lineWidth: isHighlighted ? 2 : 1.5)
                }
                .shadow(color: .black.opacity(0.2), radius: 1.5, y: 0.5)
            if item.nameWidth > 0 {
                Text(item.place.name)
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .frame(maxWidth: item.nameWidth, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .transition(.opacity)
            }
        }
        .opacity(isDimmed ? 0.5 : 1)
        .offset(x: item.centerX - size / 2, y: 1)
    }
}
