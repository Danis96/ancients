//
//  MapLayerContent.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// A route as geodesic lines with its name. Trade routes are solid, migrations dashed.
struct HistoricRouteContent: MapContent {
    let route: HistoricRoute
    let lines: [[MapPoint]]

    var body: some MapContent {
        ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
            MapPolyline(coordinates: line.map(\.coordinate), contourStyle: .geodesic)
                .stroke(route.kind.color, style: route.kind.strokeStyle)
        }
        Annotation(route.name, coordinate: route.labelPoint.coordinate, anchor: .center) {
            MapLayerLabel(
                title: route.name,
                accessibilityLabel: L10n.MapLayers.routeLabel(name: String(localized: route.name), kind: route.kind)
            )
        }
        .annotationTitles(.hidden)
    }
}

/// An ancient landscape as a soft filled outline with its name.
struct PaleoOverlayContent: MapContent {
    let overlay: PaleoOverlay

    var body: some MapContent {
        MapPolygon(coordinates: overlay.outline.map(\.coordinate))
            .foregroundStyle(overlay.kind.color.opacity(0.3))
            .stroke(overlay.kind.color.opacity(0.7), lineWidth: 1)
        Annotation(overlay.name, coordinate: overlay.labelPoint.coordinate, anchor: .center) {
            MapLayerLabel(
                title: overlay.name,
                accessibilityLabel: L10n.MapLayers.overlayLabel(String(localized: overlay.name))
            )
        }
        .annotationTitles(.hidden)
    }
}

/// Small italic caption, like Apple Maps' labels for seas and regions.
struct MapLayerLabel: View {
    let title: LocalizedStringResource
    let accessibilityLabel: LocalizedStringResource

    var body: some View {
        Text(title)
            .font(.caption2.weight(.semibold).italic())
            .foregroundStyle(.secondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(.thinMaterial, in: .capsule)
            .fixedSize()
            .accessibilityLabel(Text(accessibilityLabel))
    }
}

extension HistoricRoute.Kind {
    var color: Color {
        switch self {
        case .trade: Color(.systemOrange)
        case .migration: Color(.systemTeal)
        }
    }

    var strokeStyle: StrokeStyle {
        switch self {
        case .trade: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round)
        case .migration: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round, dash: [6, 6])
        }
    }
}

extension PaleoOverlay.Kind {
    var color: Color {
        switch self {
        case .exposedLand: Color(.systemBrown)
        case .greenLand: Color(.systemGreen)
        }
    }
}

@MainActor
private func previewLayers(year: Int, region: MapRegion) -> some View {
    Map(initialPosition: region.camera) {
        ForEach(HardcodedMapLayerService.overlays.filter { $0.isVisible(at: year) }) { overlay in
            PaleoOverlayContent(overlay: overlay)
        }
        ForEach(HardcodedMapLayerService.routes.filter { $0.isVisible(at: year) }) { route in
            HistoricRouteContent(route: route, lines: route.lines(at: year))
        }
    }
}

#Preview("Doggerland, 8000 BCE") {
    previewLayers(year: -8_000, region: .europeMiddleEast)
}

#Preview("Tin route, 1500 BCE, dark") {
    previewLayers(year: -1_500, region: .europeMiddleEast)
        .preferredColorScheme(.dark)
}

#Preview("Pacific, 1000 CE, large text") {
    previewLayers(year: 1_000, region: .asia)
        .dynamicTypeSize(.accessibility3)
}
