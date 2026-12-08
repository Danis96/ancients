//
//  SunPathMap.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Flat satellite view of the site with the sun rays drawn on top. Pan, zoom and rotate; no pitch.
struct SunPathMap: View {
    let viewModel: SunPathViewModel
    let place: Place

    @State private var position: MapCameraPosition
    @State private var heading: Double = 0
    @State private var origin: CGPoint?

    init(viewModel: SunPathViewModel, place: Place) {
        self.viewModel = viewModel
        self.place = place
        _position = State(initialValue: .camera(MapCamera(centerCoordinate: place.coordinate, distance: 1_200, heading: 0, pitch: 0)))
    }

    var body: some View {
        MapReader { proxy in
            Map(position: $position, interactionModes: [.pan, .zoom, .rotate])
                .mapStyle(.imagery(elevation: .flat))
                .mapControls { MapCompass() }
                .onMapCameraChange(frequency: .continuous) { context in
                    heading = context.camera.heading
                    origin = proxy.convert(place.coordinate, to: .local)
                }
                .overlay {
                    SunRayOverlay(viewModel: viewModel, place: place, heading: heading, origin: origin)
                }
                .overlay(alignment: .bottomLeading) {
                    SunPathLegend(showsAxis: !place.solarAlignments.isEmpty, showsToday: viewModel.isComparing)
                        .padding(Spacing.s)
                }
        }
        .accessibilityHidden(true)
    }
}

/// Reads the time and season, so only this layer redraws while scrubbing, not the map.
private struct SunRayOverlay: View {
    let viewModel: SunPathViewModel
    let place: Place
    let heading: Double
    let origin: CGPoint?

    var body: some View {
        let alignments = viewModel.activeAlignments
        SunRayLayer(
            latitude: place.latitude,
            declination: viewModel.declination,
            solarTime: viewModel.solarTime,
            riseAltitude: alignments.first(where: \.isRising)?.sightAltitude ?? SolarCalculator.standardHorizon,
            setAltitude: alignments.first(where: { !$0.isRising })?.sightAltitude ?? SolarCalculator.standardHorizon,
            axes: place.solarAlignments.map(\.axisAzimuth),
            heading: heading,
            origin: origin,
            todayDeclination: viewModel.todayDeclination,
            todayOpacity: viewModel.isComparing ? 1 : 0
        )
    }
}

/// Key to the line styles, in a small material capsule.
private struct SunPathLegend: View {
    let showsAxis: Bool
    let showsToday: Bool

    var body: some View {
        HStack(spacing: Spacing.s) {
            LegendItem(title: L10n.SunPath.legendSunrise) { Capsule().fill(.orange).frame(width: 14, height: 3) }
            LegendItem(title: L10n.SunPath.legendSunset) { Capsule().fill(.orange.opacity(0.7)).frame(width: 14, height: 3) }
            if showsAxis {
                LegendItem(title: L10n.SunPath.legendAxis) {
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: 1.5))
                        path.addLine(to: CGPoint(x: 14, y: 1.5))
                    }
                    .stroke(.primary, style: StrokeStyle(lineWidth: 1.5, dash: [3, 3]))
                    .frame(width: 14, height: 3)
                }
            }
            if showsToday {
                LegendItem(title: L10n.SunPath.today) {
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: 1.5))
                        path.addLine(to: CGPoint(x: 14, y: 1.5))
                    }
                    .stroke(.orange, style: StrokeStyle(lineWidth: 2.5, lineCap: .round, dash: [0.5, 4]))
                    .frame(width: 14, height: 3)
                }
            }
        }
        .font(.caption2)
        .padding(.horizontal, Spacing.s)
        .padding(.vertical, 6)
        .background(.regularMaterial, in: .capsule)
    }
}

private struct LegendItem<Swatch: View>: View {
    let title: LocalizedStringResource
    @ViewBuilder let swatch: Swatch

    var body: some View {
        HStack(spacing: 4) {
            swatch
            Text(title)
        }
    }
}

#Preview {
    let viewModel = SunPathViewModel(placeID: "stonehenge", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunPathMap(viewModel: viewModel, place: HardcodedPlaceService.stonehenge)
        .frame(height: 360)
        .task { await viewModel.load() }
}

#Preview("Dark") {
    let viewModel = SunPathViewModel(placeID: "newgrange", initialYear: nil, currentYear: 2026, placeService: MockPlaceService())
    SunPathMap(viewModel: viewModel, place: HardcodedPlaceService.newgrange)
        .frame(height: 360)
        .task { await viewModel.load() }
        .preferredColorScheme(.dark)
}
