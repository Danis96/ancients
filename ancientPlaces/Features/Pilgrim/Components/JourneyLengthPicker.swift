//
//  JourneyLengthPicker.swift
//  ancientPlaces
//

import SwiftUI

/// Short / Standard / Long as an inset list with a checkmark, steps and an estimate in weeks.
struct JourneyLengthPicker: View {
    let selection: JourneyLength
    let onSelect: (JourneyLength) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text(L10n.Pilgrim.Length.header)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
                .padding(.horizontal, Spacing.m)
                .accessibilityAddTraits(.isHeader)
            VStack(spacing: 0) {
                ForEach(JourneyLength.allCases, id: \.self) { length in
                    LengthRow(length: length, isSelected: length == selection) { onSelect(length) }
                    if length != JourneyLength.allCases.last {
                        Divider()
                            .padding(.leading, Spacing.m)
                    }
                }
            }
            .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12))
        }
    }
}

private struct LengthRow: View {
    let length: JourneyLength
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: Spacing.m) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(length.title)
                        .fontWeight(isSelected ? .semibold : .regular)
                        .foregroundStyle(.primary)
                    Text(L10n.Pilgrim.Length.detail(length.totalSteps, length.estimatedWeeks))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(.tint)
                }
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s)
            .frame(minHeight: 52)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}

#Preview {
    JourneyLengthPicker(selection: .standard) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
}

#Preview("Dark, AX5") {
    JourneyLengthPicker(selection: .long) { _ in }
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}
