//
//  PilgrimContentService.swift
//  ancientPlaces
//

import Foundation

/// Routes the user can walk in Pilgrim Mode.
protocol PilgrimContentService: Sendable {
    func fetchRoutes() async throws -> [PilgrimRoute]
    func route(id: PilgrimRoute.ID) async throws -> PilgrimRoute
}

/// Built-in pilgrim routes. Waypoints reuse the coordinates of `HardcodedMapLayerService`.
/// Adding a route is content only: waypoints, names and stories. Sources: `docs/pilgrim-content-sources.md`.
struct HardcodedPilgrimContentService: PilgrimContentService {
    func fetchRoutes() async throws -> [PilgrimRoute] { Self.routes }

    func route(id: PilgrimRoute.ID) async throws -> PilgrimRoute {
        guard let route = Self.routes.first(where: { $0.id == id }) else {
            throw AppError.notFound
        }
        return route
    }

    static let routes = [silkRoad, tinRoute, austronesian]

    /// Chang'an to Antioch, same 10 points as the map's Silk Road.
    /// No `placeID`: the catalog has no site at any of these cities.
    static let silkRoad = PilgrimRoute(
        historic: HardcodedMapLayerService.silkRoad,
        waypoints: [
            PilgrimWaypoint(id: "silkRoad.changan", name: L10n.Pilgrim.Waypoint.changan, story: L10n.Pilgrim.Stories.changan, point: MapPoint(34.26, 108.94)),
            PilgrimWaypoint(id: "silkRoad.lanzhou", name: L10n.Pilgrim.Waypoint.lanzhou, story: L10n.Pilgrim.Stories.lanzhou, point: MapPoint(36.06, 103.83)),
            PilgrimWaypoint(id: "silkRoad.dunhuang", name: L10n.Pilgrim.Waypoint.dunhuang, story: L10n.Pilgrim.Stories.dunhuang, point: MapPoint(40.14, 94.66)),
            PilgrimWaypoint(id: "silkRoad.kashgar", name: L10n.Pilgrim.Waypoint.kashgar, story: L10n.Pilgrim.Stories.kashgar, point: MapPoint(39.47, 75.99)),
            PilgrimWaypoint(id: "silkRoad.samarkand", name: L10n.Pilgrim.Waypoint.samarkand, story: L10n.Pilgrim.Stories.samarkand, point: MapPoint(39.65, 66.96)),
            PilgrimWaypoint(id: "silkRoad.merv", name: L10n.Pilgrim.Waypoint.merv, story: L10n.Pilgrim.Stories.merv, point: MapPoint(37.66, 62.19)),
            PilgrimWaypoint(id: "silkRoad.rhagae", name: L10n.Pilgrim.Waypoint.rhagae, story: L10n.Pilgrim.Stories.rhagae, point: MapPoint(35.69, 51.39)),
            PilgrimWaypoint(id: "silkRoad.ctesiphon", name: L10n.Pilgrim.Waypoint.ctesiphon, story: L10n.Pilgrim.Stories.ctesiphon, point: MapPoint(33.09, 44.58)),
            PilgrimWaypoint(id: "silkRoad.palmyra", name: L10n.Pilgrim.Waypoint.palmyra, story: L10n.Pilgrim.Stories.palmyra, point: MapPoint(34.55, 38.27)),
            PilgrimWaypoint(id: "silkRoad.antioch", name: L10n.Pilgrim.Waypoint.antioch, story: L10n.Pilgrim.Stories.antioch, point: MapPoint(36.20, 36.16))
        ]
    )

