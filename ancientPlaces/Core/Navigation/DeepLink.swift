//
//  DeepLink.swift
//  ancientPlaces
//

import Foundation

/// Opens a sheet over the map, or the Pilgrim tab:
/// - `ancientplaces://search`: search sheet.
/// - `ancientplaces://compare/<id>[/<id>]`: Compare Sites with one or two sites chosen.
/// - `ancientplaces://place/<id>`: place sheet.
/// - `ancientplaces://religion/<id>[?people=<id>&place=<id>]`: religion sheet. With `people`, Back returns
///   to that people sheet; `place` lets the people sheet return to its place.
/// - `ancientplaces://pilgrim[/<routeID>]`: Pilgrim tab. With a route, its primer opens if no journey is active.
struct DeepLink: Equatable, Sendable {
    static let scheme = "ancientplaces"

    let tab: AppTab
    let routes: [Route]
    let sheet: SheetDestination?
    /// Route for the Pilgrim primer. Opened by the Pilgrim tab, which knows whether a journey is active.
    private(set) var pilgrimRouteID: PilgrimRoute.ID?

    init?(url: URL) {
        guard url.scheme?.lowercased() == Self.scheme, let host = url.host() else { return nil }
        let parts = url.pathComponents.filter { $0 != "/" }

        switch (host.lowercased(), parts.first) {
        case ("place", let id?):
            tab = .explore
            routes = []
            sheet = .placeDetail(id: id)
        case ("religion", let id?):
            let query = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? []
            func value(_ name: String) -> String? {
                guard let value = query.first(where: { $0.name == name })?.value, !value.isEmpty else { return nil }
                return value
            }
            tab = .explore
            routes = []
            sheet = .religionDetail(id: id, peopleID: value("people"), placeID: value("place"))
        case ("compare", let first?):
            let second = parts.dropFirst().first
            tab = .explore
            routes = []
            sheet = .compareSites(firstID: first, secondID: second)
        case ("search", _):
            tab = .explore
            routes = []
            sheet = .search
        case ("pilgrim", let routeID):
            tab = .pilgrim
            routes = []
            sheet = nil
            pilgrimRouteID = routeID
        default:
            return nil
        }
    }
}
