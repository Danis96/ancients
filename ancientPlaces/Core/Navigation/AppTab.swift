//
//  AppTab.swift
//  ancientPlaces
//

import SwiftUI

enum AppTab: String, CaseIterable, Identifiable, Hashable, Sendable {
    case explore
    case pilgrim

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .explore: L10n.Tab.explore
        case .pilgrim: L10n.Tab.pilgrim
        }
    }

    var icon: String {
        switch self {
        case .explore: "map"
        case .pilgrim: "figure.walk"
        }
    }
}
