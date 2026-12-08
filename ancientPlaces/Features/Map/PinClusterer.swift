//
//  PinClusterer.swift
//  ancientPlaces
//

import Foundation
import MapKit

/// Places close enough together at the current zoom to share one marker.
struct PinCluster: Identifiable, Equatable, Sendable {
    /// At least two, in input order.
    let places: [Place]

    var id: String { places.map(\.id).joined(separator: "+") }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: places.map(\.latitude).reduce(0, +) / Double(places.count),
            longitude: places.map(\.longitude).reduce(0, +) / Double(places.count)
        )
    }
}

/// One marker on the map: a single place or a cluster.
enum MapPin: Identifiable, Equatable, Sendable {
    case place(Place)
    case cluster(PinCluster)

    var id: String {
        switch self {
        case .place(let place): place.id
        case .cluster(let cluster): "cluster:" + cluster.id
        }
    }
}

/// Grid clustering: the visible width is cut into `columns` square cells and places sharing a cell merge.
/// Cheap and predictable for a few hundred pins; pins near a cell edge may stay apart.
enum PinClusterer {
    /// About one 44 pt marker per cell on a phone in portrait.
    static let columns = 8.0

    /// - Parameters:
    ///   - longitudeSpan: Width of the visible map in degrees.
    ///   - keepingApart: Never clustered, e.g. the selected place.
    static func pins(
        for places: [Place],
        longitudeSpan: Double,
        keepingApart excluded: Place.ID? = nil
    ) -> [MapPin] {
        let cell = max(longitudeSpan, 0.000_1) / columns
        var order: [Cell] = []
        var groups: [Cell: [Place]] = [:]
        var pins: [MapPin] = []

        for place in places {
            if place.id == excluded {
                pins.append(.place(place))
                continue
            }
            let key = Cell(x: Int((place.longitude / cell).rounded(.down)), y: Int((place.latitude / cell).rounded(.down)))
            if groups[key] == nil { order.append(key) }
            groups[key, default: []].append(place)
        }

        for key in order {
            guard let members = groups[key] else { continue }
            if members.count == 1, let place = members.first {
                pins.append(.place(place))
            } else {
                pins.append(.cluster(PinCluster(places: members)))
            }
        }
        return pins
    }

    private struct Cell: Hashable {
        let x: Int
        let y: Int
    }
}
