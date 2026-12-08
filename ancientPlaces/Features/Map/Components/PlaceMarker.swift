//
//  PlaceMarker.swift
//  ancientPlaces
//

import SwiftUI

/// Circular photo thumbnail with a white border, shadow and name label, like Photos "Places".
/// Sites not built yet at the selected year are solid gray pins; crossing the build year fades and scales the color photo in.
/// Abandoned sites keep a faded photo with a small ruins badge.
struct PlaceMarker: View {
    let place: Place
    let phase: PinPhase
    let isSelected: Bool
    /// Age caption under the name, shown while the timeline is scrubbed.
    var showsCaption = false

    @ScaledMetric(relativeTo: .body) private var size: CGFloat = 44
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let labelOffset = size * (isSelected ? 1.15 : 1) + 4
        return ZStack {
            switch style {
            case .built:
                photo.transition(reduceMotion ? .opacity : .scale(scale: 0.5).combined(with: .opacity))
            case .abandoned:
                abandoned.transition(.opacity)
            case .future:
                future.transition(.opacity)
            }
        }
        .frame(width: size, height: size)
        .background {
            if isSelected {
                Circle().fill(Color.accentColor).padding(-3)
            }
        }
        .scaleEffect(isSelected ? 1.25 : 1)
        .overlay(alignment: .top) {
            label
                .fixedSize()
                .alignmentGuide(.top) { _ in -labelOffset }
        }
        .animation(reduceMotion ? nil : .snappy, value: isSelected)
        .animation(reduceMotion ? .easeInOut(duration: 0.2) : .snappy, value: style)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(accessibilityLabel))
        .accessibilityValue(showsCaption ? Text(caption) : Text(verbatim: ""))
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }

    private var photo: some View {
        PlaceImageView(image: place.image, aspectRatio: 1)
            .clipShape(.circle)
            .overlay { Circle().strokeBorder(.white, lineWidth: 3) }
            .shadow(color: .black.opacity(0.3), radius: 3, y: 1)
    }

    private enum Style { case built, abandoned, future }

    private var style: Style {
        switch phase {
        case .standing, .beingBuilt, .peak: .built
        case .abandoned, .rediscovered: .abandoned
        case .future: .future
        }
    }

    /// Fallen out of use: faded photo, ruins badge.
    private var abandoned: some View {
        PlaceImageView(image: place.image, aspectRatio: 1)
            .saturation(0.4)
            .opacity(0.8)
            .clipShape(.circle)
            .background(Color(.systemGray5), in: .circle)
            .overlay { Circle().strokeBorder(.white.opacity(0.8), lineWidth: 2) }
            .overlay(alignment: .bottomTrailing) {
                Image(systemName: "building.columns.fill")
                    .font(.system(size: size * 0.24, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .padding(3)
                    .background(.regularMaterial, in: .circle)
                    .offset(x: 3, y: 3)
            }
            .shadow(color: .black.opacity(0.2), radius: 2, y: 1)
    }

    /// Not built yet: the same pin in gray.
    private var future: some View {
        PlaceImageView(image: place.image, aspectRatio: 1)
            .saturation(0)
            .opacity(0.7)
            .clipShape(.circle)
            .background(Color(.systemGray4), in: .circle)
            .overlay { Circle().strokeBorder(Color(.systemGray2), lineWidth: 3) }
            .shadow(color: .black.opacity(0.2), radius: 2, y: 1)
    }

    private var label: some View {
        VStack(spacing: 0) {
            Text(place.name)
                .font(.caption.weight(.semibold))
                .foregroundStyle(phase.isStanding ? .primary : .secondary)
            if showsCaption {
                Text(caption)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
            }
        }
        .fontDesign(.rounded)
        .multilineTextAlignment(.center)
        .padding(.horizontal, 6)
        .padding(.vertical, 2)
        .background(.regularMaterial, in: .rect(cornerRadius: 6))
    }

    private var caption: LocalizedStringResource {
        switch phase {
        case .standing(let age): L10n.Timeline.yearsOld(age)
        case .beingBuilt: L10n.Timeline.beingBuilt
        case .future(let years): L10n.Timeline.inYears(years)
        case .abandoned(let years): L10n.Timeline.abandoned(years)
        case .peak: L10n.PinLife.peak
        case .rediscovered(let year): L10n.PinLife.rediscovered(year)
        }
    }

    private var accessibilityLabel: LocalizedStringResource {
        L10n.Map.markerLabel(
            name: String(localized: place.name),
            era: String(localized: place.era.title),
            country: String(localized: place.country)
        )
    }
}

#Preview("Today and selected") {
    HStack(spacing: Spacing.l * 2) {
        PlaceMarker(place: HardcodedPlaceService.stonehenge, phase: .standing(age: 5_000), isSelected: false)
        PlaceMarker(place: HardcodedPlaceService.giza, phase: .standing(age: 4_600), isSelected: true)
    }
    .padding(Spacing.l)
    .frame(height: 160)
}

#Preview("Scrubbed, dark, large text") {
    VStack(spacing: Spacing.l * 3) {
        PlaceMarker(place: HardcodedPlaceService.goboklitepe, phase: .standing(age: 6_500), isSelected: false, showsCaption: true)
        PlaceMarker(place: HardcodedPlaceService.stonehenge, phase: .beingBuilt, isSelected: false, showsCaption: true)
        PlaceMarker(place: HardcodedPlaceService.giza, phase: .future(yearsUntil: 440), isSelected: false, showsCaption: true)
        PlaceMarker(place: HardcodedPlaceService.ur, phase: .abandoned(yearsAgo: 1_500), isSelected: false, showsCaption: true)
        PlaceMarker(place: HardcodedPlaceService.knossos, phase: .peak(age: 300), isSelected: false, showsCaption: true)
        PlaceMarker(place: HardcodedPlaceService.machupicchu, phase: .rediscovered(year: 1_911), isSelected: false, showsCaption: true)
    }
    .padding(Spacing.l)
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
