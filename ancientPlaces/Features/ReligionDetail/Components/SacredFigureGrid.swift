//
//  SacredFigureGrid.swift
//  ancientPlaces
//

import SwiftUI

/// Tiles of gods or sacred figures. Two columns on phones, one at large text sizes.
struct SacredFigureGrid: View {
    let figures: [SacredFigure]

    @ScaledMetric(relativeTo: .body) private var minTileWidth: CGFloat = 150

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: minTileWidth), spacing: Spacing.s + 4)], spacing: Spacing.s + 4) {
            ForEach(figures) { figure in
                SacredFigureTile(figure: figure)
            }
        }
    }
}

private struct SacredFigureTile: View {
    let figure: SacredFigure

    @ScaledMetric(relativeTo: .body) private var iconSize: CGFloat = 36

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Image(systemName: figure.symbol)
                .font(.body.weight(.semibold))
                .foregroundStyle(.tint)
                .frame(width: iconSize, height: iconSize)
                .background(Color.accentColor.opacity(0.12), in: .circle)
                .accessibilityHidden(true)
            Text(figure.name)
                .font(.headline)
            Text(figure.role)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .padding(Spacing.m - 4)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12))
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ScrollView {
        SacredFigureGrid(figures: HardcodedPlaceService.sumerianReligion.figures)
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ScrollView {
        SacredFigureGrid(figures: HardcodedPlaceService.gobekliTepeReligion.figures)
            .padding(Spacing.m)
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
