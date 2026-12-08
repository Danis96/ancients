//
//  CircleIcon.swift
//  ancientPlaces
//

import SwiftUI

/// 30 pt gray circle with a symbol and a 44 pt hit area.
struct CircleIcon: View {
    let systemName: String
    @ScaledMetric(relativeTo: .body) private var diameter: CGFloat = 30

    var body: some View {
        Image(systemName: systemName)
            .font(.subheadline.weight(.bold))
            .foregroundStyle(.secondary)
            .frame(width: diameter, height: diameter)
            .background(Color(.tertiarySystemFill), in: .circle)
            .frame(minWidth: 44, minHeight: 44)
            .contentShape(.rect)
    }
}

#Preview {
    HStack {
        CircleIcon(systemName: "chevron.left")
        CircleIcon(systemName: "xmark")
    }
    .padding(Spacing.m)
}

#Preview("Dark, large text") {
    CircleIcon(systemName: "xmark")
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
