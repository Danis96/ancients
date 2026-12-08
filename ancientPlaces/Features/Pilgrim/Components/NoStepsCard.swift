//
//  NoStepsCard.swift
//  ancientPlaces
//

import SwiftUI

/// Shown while no step has counted: "Start walking" right after Begin, the Health access path later.
struct NoStepsCard: View {
    let hint: PilgrimStepsHint

    var body: some View {
        GroupedCard {
            Label {
                Text(message)
                    .fixedSize(horizontal: false, vertical: true)
            } icon: {
                Image(systemName: systemImage)
                    .foregroundStyle(.tint)
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var message: LocalizedStringResource {
        switch hint {
        case .startWalking: L10n.Pilgrim.hintStartWalking
        case .checkHealthAccess: L10n.Pilgrim.hintCheckHealth
        }
    }

    private var systemImage: String {
        switch hint {
        case .startWalking: "figure.walk"
        case .checkHealthAccess: "heart.text.square"
        }
    }
}

#Preview {
    VStack(spacing: Spacing.m) {
        NoStepsCard(hint: .startWalking)
        NoStepsCard(hint: .checkHealthAccess)
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, AX5") {
    NoStepsCard(hint: .checkHealthAccess)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}
