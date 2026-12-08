//
//  ReligionEvidenceCard.swift
//  ancientPlaces
//

import SwiftUI

/// The three kinds of evidence side by side, with this religion's kind highlighted, then a note.
struct ReligionEvidenceCard: View {
    let evidence: Religion.EvidenceKind
    let note: LocalizedStringResource

    var body: some View {
        GroupedCard {
            VStack(alignment: .leading, spacing: Spacing.m) {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: Spacing.s) { segments }
                    VStack(alignment: .leading, spacing: Spacing.s) { segments }
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(Text(evidence.title))

                Text(note)
                    .font(.body)
            }
        }
    }

    private var segments: some View {
        ForEach(Religion.EvidenceKind.allCases, id: \.self) { kind in
            EvidenceSegment(kind: kind, isSelected: kind == evidence)
        }
    }
}

/// One kind of evidence: filled with the tint when it applies, plain gray otherwise.
private struct EvidenceSegment: View {
    let kind: Religion.EvidenceKind
    let isSelected: Bool

    var body: some View {
        Label {
            Text(kind.title)
        } icon: {
            Image(systemName: kind.symbol)
        }
        .font(.footnote.weight(isSelected ? .semibold : .regular))
        .foregroundStyle(isSelected ? AnyShapeStyle(.white) : AnyShapeStyle(.secondary))
        .padding(.horizontal, Spacing.s + 2)
        .padding(.vertical, Spacing.s - 2)
        .background(
            isSelected ? AnyShapeStyle(.tint) : AnyShapeStyle(Color(.tertiarySystemFill)),
            in: .capsule
        )
    }
}

extension Religion.EvidenceKind {
    var title: LocalizedStringResource {
        switch self {
        case .texts: L10n.Religion.evidenceTexts
        case .undecipheredScript: L10n.Religion.evidenceUndeciphered
        case .archaeology: L10n.Religion.evidenceArchaeology
        }
    }

    var symbol: String {
        switch self {
        case .texts: "text.book.closed"
        case .undecipheredScript: "questionmark.square.dashed"
        case .archaeology: "building.columns"
        }
    }
}

#Preview {
    VStack(spacing: Spacing.m) {
        ReligionEvidenceCard(evidence: .texts, note: HardcodedPlaceService.egyptianReligion.evidenceNote)
        ReligionEvidenceCard(evidence: .undecipheredScript, note: HardcodedPlaceService.indusReligion.evidenceNote)
    }
    .padding(Spacing.m)
    .background(Color(.systemGroupedBackground))
}

#Preview("Dark, long text") {
    ReligionEvidenceCard(evidence: .archaeology, note: HardcodedPlaceService.boyneReligion.evidenceNote)
        .padding(Spacing.m)
        .background(Color(.systemGroupedBackground))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
