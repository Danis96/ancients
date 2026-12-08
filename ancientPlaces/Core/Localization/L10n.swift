//
//  L10n.swift
//  ancientPlaces
//

import Foundation

enum L10n {
    enum Common {
        static let ok = LocalizedStringResource("common.ok", defaultValue: "OK", comment: "Generic confirm button")
        static let cancel = LocalizedStringResource("common.cancel", defaultValue: "Cancel", comment: "Generic cancel button")
        static let retry = LocalizedStringResource("common.retry", defaultValue: "Try again", comment: "Retry button after an error")
        static let close = LocalizedStringResource("common.close", defaultValue: "Close", comment: "Accessibility label of a close button")

        /// Two parts joined by a middle dot, e.g. "3 places · 11,500 years of history".
        static func separated(_ first: String, _ second: String) -> LocalizedStringResource {
            LocalizedStringResource("common.separated", defaultValue: "\(first) · \(second)", comment: "Two short pieces of text joined by a middle dot separator")
        }

        /// Approximate signed year (BCE negative): "c. 9500 BCE" or "c. 1450 CE".
        /// One key per era so word order can differ per language. The year is formatted with a FormatStyle (no grouping).
        static func approxYear(_ year: Int) -> LocalizedStringResource {
            if year < 0 {
                return LocalizedStringResource(
                    "common.year.approxBCE",
                    defaultValue: "c. \(-year, format: .number.grouping(.never)) BCE",
                    comment: "Approximate year before the common era, e.g. 'c. 9500 BCE'. c. means circa (approximately)"
                )
            }
            return LocalizedStringResource(
                "common.year.approxCE",
                defaultValue: "c. \(max(year, 1), format: .number.grouping(.never)) CE",
                comment: "Approximate year of the common era, e.g. 'c. 1450 CE'. c. means circa (approximately)"
            )
        }
    }

    enum Tab {
        static let explore = LocalizedStringResource("tab.explore", defaultValue: "Explore", comment: "Tab bar item for the map of ancient places")
        static let pilgrim = LocalizedStringResource("tab.pilgrim", defaultValue: "Pilgrim", comment: "Tab bar item for Pilgrim Mode, where the user's daily steps move them along a historic trade route")
    }

    enum Map {
        static let title = LocalizedStringResource("map.title", defaultValue: "Ancients", comment: "Map screen title")
        static let loading = LocalizedStringResource("map.loading", defaultValue: "Loading places…", comment: "Shown while the places are loading")
        static let errorTitle = LocalizedStringResource("map.error.title", defaultValue: "Couldn't load places", comment: "Title of the error state on the map screen")
        static let styleLabel = LocalizedStringResource("map.style.label", defaultValue: "Map style", comment: "Accessibility label of the map style picker")
        static let styleStandard = LocalizedStringResource("map.style.standard", defaultValue: "Standard", comment: "Map style option: standard map")
        static let styleMuted = LocalizedStringResource("map.style.muted", defaultValue: "Muted", comment: "Map style option: standard map with softer, low-contrast colors")
        static let styleSatellite = LocalizedStringResource("map.style.satellite", defaultValue: "Satellite", comment: "Map style option: satellite imagery without labels")
        static let styleHybrid = LocalizedStringResource("map.style.hybrid", defaultValue: "Hybrid", comment: "Map style option: satellite imagery with road and place labels")
        static let regionEuropeMiddleEast = LocalizedStringResource("map.region.europeMiddleEast", defaultValue: "Europe & Middle East", comment: "Capsule button under the timeline that moves the map to Europe and the Middle East")
        static let regionAmericas = LocalizedStringResource("map.region.americas", defaultValue: "Americas", comment: "Capsule button under the timeline that moves the map to North, Central and South America")
        static let regionAsia = LocalizedStringResource("map.region.asia", defaultValue: "Asia", comment: "Capsule button under the timeline that moves the map to Asia")
        static let regionHint = LocalizedStringResource("map.region.hint", defaultValue: "Moves the map to this region. The timeline stays where it is.", comment: "VoiceOver hint of the region buttons under the timeline")

        static func markerLabel(name: String, era: String, country: String) -> LocalizedStringResource {
            LocalizedStringResource(
                "map.marker.accessibilityLabel",
                defaultValue: "\(name), \(era), \(country)",
                comment: "VoiceOver label of a map marker: place name, era, country. Example: 'Stonehenge, Neolithic, England'"
            )
        }
    }