    /// Cornwall to Ugarit by sea, same 10 points as the map's Tin Route. Most stops are sea marks
    /// (capes, straits, "south of Crete"), so no `placeID`: no catalog site is one of these stops.
    static let tinRoute = PilgrimRoute(
        historic: HardcodedMapLayerService.tinRoute,
        waypoints: [
            PilgrimWaypoint(id: "tinRoute.cornwall", name: L10n.Pilgrim.Waypoint.cornwall, story: L10n.Pilgrim.Stories.cornwall, point: MapPoint(50.15, -5.30)),
            PilgrimWaypoint(id: "tinRoute.ushant", name: L10n.Pilgrim.Waypoint.ushant, story: L10n.Pilgrim.Stories.ushant, point: MapPoint(48.45, -5.20)),
            PilgrimWaypoint(id: "tinRoute.finisterre", name: L10n.Pilgrim.Waypoint.finisterre, story: L10n.Pilgrim.Stories.finisterre, point: MapPoint(42.90, -9.40)),
            PilgrimWaypoint(id: "tinRoute.stVincent", name: L10n.Pilgrim.Waypoint.stVincent, story: L10n.Pilgrim.Stories.stVincent, point: MapPoint(37.00, -9.10)),
            PilgrimWaypoint(id: "tinRoute.gibraltar", name: L10n.Pilgrim.Waypoint.gibraltar, story: L10n.Pilgrim.Stories.gibraltar, point: MapPoint(35.95, -5.60)),
            PilgrimWaypoint(id: "tinRoute.sardinia", name: L10n.Pilgrim.Waypoint.sardinia, story: L10n.Pilgrim.Stories.sardinia, point: MapPoint(38.85, 8.80)),
            PilgrimWaypoint(id: "tinRoute.sicily", name: L10n.Pilgrim.Waypoint.sicily, story: L10n.Pilgrim.Stories.sicily, point: MapPoint(36.40, 14.50)),
            PilgrimWaypoint(id: "tinRoute.crete", name: L10n.Pilgrim.Waypoint.crete, story: L10n.Pilgrim.Stories.crete, point: MapPoint(34.85, 24.50)),
            PilgrimWaypoint(id: "tinRoute.cyprus", name: L10n.Pilgrim.Waypoint.cyprus, story: L10n.Pilgrim.Stories.cyprus, point: MapPoint(34.70, 32.90)),
            PilgrimWaypoint(id: "tinRoute.ugarit", name: L10n.Pilgrim.Waypoint.ugarit, story: L10n.Pilgrim.Stories.ugarit, point: MapPoint(35.60, 35.78))
        ]
    )

    /// One linear path through the map's branching Austronesian legs: Taiwan to Samoa, then on to Hawaii
    /// (Madagascar, Rapa Nui and Aotearoa branches left out). Fiji → Tonga crosses the antimeridian.
    /// No `placeID`: Rapa Nui is the only catalog site on this route, and it is on a branch.
    static let austronesian = PilgrimRoute(
        historic: HardcodedMapLayerService.austronesian,
        waypoints: [
            PilgrimWaypoint(id: "austronesian.taiwan", name: L10n.Pilgrim.Waypoint.taiwan, story: L10n.Pilgrim.Stories.taiwan, point: MapPoint(23.50, 121.00)),
            PilgrimWaypoint(id: "austronesian.luzon", name: L10n.Pilgrim.Waypoint.luzon, story: L10n.Pilgrim.Stories.luzon, point: MapPoint(17.50, 121.00)),
            PilgrimWaypoint(id: "austronesian.mindanao", name: L10n.Pilgrim.Waypoint.mindanao, story: L10n.Pilgrim.Stories.mindanao, point: MapPoint(7.50, 125.00)),
            PilgrimWaypoint(id: "austronesian.halmahera", name: L10n.Pilgrim.Waypoint.halmahera, story: L10n.Pilgrim.Stories.halmahera, point: MapPoint(0.80, 127.80)),
            PilgrimWaypoint(id: "austronesian.newGuinea", name: L10n.Pilgrim.Waypoint.newGuinea, story: L10n.Pilgrim.Stories.newGuinea, point: MapPoint(-2.50, 140.70)),
            PilgrimWaypoint(id: "austronesian.bismarck", name: L10n.Pilgrim.Waypoint.bismarck, story: L10n.Pilgrim.Stories.bismarck, point: MapPoint(-4.00, 152.00)),
            PilgrimWaypoint(id: "austronesian.solomons", name: L10n.Pilgrim.Waypoint.solomons, story: L10n.Pilgrim.Stories.solomons, point: MapPoint(-9.40, 160.00)),
            PilgrimWaypoint(id: "austronesian.vanuatu", name: L10n.Pilgrim.Waypoint.vanuatu, story: L10n.Pilgrim.Stories.vanuatu, point: MapPoint(-15.40, 167.00)),
            PilgrimWaypoint(id: "austronesian.fiji", name: L10n.Pilgrim.Waypoint.fiji, story: L10n.Pilgrim.Stories.fiji, point: MapPoint(-17.70, 178.00)),
            PilgrimWaypoint(id: "austronesian.tonga", name: L10n.Pilgrim.Waypoint.tonga, story: L10n.Pilgrim.Stories.tonga, point: MapPoint(-21.20, -175.20)),
            PilgrimWaypoint(id: "austronesian.samoa", name: L10n.Pilgrim.Waypoint.samoa, story: L10n.Pilgrim.Stories.samoa, point: MapPoint(-13.80, -172.00)),
            PilgrimWaypoint(id: "austronesian.society", name: L10n.Pilgrim.Waypoint.society, story: L10n.Pilgrim.Stories.society, point: MapPoint(-17.60, -149.40)),
            PilgrimWaypoint(id: "austronesian.hawaii", name: L10n.Pilgrim.Waypoint.hawaii, story: L10n.Pilgrim.Stories.hawaii, point: MapPoint(19.90, -155.60))
        ]
    )
}
