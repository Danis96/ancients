//
//  MapFilterBadge.swift
//  ancientPlaces
//

import SwiftUI

/// Material capsule shown while search filters hide pins: "Showing 5 of 20" opens search, ✕ clears the filters.
struct MapFilterBadge: View {
    let shown: Int
    let total: Int
    let onOpen: () -> Void
    let onClear: () -> Void

    var body: some View {
        HStack(spacing: 0) {
            Button(action: onOpen) {
                Label {
                    Text(L10n.MapFilter.showing(shown, of: total))
                        .monospacedDigit()
                } icon: {
                    Image(systemName: "line.3.horizontal.decrease.circle.fill")
                        .foregroundStyle(Color.accentColor)
                }
                .padding(.leading, Spacing.m - 4)
                .frame(minHeight: 44)
                .contentShape(.rect)
            }
            .accessibilityHint(Text(L10n.MapFilter.hint))

            Button(action: onClear) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.secondary)
                    .frame(minWidth: 44, minHeight: 44)
                    .contentShape(.rect)
            }
            .accessibilityLabel(Text(L10n.Search.clearFilters))
        }
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(.primary)
        .buttonStyle(.plain)
        .background(.regularMaterial, in: .capsule)
        .shadow(color: .black.opacity(0.12), radius: 4, y: 1)
    }
}

#Preview {
    MapFilterBadge(shown: 5, total: 20, onOpen: {}, onClear: {})
        .padding(Spacing.l)
        .background(Color(.systemTeal).opacity(0.3))
}

#Preview("Dark, large text") {
    MapFilterBadge(shown: 12, total: 20, onOpen: {}, onClear: {})
        .padding(Spacing.l)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
