//
//  TimelinePlayButton.swift
//  ancientPlaces
//

import SwiftUI

/// Round play/pause button that sweeps the timeline towards today.
struct TimelinePlayButton: View {
    let isPlaying: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                .font(.body.weight(.semibold))
                .contentTransition(.symbolEffect(.replace))
                .frame(width: 44, height: 44)
                .background(Color(.tertiarySystemFill), in: .circle.inset(by: 6))
                .contentShape(.circle)
        }
        .buttonStyle(.plain)
        .foregroundStyle(.tint)
        .accessibilityLabel(Text(isPlaying ? L10n.Timeline.pause : L10n.Timeline.play))
    }
}

#Preview {
    HStack {
        TimelinePlayButton(isPlaying: false) {}
        TimelinePlayButton(isPlaying: true) {}
    }
    .padding(Spacing.l)
}

#Preview("Dark, large text") {
    TimelinePlayButton(isPlaying: false) {}
        .padding(Spacing.l)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
