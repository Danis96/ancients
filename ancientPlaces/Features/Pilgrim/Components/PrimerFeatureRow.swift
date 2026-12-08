//
//  PrimerFeatureRow.swift
//  ancientPlaces
//

import SwiftUI

/// Icon, bold title and a detail line, like the rows of Apple's privacy and feature primers.
struct PrimerFeatureRow: View {
    let systemImage: String
    let title: LocalizedStringResource
    let detail: LocalizedStringResource

    @ScaledMetric(relativeTo: .title2) private var iconWidth: CGFloat = 36

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.m) {
            Image(systemName: systemImage)
                .font(.title2)
                .foregroundStyle(.tint)
                .frame(width: iconWidth)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                Text(detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VStack(spacing: Spacing.m) {
        PrimerFeatureRow(systemImage: "heart.text.square", title: L10n.Pilgrim.Primer.healthTitle, detail: L10n.Pilgrim.Primer.healthDetail)
        PrimerFeatureRow(systemImage: "lock", title: L10n.Pilgrim.Primer.deviceTitle, detail: L10n.Pilgrim.Primer.deviceDetail)
    }
    .padding(Spacing.m)
}

#Preview("Dark, AX5") {
    PrimerFeatureRow(systemImage: "lock", title: L10n.Pilgrim.Primer.deviceTitle, detail: L10n.Pilgrim.Primer.deviceDetail)
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}
