//
//  MapStyleMenu.swift
//  ancientPlaces
//

import SwiftUI

/// Round material button that switches the map style (standard, muted, satellite, hybrid)
/// and the drawn layers (routes, ancient coastlines).
struct MapStyleMenu: View {
    @Binding var style: MapStyleOption
    @Binding var showsRoutes: Bool
    @Binding var showsCoastlines: Bool
    var onCompareYears: () -> Void = {}

    var body: some View {
        Menu {
            Picker(selection: $style) {
                ForEach(MapStyleOption.allCases) { option in
                    Text(option.title).tag(option)
                }
            } label: {
                Text(L10n.Map.styleLabel)
            }
            Section {
                Toggle(isOn: $showsRoutes) {
                    Label { Text(L10n.MapLayers.routesToggle) } icon: { Image(systemName: "point.topleft.down.to.point.bottomright.curvepath") }
                }
                Toggle(isOn: $showsCoastlines) {
                    Label { Text(L10n.MapLayers.coastlinesToggle) } icon: { Image(systemName: "water.waves") }
                }
            } header: {
                Text(L10n.MapLayers.layersHeader)
            }
            Section {
                Button(action: onCompareYears) {
                    Label { Text(L10n.YearCompare.title) } icon: { Image(systemName: "rectangle.split.2x1") }
                }
            }
        } label: {
            Image(systemName: "map")
                .font(.title3)
                .foregroundStyle(.primary)
                .frame(width: 44, height: 44)
                .background(.regularMaterial, in: .circle)
                .shadow(color: .black.opacity(0.12), radius: 4, y: 1)
        }
        .accessibilityLabel(Text(L10n.Map.styleLabel))
    }
}

#Preview {
    MapStyleMenu(style: .constant(.standard), showsRoutes: .constant(true), showsCoastlines: .constant(true))
        .padding(Spacing.l)
}

#Preview("Dark, large text") {
    MapStyleMenu(style: .constant(.hybrid), showsRoutes: .constant(false), showsCoastlines: .constant(true))
        .padding(Spacing.l)
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
