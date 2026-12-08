//
//  MapLayerService.swift
//  ancientPlaces
//

import Foundation

/// Drawn layers for the map: historic routes and ancient landscapes.
protocol MapLayerService: Sendable {
    func fetchRoutes() async throws -> [HistoricRoute]
    func fetchOverlays() async throws -> [PaleoOverlay]
}

/// Built-in layers. Outlines and dates are simplified and approximate.
struct HardcodedMapLayerService: MapLayerService {
    func fetchRoutes() async throws -> [HistoricRoute] { Self.routes }

    func fetchOverlays() async throws -> [PaleoOverlay] { Self.overlays }

    // MARK: Routes

    static let routes = [silkRoad, tinRoute, austronesian]

    /// Han dynasty opening (c. 130 BCE) to the Ottoman era (c. 1450 CE). Chang'an to Antioch.
    static let silkRoad = HistoricRoute(
        id: "silkRoad",
        name: L10n.MapLayers.silkRoad,
        kind: .trade,
        labelPoint: MapPoint(41.0, 80.0),
        legs: [
            .init(startYear: -130, points: [
                MapPoint(34.26, 108.94), // Chang'an
                MapPoint(36.06, 103.83), // Lanzhou
                MapPoint(40.14, 94.66), // Dunhuang
                MapPoint(39.47, 75.99), // Kashgar
                MapPoint(39.65, 66.96), // Samarkand
                MapPoint(37.66, 62.19), // Merv
                MapPoint(35.69, 51.39), // Rhagae
                MapPoint(33.09, 44.58), // Ctesiphon
                MapPoint(34.55, 38.27), // Palmyra
                MapPoint(36.20, 36.16) // Antioch
            ])
        ],
        endYear: 1_450
    )

    /// Atlantic Bronze Age tin: Cornwall by sea along Iberia into the Mediterranean, c. 2500–800 BCE.
    static let tinRoute = HistoricRoute(
        id: "tinRoute",
        name: L10n.MapLayers.tinRoute,
        kind: .trade,
        labelPoint: MapPoint(45.0, -10.5),
        legs: [
            .init(startYear: -2_500, points: [
                MapPoint(50.15, -5.30), // Cornwall
                MapPoint(48.45, -5.20), // Ushant, Brittany
                MapPoint(42.90, -9.40), // Cape Finisterre
                MapPoint(37.00, -9.10), // Cape St. Vincent
                MapPoint(35.95, -5.60), // Strait of Gibraltar
                MapPoint(38.85, 8.80), // Sardinia
                MapPoint(36.40, 14.50), // South of Sicily
                MapPoint(34.85, 24.50), // South of Crete
                MapPoint(34.70, 32.90), // Cyprus
                MapPoint(35.60, 35.78) // Ugarit
            ])
        ],
        endYear: -800
    )

    /// Out of Taiwan across the Pacific and the Indian Ocean, c. 2500 BCE–1300 CE.
    static let austronesian = HistoricRoute(
        id: "austronesian",
        name: L10n.MapLayers.austronesian,
        kind: .migration,
        labelPoint: MapPoint(-8.0, 150.0),
        legs: [
            .init(startYear: -2_500, points: [
                MapPoint(23.50, 121.00), // Taiwan
                MapPoint(17.50, 121.00), // Luzon
                MapPoint(7.50, 125.00) // Mindanao
            ]),
            .init(startYear: -1_500, points: [
                MapPoint(7.50, 125.00), // Mindanao
                MapPoint(0.80, 127.80), // Halmahera
                MapPoint(-2.50, 140.70), // New Guinea north coast
                MapPoint(-4.00, 152.00) // Bismarck Archipelago (Lapita)
            ]),
            .init(startYear: -1_000, points: [
                MapPoint(-4.00, 152.00), // Bismarck Archipelago
                MapPoint(-9.40, 160.00), // Solomon Islands
                MapPoint(-15.40, 167.00), // Vanuatu
                MapPoint(-17.70, 178.00), // Fiji
                MapPoint(-21.20, -175.20), // Tonga
                MapPoint(-13.80, -172.00) // Samoa
            ]),
            .init(startYear: 500, points: [
                MapPoint(0.80, 127.80), // Halmahera
                MapPoint(-6.00, 105.80), // Sunda Strait
                MapPoint(-15.70, 46.30) // Madagascar
            ]),
            .init(startYear: 1_000, points: [
                MapPoint(-13.80, -172.00), // Samoa
                MapPoint(-17.60, -149.40), // Society Islands
                MapPoint(19.90, -155.60) // Hawaii
            ]),
            .init(startYear: 1_000, points: [
                MapPoint(-17.60, -149.40), // Society Islands
                MapPoint(-27.10, -109.40) // Rapa Nui
            ]),
            .init(startYear: 1_000, points: [
                MapPoint(-17.60, -149.40), // Society Islands
                MapPoint(-21.20, -159.80), // Cook Islands
                MapPoint(-36.80, 174.80) // Aotearoa New Zealand
            ])
        ],
        endYear: 1_500
    )

