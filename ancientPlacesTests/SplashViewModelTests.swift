//
//  SplashViewModelTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

@MainActor
struct SplashViewModelTests {
    /// Records each sleep and the phase at that moment, without waiting.
    @MainActor
    final class Recorder {
        var sleeps: [Duration] = []
        var phases: [SplashViewModel.Phase] = []
        weak var viewModel: SplashViewModel?
        var onSleep: ((Int) -> Void)?
    }

    private func makeViewModel(_ recorder: Recorder, failAt failingSleep: Int? = nil) -> SplashViewModel {
        let viewModel = SplashViewModel { duration in
            try await MainActor.run {
                recorder.sleeps.append(duration)
                recorder.phases.append(recorder.viewModel?.phase ?? .blank)
                recorder.onSleep?(recorder.sleeps.count)
                if recorder.sleeps.count == failingSleep { throw CancellationError() }
            }
        }
        recorder.viewModel = viewModel
        return viewModel
    }

    @Test func startsBlank() {
        let viewModel = SplashViewModel { _ in }
        #expect(viewModel.phase == .blank)
        #expect(viewModel.timing == .standard)
    }

    @Test func fullSequenceRunsPhasesInOrder() async {
        let recorder = Recorder()
        let viewModel = makeViewModel(recorder)

        await viewModel.run(reduceMotion: false)

        let timing = SplashViewModel.Timing.standard
        #expect(recorder.sleeps == [timing.settle, timing.draw, timing.hold, timing.leave])
        #expect(recorder.phases == [.blank, .drawing, .revealed, .leaving])
        #expect(viewModel.phase == .finished)
    }

    @Test func reduceMotionSkipsDrawing() async {
        let recorder = Recorder()
        let viewModel = makeViewModel(recorder)

        await viewModel.run(reduceMotion: true)

        let timing = SplashViewModel.Timing.reduced
        #expect(viewModel.timing == timing)
        #expect(recorder.sleeps == [timing.hold, timing.leave])
        #expect(recorder.phases == [.revealed, .leaving])
        #expect(viewModel.phase == .finished)
    }

    @Test func skipDuringDrawingIsNotUndone() async {
        let recorder = Recorder()
        let viewModel = makeViewModel(recorder)
        recorder.onSleep = { count in
            if count == 2 { recorder.viewModel?.skip() }
        }

        await viewModel.run(reduceMotion: false)

        // After the skip, `run` never steps back to `.revealed`.
        #expect(recorder.phases == [.blank, .drawing, .leaving, .leaving])
        #expect(viewModel.phase == .finished)
    }

    @Test func cancellationFinishesSplash() async {
        let recorder = Recorder()
        let viewModel = makeViewModel(recorder, failAt: 2)

        await viewModel.run(reduceMotion: false)

        #expect(recorder.sleeps.count == 2)
        #expect(viewModel.phase == .finished)
    }

    @Test func runOnlyPlaysOnce() async {
        let recorder = Recorder()
        let viewModel = makeViewModel(recorder)

        await viewModel.run(reduceMotion: false)
        await viewModel.run(reduceMotion: false)

        #expect(recorder.sleeps.count == 4)
    }

    @Test func skipThenLeaveCompletedFinishes() {
        let viewModel = SplashViewModel { _ in }
        viewModel.skip()
        #expect(viewModel.phase == .leaving)
        viewModel.leaveCompleted()
        #expect(viewModel.phase == .finished)
        viewModel.skip()
        #expect(viewModel.phase == .finished)
    }
}
