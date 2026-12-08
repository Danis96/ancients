//
//  YearSideControl.swift
//  ancientPlaces
//

import SwiftUI

/// "‹ 3000 BCE ›" with the number of sites standing, for one half of the split map.
/// The year opens a menu with Today and the famous moments.
struct YearSideControl: View {
    let label: LocalizedStringResource
    let year: Int?
    let standing: Int
    let total: Int
    let moments: [TimelineMoment]
    let canStepBack: Bool
    let canStepForward: Bool
    let onStep: (Int) -> Void
    let onPick: (Int?) -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 0) {
                stepButton(icon: "chevron.left", label: L10n.YearCompare.earlier, ticks: -1, enabled: canStepBack)
                yearMenu
                stepButton(icon: "chevron.right", label: L10n.YearCompare.later, ticks: 1, enabled: canStepForward)
            }
            Text(L10n.Timeline.standing(standing, of: total))
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.bottom, 6)
                .padding(.horizontal, Spacing.s)
        }
        .background(.regularMaterial, in: .rect(cornerRadius: 14))
        .shadow(color: .black.opacity(0.12), radius: 4, y: 1)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(Text(label))
    }

    private var yearMenu: some View {
        Menu {
            Button { onPick(nil) } label: { Text(L10n.Timeline.today) }
            Section {
                ForEach(moments) { moment in
                    Button { onPick(moment.year) } label: {
                        Text(L10n.Common.separated(String(localized: moment.title), String(localized: L10n.Timeline.year(moment.year))))
                    }
                }
            } header: {
                Text(L10n.Moments.header)
            }
        } label: {
            Text(L10n.Timeline.year(year))
                .font(.system(.title3, design: .rounded, weight: .bold))
                .monospacedDigit()
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .contentTransition(.numericText(value: Double(year ?? 3_000)))
                .frame(minHeight: 44)
        }
        .accessibilityHint(Text(L10n.Moments.hint))
    }

    private func stepButton(icon: String, label: LocalizedStringResource, ticks: Int, enabled: Bool) -> some View {
        Button { onStep(ticks) } label: {
            Image(systemName: icon)
                .font(.body.weight(.semibold))
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(.rect)
        }
        .disabled(!enabled)
        .accessibilityLabel(Text(label))
    }
}

#Preview {
    HStack {
        YearSideControl(label: L10n.YearCompare.leftSide, year: -3_000, standing: 4, total: 20, moments: HardcodedHistoryEventService.moments, canStepBack: true, canStepForward: true, onStep: { _ in }, onPick: { _ in })
        YearSideControl(label: L10n.YearCompare.rightSide, year: nil, standing: 20, total: 20, moments: [], canStepBack: true, canStepForward: false, onStep: { _ in }, onPick: { _ in })
    }
    .padding(Spacing.m)
    .background(Color(.systemTeal).opacity(0.3))
}

#Preview("Dark, large text") {
    VStack {
        YearSideControl(label: L10n.YearCompare.leftSide, year: -10_000, standing: 0, total: 20, moments: [], canStepBack: false, canStepForward: true, onStep: { _ in }, onPick: { _ in })
    }
    .padding(Spacing.m)
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
