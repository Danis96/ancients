//
//  L10n+MapLayers.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    enum MapLayers {
        static let layersHeader = LocalizedStringResource("mapLayers.header", defaultValue: "Layers (approximate)", comment: "Header of the map menu section with layer switches. Approximate: the drawn routes and coastlines are simplified")
        static let routesToggle = LocalizedStringResource("mapLayers.routes.toggle", defaultValue: "Routes", comment: "Map menu switch that shows ancient trade and migration routes")
        static let coastlinesToggle = LocalizedStringResource("mapLayers.coastlines.toggle", defaultValue: "Ancient Coastlines", comment: "Map menu switch that shows lost lands and the Green Sahara")

        static let silkRoad = LocalizedStringResource("mapLayers.route.silkRoad", defaultValue: "Silk Road", comment: "Name of the trade route from China to the Mediterranean, drawn on the map")
        static let tinRoute = LocalizedStringResource("mapLayers.route.tinRoute", defaultValue: "Tin Route", comment: "Name of the Bronze Age sea route carrying tin from Cornwall to the Mediterranean, drawn on the map")
        static let austronesian = LocalizedStringResource("mapLayers.route.austronesian", defaultValue: "Austronesian Voyages", comment: "Name of the seafaring migration from Taiwan across the Pacific and to Madagascar, drawn on the map")

        static let doggerland = LocalizedStringResource("mapLayers.overlay.doggerland", defaultValue: "Doggerland", comment: "Name of the lost land between Britain and mainland Europe, drawn on the map")
        static let persianGulf = LocalizedStringResource("mapLayers.overlay.persianGulf", defaultValue: "Dry Persian Gulf", comment: "Name of the Persian Gulf basin when it was dry land, drawn on the map")
        static let greenSahara = LocalizedStringResource("mapLayers.overlay.greenSahara", defaultValue: "Green Sahara", comment: "Name of the Sahara when it was savanna and lakes, drawn on the map")

        static let clusterHint = LocalizedStringResource("mapLayers.cluster.hint", defaultValue: "Zooms in to show each place.", comment: "VoiceOver hint of a map marker that groups several nearby places")

        /// VoiceOver label of a route name, e.g. "Silk Road, trade route".
        static func routeLabel(name: String, kind: HistoricRoute.Kind) -> LocalizedStringResource {
            switch kind {
            case .trade:
                LocalizedStringResource("mapLayers.route.trade.accessibilityLabel", defaultValue: "\(name), trade route", comment: "VoiceOver label of a trade route on the map, e.g. 'Silk Road, trade route'")
            case .migration:
                LocalizedStringResource("mapLayers.route.migration.accessibilityLabel", defaultValue: "\(name), migration route", comment: "VoiceOver label of a migration route on the map, e.g. 'Austronesian Voyages, migration route'")
            }
        }

        /// VoiceOver label of an ancient landscape, e.g. "Doggerland, approximate extent".
        static func overlayLabel(_ name: String) -> LocalizedStringResource {
            LocalizedStringResource("mapLayers.overlay.accessibilityLabel", defaultValue: "\(name), approximate extent", comment: "VoiceOver label of an ancient landscape outline on the map, e.g. 'Doggerland, approximate extent'")
        }

        /// Title of a grouped marker, e.g. "3 places".
        static func clusterTitle(_ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("mapLayers.cluster.title", defaultValue: "\(count) places", comment: "Title of a map marker that groups nearby places, e.g. '3 places'")
        }

        /// VoiceOver label of a grouped marker, e.g. "2 places: Giza and Djoser".
        static func clusterLabel(count: Int, names: String) -> LocalizedStringResource {
            LocalizedStringResource("mapLayers.cluster.accessibilityLabel", defaultValue: "\(count) places: \(names)", comment: "VoiceOver label of a map marker that groups nearby places: count, then their names, e.g. '2 places: Giza and Djoser'")
        }
    }
}
