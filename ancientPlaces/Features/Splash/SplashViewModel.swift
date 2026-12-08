//
//  SplashViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

/// Runs the one-shot launch animation: the genie's lines are drawn in, the figure fills,
/// the title appears, then the splash fades into the app. Tapping skips straight to the end.
@MainActor
@Observable
final class SplashViewModel {
    enum Phase: Int, Comparable, Sendable {
        /// Plain background, identical to the system launch screen.
        case blank
        /// Lines are being drawn in.
        case drawing
        /// Figure filled and title shown.
        case revealed
        /// Fading out over the app.
        case leaving
        /// Gone; the overlay can be removed.
        case finished

        static func < (lhs: Phase, rhs: Phase) -> Bool { lhs.rawValue < rhs.rawValue }
    }

    /// How long each phase lasts. The view uses the same numbers for its animations.
    struct Timing: Equatable, Sendable {
        var settle: Duration
        var draw: Duration
        var hold: Duration
        var leave: Duration

        static let standard = Timing(settle: .milliseconds(150), draw: .milliseconds(1400), hold: .milliseconds(700), leave: .milliseconds(450))
        /// Reduce Motion: no drawing, a short look at the finished figure, then a crossfade.
        static let reduced = Timing(settle: .zero, draw: .zero, hold: .milliseconds(600), leave: .milliseconds(300))
    }

    typealias Sleep = @Sendable (Duration) async throws -> Void

    private(set) var phase: Phase = .blank
    private(set) var timing: Timing = .standard

    private let sleep: Sleep

    init(sleep: @escaping Sleep = { try await Task.sleep(for: $0) }) {
        self.sleep = sleep
    }

    /// Plays the whole sequence once. Call from `.task`; cancelling it ends the splash.
    func run(reduceMotion: Bool) async {
        guard phase == .blank else { return }
        timing = reduceMotion ? .reduced : .standard

        if reduceMotion {
            phase = .revealed
        } else {
            guard await wait(timing.settle) else { return finishNow() }
            phase = .drawing
            guard await wait(timing.draw) else { return finishNow() }
            advance(to: .revealed)
        }
        guard await wait(timing.hold) else { return finishNow() }
        advance(to: .leaving)
        guard await wait(timing.leave) else { return finishNow() }
        advance(to: .finished)
    }

    /// User tapped: jump to the fade-out.
    func skip() {
        advance(to: .leaving)
    }

    /// Animation of the fade-out finished (or was skipped); remove the overlay.
    func leaveCompleted() {
        advance(to: .finished)
    }

    /// Phases only move forward, so a skip during the drawing is never undone by `run`.
    private func advance(to next: Phase) {
        if next > phase { phase = next }
    }

    private func finishNow() {
        advance(to: .finished)
    }

    /// Sleeps; `false` once the task is cancelled.
    private func wait(_ duration: Duration) async -> Bool {
        guard duration > .zero else { return !Task.isCancelled }
        do {
            try await sleep(duration)
            return true
        } catch {
            return false
        }
    }
}
