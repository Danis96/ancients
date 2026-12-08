//
//  PilgrimRoute+Display.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

extension PilgrimRoute {
    /// "Trade Route · c. 130 BCE – 1450 CE"
    var overline: LocalizedStringResource {
        let kindTitle = switch kind {
        case .trade: L10n.Pilgrim.Picker.tradeRoute
        case .migration: L10n.Pilgrim.Picker.migrationRoute
        }
        return L10n.Pilgrim.Picker.overline(String(localized: kindTitle), String(localized: L10n.Life.yearRange(years)))
    }

    /// The route as drawable lines, split at the antimeridian.
    var mapLines: [[MapPoint]] {
        MapPoint.segments(splittingAtAntimeridian: waypoints.map(\.point))
    }

    /// `.automatic` frames the annotations, except across the antimeridian, where it would
    /// zoom out to the whole world; there the route's own bounds are used.
    var initialMapPosition: MapCameraPosition {
        let points = waypoints.map(\.point)
        guard RouteBounds.crossesAntimeridian(points), let bounds = RouteBounds(points: points) else {
            return .automatic
        }
        return .region(MKCoordinateRegion(
            center: bounds.center.coordinate,
            span: MKCoordinateSpan(latitudeDelta: bounds.latitudeDelta, longitudeDelta: bounds.longitudeDelta)
        ))
    }
}