    enum PlaceDetail {
        static let built = LocalizedStringResource("placeDetail.built", defaultValue: "Built", comment: "Quick fact label: approximate construction date")
        static let age = LocalizedStringResource("placeDetail.age", defaultValue: "Age", comment: "Quick fact label: how old the place is today")
        static let country = LocalizedStringResource("placeDetail.country", defaultValue: "Country", comment: "Quick fact label: country where the place is")
        static let about = LocalizedStringResource("placeDetail.about", defaultValue: "About", comment: "Section title above the place summary")
        static let details = LocalizedStringResource("placeDetail.details", defaultValue: "Details", comment: "Section title above the list of facts")
        static let inDeepTime = LocalizedStringResource("placeDetail.inDeepTime", defaultValue: "In Deep Time", comment: "Section title of the card that places the site on the 12,000-year ruler")
        static let otherPlaces = LocalizedStringResource("placeDetail.otherPlaces", defaultValue: "Other Places", comment: "Section title above rows that compare this site's age with the other sites")
        static let errorTitle = LocalizedStringResource("placeDetail.error.title", defaultValue: "Couldn't load this place", comment: "Title of the error state in the place detail sheet")
        static let location = LocalizedStringResource("placeDetail.location", defaultValue: "Location", comment: "Section title above the small map")
        static let lookAround = LocalizedStringResource("placeDetail.lookAround", defaultValue: "Look Around", comment: "Section title above Apple's street-level Look Around preview. Use Apple's localized name for the Look Around feature")

        static func lookAroundLabel(_ name: String) -> LocalizedStringResource {
            LocalizedStringResource("placeDetail.lookAround.accessibilityLabel", defaultValue: "Look Around at \(name)", comment: "VoiceOver label of the street-level Look Around preview, e.g. 'Look Around at Stonehenge'")
        }
        static let showInTime = LocalizedStringResource("placeDetail.showInTime", defaultValue: "Show in Time", comment: "Button: closes the card and moves the map timeline to the year this site was built")
        static let openInMaps = LocalizedStringResource("placeDetail.openInMaps", defaultValue: "Open in Maps", comment: "Button: opens the site in Apple Maps")
        static let open = LocalizedStringResource("placeDetail.open", defaultValue: "Open", comment: "Small button on the location card that opens the site in Apple Maps")
        static let share = LocalizedStringResource("placeDetail.share", defaultValue: "Share", comment: "Accessibility label of the share button in the place card")

        static func photoCredit(_ credit: String) -> LocalizedStringResource {
            LocalizedStringResource(
                "placeDetail.photoCredit",
                defaultValue: "Photo: \(credit)",
                comment: "Photo attribution at the bottom of the place card. The argument is the photographer and license"
            )
        }

        /// Quick fact value, e.g. "5,000 yrs".
        static func ageValue(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("placeDetail.ageValue", defaultValue: "\(years) yrs", comment: "Quick fact value: approximate age of the place today. yrs = years")
        }

        static func yearsLater(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("placeDetail.comparison.later", defaultValue: "\(years) yrs later", comment: "Comparison row: the other site was built this many years after this one. yrs = years")
        }

        static func yearsEarlier(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("placeDetail.comparison.earlier", defaultValue: "\(years) yrs earlier", comment: "Comparison row: the other site was built this many years before this one. yrs = years")
        }

        static func showAll(_ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("placeDetail.otherPlaces.showAll", defaultValue: "Show All (\(count))", comment: "Button below the Other Places rows that reveals every row. The argument is the total number of places")
        }

        static let showLess = LocalizedStringResource("placeDetail.otherPlaces.showLess", defaultValue: "Show Less", comment: "Button below the expanded Other Places rows that hides all but the first few")
        static let expanded = LocalizedStringResource("placeDetail.otherPlaces.expanded", defaultValue: "Expanded", comment: "VoiceOver value of the Show All/Show Less button when every Other Places row is shown")
        static let collapsed = LocalizedStringResource("placeDetail.otherPlaces.collapsed", defaultValue: "Collapsed", comment: "VoiceOver value of the Show All/Show Less button when only the first few Other Places rows are shown")

        /// Latitude with hemisphere, e.g. "51.1789° N".
        static func latitude(_ value: Double) -> LocalizedStringResource {
            let degrees = abs(value)
            return value >= 0
                ? LocalizedStringResource("placeDetail.latitude.north", defaultValue: "\(degrees, format: .number.precision(.fractionLength(4)))° N", comment: "Latitude north of the equator, e.g. '51.1789° N'")
                : LocalizedStringResource("placeDetail.latitude.south", defaultValue: "\(degrees, format: .number.precision(.fractionLength(4)))° S", comment: "Latitude south of the equator, e.g. '33.8688° S'")
        }

