//
//  SheetDestination.swift
//  ancientPlaces
//

enum SheetDestination: Identifiable, Hashable, Sendable {
    case placeDetail(id: Place.ID)
    /// `placeID` is the place card the sheet was opened from, so Back can return to it.
    case peopleDetail(id: People.ID, placeID: Place.ID?)
    /// `peopleID` and `placeID` let Back return to the people sheet, which can return to its place.
    case religionDetail(id: Religion.ID, peopleID: People.ID?, placeID: Place.ID?)
    /// Search, filters, Nearby and Surprise Me.
    case search
    /// "Compare Sites". `secondID` is `nil` until the user picks one.
    case compareSites(firstID: Place.ID, secondID: Place.ID?)
    /// Split map of two years. `nil` means today.
    case yearComparison(left: Int?, right: Int?)
    /// Sun rays over the site for a chosen season and year. Back returns to the place card.
    case sunPath(placeID: Place.ID)
    /// Health primer and length picker; Begin starts a journey on this route.
    case pilgrimPrimer(routeID: PilgrimRoute.ID)
    /// Stories of newly reached waypoints, in route order. Several unlocks share one sheet.
    case pilgrimStory(routeID: PilgrimRoute.ID, waypointIDs: [PilgrimWaypoint.ID])

    var id: Self { self }
}
