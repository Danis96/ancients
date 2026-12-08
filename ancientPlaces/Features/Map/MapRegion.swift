//
//  MapRegion.swift
//  ancientPlaces
//

import MapKit
import SwiftUI // MapCameraPosition lives in SwiftUI

/// Map areas offered as shortcuts on the timeline panel, in chip order.
enum MapRegion: String, CaseIterable, Identifiable, Sendable {
    /// Home view: Ireland to Mesopotamia, Egypt to Scandinavia.
    case europeMiddleEast
    /// Chaco Canyon and Cahokia down to Tiwanaku.
    case americas
    /// Indus Valley to China and Southeast Asia.
    case asia

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .europeMiddleEast: L10n.Map.regionEuropeMiddleEast
        case .americas: L10n.Map.regionAmericas
        case .asia: L10n.Map.regionAsia
        }
    }

    var region: MKCoordinateRegion {
        switch self {
        case .europeMiddleEast:
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 41, longitude: 20),
                span: MKCoordinateSpan(latitudeDelta: 34, longitudeDelta: 64)
            )
        case .americas:
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 12, longitude: -88),
                span: MKCoordinateSpan(latitudeDelta: 70, longitudeDelta: 60)
            )
        case .asia:
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 30, longitude: 90),
                span: MKCoordinateSpan(latitudeDelta: 50, longitudeDelta: 80)
            )
        }
    }

    var camera: MapCameraPosition { .region(region) }

    /// Region a site belongs to, by longitude: west of the Atlantic is the Americas, east of Iran is Asia.
    static func containing(longitude: Double) -> MapRegion {
        if longitude < -30 { return .americas }
        if longitude >= 60 { return .asia }
        return .europeMiddleEast
    }
}

extension Place {
    /// Region chip and search filter this site falls under.
    var region: MapRegion { MapRegion.containing(longitude: longitude) }
}