    // MARK: Overlays

    static let overlays = [doggerland, persianGulf, greenSahara]

    /// Land between Britain and the continent, drowned by about 6200 BCE.
    static let doggerland = PaleoOverlay(
        id: "doggerland",
        name: L10n.MapLayers.doggerland,
        kind: .exposedLand,
        labelPoint: MapPoint(54.8, 3.5),
        outline: [
            MapPoint(51.05, 1.50), MapPoint(52.50, 1.80), MapPoint(53.50, 0.20),
            MapPoint(54.60, -1.00), MapPoint(55.80, -1.60), MapPoint(56.50, 0.50),
            MapPoint(57.00, 3.00), MapPoint(56.80, 6.50), MapPoint(56.00, 8.10),
            MapPoint(54.90, 8.30), MapPoint(53.60, 7.00), MapPoint(53.20, 5.20),
            MapPoint(52.40, 4.50), MapPoint(51.60, 3.50), MapPoint(51.10, 2.50)
        ],
        fromYear: -10_000,
        toYear: -6_200
    )

    /// The northern Gulf was a river valley until the sea refilled it, by about 6000 BCE.
    static let persianGulf = PaleoOverlay(
        id: "persianGulf",
        name: L10n.MapLayers.persianGulf,
        kind: .exposedLand,
        labelPoint: MapPoint(27.6, 51.0),
        outline: [
            MapPoint(30.00, 48.00), MapPoint(29.90, 50.10), MapPoint(28.90, 50.80),
            MapPoint(27.80, 51.60), MapPoint(27.10, 53.20), MapPoint(26.60, 54.50),
            MapPoint(25.60, 54.00), MapPoint(25.00, 52.40), MapPoint(25.80, 51.60),
            MapPoint(26.20, 50.70), MapPoint(27.00, 49.90), MapPoint(28.00, 48.90),
            MapPoint(29.20, 48.20)
        ],
        fromYear: -10_000,
        toYear: -6_000
    )

    /// African Humid Period: savanna and lakes across today's Sahara, about 9000–3500 BCE.
    static let greenSahara = PaleoOverlay(
        id: "greenSahara",
        name: L10n.MapLayers.greenSahara,
        kind: .greenLand,
        labelPoint: MapPoint(22.0, 5.0),
        outline: [
            MapPoint(16.00, -16.50), MapPoint(21.00, -17.00), MapPoint(26.00, -14.00),
            MapPoint(28.00, -8.00), MapPoint(28.00, 0.00), MapPoint(27.00, 10.00),
            MapPoint(26.00, 18.00), MapPoint(24.00, 25.00), MapPoint(22.00, 31.00),
            MapPoint(18.00, 33.00), MapPoint(15.00, 32.00), MapPoint(14.50, 22.00),
            MapPoint(14.50, 10.00), MapPoint(14.50, 0.00), MapPoint(14.50, -10.00)
        ],
        fromYear: -9_000,
        toYear: -3_500
    )
}