        /// Longitude with hemisphere, e.g. "1.8262° W".
        static func longitude(_ value: Double) -> LocalizedStringResource {
            let degrees = abs(value)
            return value >= 0
                ? LocalizedStringResource("placeDetail.longitude.east", defaultValue: "\(degrees, format: .number.precision(.fractionLength(4)))° E", comment: "Longitude east of Greenwich, e.g. '31.1342° E'")
                : LocalizedStringResource("placeDetail.longitude.west", defaultValue: "\(degrees, format: .number.precision(.fractionLength(4)))° W", comment: "Longitude west of Greenwich, e.g. '1.8262° W'")
        }
    }

    enum Era {
        static let mesolithic = LocalizedStringResource("era.mesolithic", defaultValue: "Mesolithic", comment: "Historical era, the Middle Stone Age of hunter-gatherers in Europe (c. 10,000–5,000 BCE)")
        static let prePotteryNeolithic = LocalizedStringResource("era.prePotteryNeolithic", defaultValue: "Pre-Pottery Neolithic", comment: "Historical era, before pottery was used (c. 10,000–6,500 BCE)")
        static let neolithic = LocalizedStringResource("era.neolithic", defaultValue: "Neolithic", comment: "Historical era, the New Stone Age")
        static let bronzeAge = LocalizedStringResource("era.bronzeAge", defaultValue: "Bronze Age", comment: "Historical era, when bronze was the main metal")
        static let oldKingdom = LocalizedStringResource("era.oldKingdom", defaultValue: "Old Kingdom", comment: "Historical era of ancient Egypt (c. 2686–2181 BCE)")
        static let ironAge = LocalizedStringResource("era.ironAge", defaultValue: "Iron Age", comment: "Historical era, when iron replaced bronze (c. 1200–550 BCE)")
        static let classicalAntiquity = LocalizedStringResource("era.classicalAntiquity", defaultValue: "Classical Antiquity", comment: "Historical era of Greece, Rome, Persia and their contemporaries in Asia and Africa (c. 800 BCE–500 CE)")
        static let lateArchaic = LocalizedStringResource("era.lateArchaic", defaultValue: "Late Archaic", comment: "Historical era in the Americas, before pottery and large-scale farming (c. 3000–1000 BCE)")
        static let formative = LocalizedStringResource("era.formative", defaultValue: "Formative", comment: "Historical era in the Americas when the first villages, temples and states formed (c. 2000 BCE–250 CE)")
        static let classic = LocalizedStringResource("era.classic", defaultValue: "Classic", comment: "Historical era in Mesoamerica and the Andes (c. 250–900 CE)")
        static let postclassic = LocalizedStringResource("era.postclassic", defaultValue: "Postclassic", comment: "Historical era in Mesoamerica after the Classic period (c. 900–1521 CE)")
        static let pueblo = LocalizedStringResource("era.pueblo", defaultValue: "Pueblo period", comment: "Historical era of the Ancestral Puebloans of the American Southwest (c. 750–1300 CE)")
        static let mississippian = LocalizedStringResource("era.mississippian", defaultValue: "Mississippian", comment: "Historical era of mound-building towns in eastern North America (c. 800–1600 CE)")
        static let medieval = LocalizedStringResource("era.medieval", defaultValue: "Medieval Period", comment: "Historical era outside the Americas (c. 500–1500 CE)")
        static let aboriginalAustralia = LocalizedStringResource("era.aboriginalAustralia", defaultValue: "Aboriginal Australia", comment: "Historical era of Aboriginal peoples in Australia before European colonisation (here from c. 6,600 years ago, Budj Bim, to 1788)")
        static let inca = LocalizedStringResource("era.inca", defaultValue: "Inca Empire", comment: "Historical era of the Inca state in the Andes (c. 1400–1533 CE)")
    }

    enum Error {
        static let network = LocalizedStringResource("error.network", defaultValue: "No internet connection.", comment: "Shown when a request fails because the device is offline")
        static let notFound = LocalizedStringResource("error.notFound", defaultValue: "This place could not be found.", comment: "Shown when a place id does not exist")
        static let stepsUnavailable = LocalizedStringResource("error.stepsUnavailable", defaultValue: "Step data isn't available on this device.", comment: "Shown when this device has no Health step data at all (e.g. some iPads), so Pilgrim Mode cannot count steps")
        static let generic = LocalizedStringResource("error.generic", defaultValue: "Something went wrong.", comment: "Fallback error message")
    }
}
