//
//  PlaceImage.swift
//  ancientPlaces
//

import Foundation

enum PlaceImage: Hashable, Sendable {
    case asset(name: String)
    case remote(url: URL)
}
