//
//  SplashView.swift
//  ancientPlaces
//

import SwiftUI

/// Launch overlay. Starts on the same colour as the system launch screen, draws the genie
/// from the app icon line by line, fills it, shows the title, then fades into the app.
struct SplashView: View {
    @State private var viewModel: SplashViewModel
    private let outline: Outline?
    private let onFinish: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var drawProgress: CGFloat = 0
    @State private var isRevealed = false
    @State private var isLeaving = false

    init(viewModel: SplashViewModel, outline: Outline? = .genie, onFinish: @escaping () -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.outline = outline
        self.onFinish = onFinish
    }

    var body: some View {
        ZStack {
            Color.launchBackground
                .ignoresSafeArea()

            VStack(spacing: Spacing.l) {
                if let outline {
                    figure(outline)
                }
                title
            }
            .padding(Spacing.l)
            .scaleEffect(isLeaving ? 1.06 : 1)
        }
        .opacity(isLeaving ? 0 : 1)
        .contentShape(.rect)
        .onTapGesture { viewModel.skip() }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(L10n.Splash.title))
        .accessibilityHint(Text(L10n.Splash.skipHint))
        .accessibilityAddTraits(.isButton)
        .accessibilityAction { viewModel.skip() }
        .sensoryFeedback(.impact(weight: .light), trigger: isRevealed) { _, revealed in revealed && !reduceMotion }
        .task { await viewModel.run(reduceMotion: reduceMotion) }
        .onChange(of: viewModel.phase) { _, phase in
            apply(phase)
        }
    }

    private func figure(_ outline: Outline) -> some View {
        let ink = Color.splashInk
        return ZStack {
            OutlineShape(outline: outline)
                .fill(ink)
                .opacity(isRevealed ? 1 : 0)
            OutlineShape(outline: outline)
                .trim(from: 0, to: drawProgress)
                .stroke(ink, style: StrokeStyle(lineWidth: 1.2, lineCap: .round, lineJoin: .round))
                .opacity(isRevealed ? 0 : 1)
        }
        .drawingGroup()
        .aspectRatio(outline.aspectRatio, contentMode: .fit)
        .frame(maxWidth: 260, maxHeight: 340)
    }

    private var title: some View {
        Text(L10n.Splash.title)
            .font(.largeTitle.weight(.semibold))
            .fontDesign(.rounded)
            .foregroundStyle(Color.splashInk)
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.7)
            .opacity(isRevealed ? 1 : 0)
            .offset(y: isRevealed || reduceMotion ? 0 : 8)
    }

    private func apply(_ phase: SplashViewModel.Phase) {
        let timing = viewModel.timing
        switch phase {
        case .blank:
            break
        case .drawing:
            withAnimation(.easeInOut(duration: timing.draw.seconds)) { drawProgress = 1 }
        case .revealed:
            withAnimation(reduceMotion ? nil : .easeOut(duration: 0.45)) {
                drawProgress = 1
                isRevealed = true
            }
        case .leaving:
            withAnimation(.easeIn(duration: timing.leave.seconds)) {
                isLeaving = true
            } completion: {
                viewModel.leaveCompleted()
            }
        case .finished:
            onFinish()
        }
    }
}

private extension Duration {
    var seconds: Double {
        let parts = components
        return Double(parts.seconds) + Double(parts.attoseconds) / 1e18
    }
}

#Preview {
    SplashView(viewModel: SplashViewModel()) {}
}

#Preview("Dark") {
    SplashView(viewModel: SplashViewModel()) {}
        .preferredColorScheme(.dark)
}

#Preview("Long text") {
    SplashView(viewModel: SplashViewModel()) {}
        .environment(\.dynamicTypeSize, .accessibility5)
        .environment(\.locale, Locale(identifier: "de"))
}

#Preview("No outline") {
    SplashView(viewModel: SplashViewModel(), outline: nil) {}
}
