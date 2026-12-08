//
//  MapSearchButton.swift
//  ancientPlaces
//

import SwiftUI

/// Round material button above the style menu that opens the search sheet.
struct MapSearchButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundStyle(.primary)
                .frame(width: 44, height: 44)
                .background(.regularMaterial, in: .circle)
                .shadow(color: .black.opacity(0.12), radius: 4, y: 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(L10n.Search.title))
        .accessibilityHint(Text(L10n.Search.buttonHint))
    }
}

#Preview {
    MapSearchButton {}
        .padding(Spacing.l)
        .background(Color(.systemTeal).opacity(0.3))
}

#Preview("Dark, large text") {
    MapSearchButton {}
        .padding(Spacing.l)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
