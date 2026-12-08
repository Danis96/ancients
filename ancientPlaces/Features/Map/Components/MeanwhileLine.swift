//
//  MeanwhileLine.swift
//  ancientPlaces
//

import SwiftUI

/// "Meanwhile · 3100 BCE" header and a one-sentence world-history moment near the selected year.
/// The slot always keeps the height of a header and three lines, so the panel never grows or
/// shrinks as events come and go; events cross-fade in place and an empty slot stays blank.
struct MeanwhileLine: View {
    let event: HistoryEvent?

    var body: some View {
        ZStack(alignment: .topLeading) {
            MeanwhileContent(event: event)
                .id(event?.id)
                .transition(.opacity)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct MeanwhileContent: View {
    let event: HistoryEvent?

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(L10n.Timeline.meanwhile(event.map { String(localized: L10n.Timeline.year($0.year)) } ?? ""))
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .lineLimit(1)
            Text(event?.text ?? "")
                .font(.footnote)
                .lineLimit(3, reservesSpace: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .opacity(event == nil ? 0 : 1)
        .accessibilityElement(children: .combine)
        .accessibilityHidden(event == nil)
    }
}

#Preview {
    VStack(spacing: Spacing.l) {
        MeanwhileLine(event: HardcodedHistoryEventService.events[10])
        MeanwhileLine(event: nil)
            .border(.quaternary)
    }
    .padding(Spacing.l)
}

#Preview("Long text, dark") {
    MeanwhileLine(event: HardcodedHistoryEventService.events[15])
        .padding(Spacing.l)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
