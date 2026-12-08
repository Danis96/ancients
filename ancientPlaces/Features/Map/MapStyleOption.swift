//
//  MapStyleOption.swift
//  ancientPlaces
//

import MapKit
import SwiftUI

/// Map looks offered in the style menu, in menu order.
enum MapStyleOption: String, CaseIterable, Identifiable, Sendable {
    case standard
    case muted
    case satellite
    case hybrid

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .standard: L10n.Map.styleStandard
        case .muted: L10n.Map.styleMuted
        case .satellite: L10n.Map.styleSatellite
        case .hybrid: L10n.Map.styleHybrid
        }
    }

    var mapStyle: MapStyle {
        switch self {
        case .standard: .standard(elevation: .realistic, pointsOfInterest: .excludingAll)
        case .muted: .standard(elevation: .realistic, emphasis: .muted, pointsOfInterest: .excludingAll)
        case .satellite: .imagery(elevation: .realistic)
        case .hybrid: .hybrid(elevation: .realistic, pointsOfInterest: .excludingAll)
        }
    }
}
