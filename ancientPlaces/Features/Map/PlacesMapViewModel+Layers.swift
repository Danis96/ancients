//
//  PlacesMapViewModel+Layers.swift
//  ancientPlaces
//

import Foundation

/// Drawn layers and pin clustering for the map.
extension PlacesMapViewModel {
    /// Routes in use at the selected year, when the Routes layer is on.
    var visibleRoutes: [HistoricRoute] {
        guard showsRoutes else { return [] }
        return routes.filter { $0.isVisible(at: selectedYear) }
    }

    /// Lines to draw for `route` at the selected year: only legs already sailed or travelled.
    func lines(for route: HistoricRoute) -> [[MapPoint]] {
        route.lines(at: selectedYear)
    }

    /// Ancient landscapes at the selected year, when the Coastlines layer is on.
    var visibleOverlays: [PaleoOverlay] {
        guard showsCoastlines else { return [] }
        return overlays.filter { $0.isVisible(at: selectedYear) }
    }

    /// Markers for the current zoom. Nearby places merge; the selected place always stays on its own.
    var pins: [MapPin] {
        PinClusterer.pins(for: filteredPlaces, longitudeSpan: visibleLongitudeSpan, keepingApart: selectedPlaceID)
    }

    // MARK: Search filters

    /// Places passing the search filters. The selected place always stays, so its card never points at nothing.
    var filteredPlaces: [Place] {
        let filter = discovery.filter
        guard filter.isActive else { return places }
        return places.filter { filter.matches($0) || $0.id == selectedPlaceID }
    }

    /// Search filters are hiding some pins.
    var isFiltered: Bool { discovery.filter.isActive }

    /// Pins left by the filters, for "Showing 5 of 20".
    var filteredCount: Int {
        places.count(where: discovery.filter.matches)
    }

    func clearFilters() {
        discovery.filter = PlaceFilter()
    }

    /// Representative phase for a cluster marker: standing if any member stands at the selected year.
    func isAnyStanding(in cluster: PinCluster) -> Bool {
        cluster.places.contains { phase(for: $0).isStanding }
    }
}
