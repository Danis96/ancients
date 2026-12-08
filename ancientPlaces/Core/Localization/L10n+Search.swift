//
//  L10n+Search.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    enum Search {
        static let title = LocalizedStringResource("search.title", defaultValue: "Search", comment: "Title of the search sheet and accessibility label of the map's search button")
        static let buttonHint = LocalizedStringResource("search.button.hint", defaultValue: "Find a site by name, people or country.", comment: "VoiceOver hint of the round search button on the map")
        static let prompt = LocalizedStringResource("search.prompt", defaultValue: "Places, peoples, countries", comment: "Placeholder in the search field")
        static let surpriseMe = LocalizedStringResource("search.surpriseMe", defaultValue: "Surprise Me", comment: "Toolbar button in the search sheet that opens a random ancient site")
        static let surpriseMeHint = LocalizedStringResource("search.surpriseMe.hint", defaultValue: "Opens a random site that matches your filters.", comment: "VoiceOver hint of the Surprise Me button")
        static let filterEra = LocalizedStringResource("search.filter.era", defaultValue: "Era", comment: "Filter menu in the search sheet: limit results to chosen historical eras")
        static let filterKind = LocalizedStringResource("search.filter.kind", defaultValue: "Kind", comment: "Filter menu in the search sheet: limit results to kinds of site (city, temple, tomb…)")
        static let filterRegion = LocalizedStringResource("search.filter.region", defaultValue: "Region", comment: "Filter menu in the search sheet: limit results to parts of the world")
        static let clearFilters = LocalizedStringResource("search.filter.clear", defaultValue: "Clear Filters", comment: "Button that removes every search filter")
        static let noMatchesTitle = LocalizedStringResource("search.noMatches.title", defaultValue: "No Matching Places", comment: "Empty state title when the filters exclude every site")
        static let noMatchesMessage = LocalizedStringResource("search.noMatches.message", defaultValue: "Try other filters.", comment: "Empty state message when the filters exclude every site")
        static let nearby = LocalizedStringResource("search.nearby", defaultValue: "Nearby", comment: "Section title above the sites closest to the user")
        static let showNearby = LocalizedStringResource("search.nearby.show", defaultValue: "Show Sites Near Me", comment: "Button that asks for the user's location to list the closest sites")
        static let showNearbyHint = LocalizedStringResource("search.nearby.show.hint", defaultValue: "Asks for your location to sort sites by distance.", comment: "VoiceOver hint of the Show Sites Near Me button")
        static let locating = LocalizedStringResource("search.nearby.locating", defaultValue: "Finding your location…", comment: "Shown while the user's location is being determined")
        static let locationDenied = LocalizedStringResource("search.nearby.denied", defaultValue: "Location access is off. Allow it in Settings to see sites near you.", comment: "Shown in the Nearby section when location permission was denied")
        static let locationUnavailable = LocalizedStringResource("search.nearby.unavailable", defaultValue: "Your location isn't available right now.", comment: "Shown in the Nearby section when no location fix could be found")
        static let openSettings = LocalizedStringResource("search.nearby.openSettings", defaultValue: "Open Settings", comment: "Button that opens the app's page in the Settings app")

        /// Section title above the results, e.g. "20 Places". Varies by plural in the catalog.
        static func resultsHeader(_ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("search.results.header", defaultValue: "\(count) Places", comment: "Section title above the search results with the number of sites found")
        }

        /// Filter menu with its number of chosen values, e.g. "Era (2)".
        static func filterWithCount(_ title: String, _ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("search.filter.withCount", defaultValue: "\(title) (\(count))", comment: "Filter menu label with the number of chosen values, e.g. 'Era (2)'")
        }

        /// VoiceOver value of a filter menu, listing what is chosen.
        static let filterNoneSelected = LocalizedStringResource("search.filter.noneSelected", defaultValue: "Any", comment: "VoiceOver value of a filter menu when nothing is chosen, so every value matches")
    }

    enum MapFilter {
        /// Capsule on the map while search filters hide some pins, e.g. "Showing 5 of 20".
        static func showing(_ shown: Int, of total: Int) -> LocalizedStringResource {
            LocalizedStringResource("map.filter.showing", defaultValue: "Showing \(shown) of \(total)", comment: "Capsule on the map while search filters are on: number of sites shown out of all sites")
        }
        static let hint = LocalizedStringResource("map.filter.hint", defaultValue: "Opens search to change the filters.", comment: "VoiceOver hint of the filter capsule on the map")
    }

    enum PlaceKind {
        static let city = LocalizedStringResource("placeKind.city", defaultValue: "City", comment: "Kind of ancient site: a town or city")
        static let temple = LocalizedStringResource("placeKind.temple", defaultValue: "Temple", comment: "Kind of ancient site: a temple or sanctuary")
        static let tomb = LocalizedStringResource("placeKind.tomb", defaultValue: "Tomb", comment: "Kind of ancient site: a tomb, pyramid or burial mound")
        static let megalith = LocalizedStringResource("placeKind.megalith", defaultValue: "Stone Circle", comment: "Kind of ancient site: a megalithic monument such as a stone circle")
        static let geoglyph = LocalizedStringResource("placeKind.geoglyph", defaultValue: "Geoglyph", comment: "Kind of ancient site: huge figures drawn on the ground, like the Nazca Lines")
        static let monument = LocalizedStringResource("placeKind.monument", defaultValue: "Monument", comment: "Kind of ancient site: a palace, amphitheatre, aqueduct or other monument")
    }
}
