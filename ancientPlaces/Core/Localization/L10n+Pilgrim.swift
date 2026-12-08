//
//  L10n+Pilgrim.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    enum Pilgrim {
        static let title = LocalizedStringResource("pilgrim.title", defaultValue: "Pilgrim", comment: "Navigation title of Pilgrim Mode, where the user's daily steps move them along a historic trade route")
        static let errorTitle = LocalizedStringResource("pilgrim.error.title", defaultValue: "Couldn't load your journey", comment: "Pilgrim Mode: title of the error state")
        static let unavailableTitle = LocalizedStringResource("pilgrim.unavailable.title", defaultValue: "No Step Data", comment: "Pilgrim Mode: title shown on devices without Health step data (e.g. some iPads)")
        static let unavailableMessage = LocalizedStringResource("pilgrim.unavailable.message", defaultValue: "Pilgrim needs step data from an iPhone.", comment: "Pilgrim Mode: explanation shown on devices without Health step data")
        static let hintStartWalking = LocalizedStringResource("pilgrim.hint.startWalking", defaultValue: "Start walking. Your steps will appear here.", comment: "Pilgrim Mode: shown right after the journey began, while no step has counted yet")
        static let hintCheckHealth = LocalizedStringResource("pilgrim.hint.checkHealth", defaultValue: "No steps yet. If you walked today, check Health access: Settings › Health › Data Access & Devices › Ancients.", comment: "Pilgrim Mode: shown when no step has counted an hour after the journey began. Use the system's localized names for the Settings and Health menu items")
        static let abandon = LocalizedStringResource("pilgrim.abandon", defaultValue: "Abandon Journey", comment: "Pilgrim Mode: destructive button that ends the current journey")
        static let abandonTitle = LocalizedStringResource("pilgrim.abandon.title", defaultValue: "Abandon this journey?", comment: "Pilgrim Mode: title of the confirmation before ending the current journey")
        static let abandonMessage = LocalizedStringResource("pilgrim.abandon.message", defaultValue: "You will leave the route and can start a new journey.", comment: "Pilgrim Mode: message of the confirmation before ending the current journey")
        static let completeTitle = LocalizedStringResource("pilgrim.complete.title", defaultValue: "Journey Complete", comment: "Pilgrim Mode: small heading above 'You reached Antioch' after the last stop of the route")
        static let newJourney = LocalizedStringResource("pilgrim.newJourney", defaultValue: "Start a New Journey", comment: "Pilgrim Mode: button after a completed journey that goes back to the route list")

        static func todaySteps(_ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("pilgrim.steps.today", defaultValue: "\(count) steps today", comment: "Pilgrim Mode: steps walked today, e.g. '3,240 steps today'")
        }

        /// "Chang'an to Antioch": a route or a leg between two stops.
        static func fromTo(_ start: String, _ end: String) -> LocalizedStringResource {
            LocalizedStringResource("pilgrim.fromTo", defaultValue: "\(start) to \(end)", comment: "Pilgrim Mode: a route or leg from one stop to another, e.g. 'Chang'an to Antioch'")
        }

        enum Picker {
            static let intro = LocalizedStringResource("pilgrim.picker.intro", defaultValue: "Walk a historic route with the steps you take anyway. Each stop unlocks its story.", comment: "Pilgrim Mode: intro line under the title of the route list")
            static let pastJourneys = LocalizedStringResource("pilgrim.picker.pastJourneys", defaultValue: "Past Journeys", comment: "Pilgrim Mode: section title above completed journeys")
            static let tradeRoute = LocalizedStringResource("pilgrim.picker.kind.trade", defaultValue: "Trade Route", comment: "Pilgrim Mode: kind of a route in the route card overline, e.g. the Silk Road")
            static let migrationRoute = LocalizedStringResource("pilgrim.picker.kind.migration", defaultValue: "Migration Route", comment: "Pilgrim Mode: kind of a route in the route card overline, e.g. the Austronesian Voyages")

            /// "Trade Route · c. 130 BCE – 1450 CE"
            static func overline(_ kind: String, _ years: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.picker.overline", defaultValue: "\(kind) · \(years)", comment: "Pilgrim Mode: small heading above a route name: its kind and the years it was in use, e.g. 'Trade Route · c. 130 BCE – 1450 CE'")
            }

            static func weeksRange(_ min: Int, _ max: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.picker.weeksRange", defaultValue: "\(min)–\(max) wks", comment: "Pilgrim Mode: short range of how many weeks a journey takes, shown as a stat value, e.g. '2–8 wks'")
            }

            static func pastDetail(_ length: String, _ date: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.picker.pastDetail", defaultValue: "\(length) · Completed \(date)", comment: "Pilgrim Mode: subtitle of a completed journey: its length and completion date, e.g. 'Standard · Completed Dec 5, 2026'")
            }
        }

        enum Stats {
            static let stops = LocalizedStringResource("pilgrim.stats.stops", defaultValue: "Stops", comment: "Pilgrim Mode: stat label, number of stops on the route")
            static let distance = LocalizedStringResource("pilgrim.stats.distance", defaultValue: "Distance", comment: "Pilgrim Mode: stat label, real length of the route")
            static let walked = LocalizedStringResource("pilgrim.stats.walked", defaultValue: "Walked", comment: "Pilgrim Mode: stat label, steps walked since the journey began")
            static let done = LocalizedStringResource("pilgrim.stats.done", defaultValue: "Done", comment: "Pilgrim Mode: stat label, percent of the route completed")
            static let steps = LocalizedStringResource("pilgrim.stats.steps", defaultValue: "Steps", comment: "Pilgrim Mode: stat label on the completed journey, total steps")
            static let days = LocalizedStringResource("pilgrim.stats.days", defaultValue: "Days", comment: "Pilgrim Mode: stat label on the completed journey, days on the road")

            static func stopsValue(_ reached: Int, _ total: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.stats.stopsValue", defaultValue: "\(reached) of \(total)", comment: "Pilgrim Mode: stat value, stops reached out of all stops, e.g. '3 of 10'")
            }
        }

        enum Journey {
            static let options = LocalizedStringResource("pilgrim.journey.options", defaultValue: "Journey Options", comment: "Pilgrim Mode: accessibility label of the '…' menu on the journey map")
            static let roadHeader = LocalizedStringResource("pilgrim.journey.road", defaultValue: "The Road", comment: "Pilgrim Mode: section title above the list of all stops of the route")

            static func header(_ route: String, _ day: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.header", defaultValue: "\(route) · Day \(day)", comment: "Pilgrim Mode: label over the journey map, route name and day of the journey (start day is day 1), e.g. 'Silk Road · Day 6'")
            }

            static func mapLabel(_ route: String, _ percent: String, _ from: String, _ to: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.mapLabel", defaultValue: "\(route). Walked \(percent), between \(from) and \(to).", comment: "Pilgrim Mode: VoiceOver label of the journey map, e.g. 'Silk Road. Walked 31%, between Dunhuang and Kashgar.'")
            }

            static func nextStop(_ number: Int, _ total: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.nextStop", defaultValue: "Next stop · \(number) of \(total)", comment: "Pilgrim Mode: small heading of the next-stop card, e.g. 'Next stop · 4 of 10'")
            }

            static func stepsToGo(_ count: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.stepsToGo", defaultValue: "\(count) steps to go", comment: "Pilgrim Mode: steps left to the next stop, e.g. '3,240 steps to go'")
            }

            static func reached(_ date: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.reached", defaultValue: "Reached \(date)", comment: "Pilgrim Mode: when the user reached a stop, e.g. 'Reached Dec 5'")
            }

            static func wayDone(_ percent: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.wayDone", defaultValue: "\(percent) of the way", comment: "Pilgrim Mode: how far the user is on the way to the next stop, e.g. '82% of the way'")
            }

            static func unlockHint(_ previous: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.unlockHint", defaultValue: "Reach \(previous) to unlock", comment: "Pilgrim Mode: subtitle of a locked stop, naming the stop before it, e.g. 'Reach Kashgar to unlock'")
            }

            static func lockedValue(_ previous: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.journey.lockedValue", defaultValue: "Locked. Reach \(previous) to unlock.", comment: "Pilgrim Mode: VoiceOver value of a locked stop, e.g. 'Locked. Reach Kashgar to unlock.'")
            }
        }

        enum Length {
            static let short = LocalizedStringResource("pilgrim.length.short", defaultValue: "Short", comment: "Pilgrim Mode journey length option: 100,000 steps")
            static let standard = LocalizedStringResource("pilgrim.length.standard", defaultValue: "Standard", comment: "Pilgrim Mode journey length option: 200,000 steps")
            static let long = LocalizedStringResource("pilgrim.length.long", defaultValue: "Long", comment: "Pilgrim Mode journey length option: 400,000 steps")
            static let label = LocalizedStringResource("pilgrim.length.label", defaultValue: "Length", comment: "Pilgrim Mode: stat label, how many weeks a journey on the route takes")
            static let header = LocalizedStringResource("pilgrim.length.header", defaultValue: "Journey Length", comment: "Pilgrim Mode primer: section title above the Short / Standard / Long options")

            static func detail(_ steps: Int, _ weeks: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.length.detail", defaultValue: "\(steps) steps · about \(weeks) weeks", comment: "Pilgrim Mode primer: total steps of a journey length and how long it takes, e.g. '200,000 steps · about 4 weeks'")
            }
        }

        enum Primer {
            static let healthTitle = LocalizedStringResource("pilgrim.primer.health.title", defaultValue: "Reads your step count", comment: "Pilgrim Mode primer: row title explaining that the app reads the step count from Apple Health")
            static let healthDetail = LocalizedStringResource("pilgrim.primer.health.detail", defaultValue: "From Health, including Apple Watch. Nothing else, and nothing is written.", comment: "Pilgrim Mode primer: row detail under 'Reads your step count'")
            static let deviceTitle = LocalizedStringResource("pilgrim.primer.device.title", defaultValue: "Stays on this iPhone", comment: "Pilgrim Mode primer: row title explaining that step data never leaves the device")
            static let deviceDetail = LocalizedStringResource("pilgrim.primer.device.detail", defaultValue: "Steps are never saved or sent. Only your stops are remembered.", comment: "Pilgrim Mode primer: row detail under 'Stays on this iPhone'")
            static let begin = LocalizedStringResource("pilgrim.primer.begin", defaultValue: "Begin Journey", comment: "Pilgrim Mode: button that opens the primer from the route list, and in the primer asks for Health access and begins the journey")
            static let notNow = LocalizedStringResource("pilgrim.primer.notNow", defaultValue: "Not Now", comment: "Pilgrim Mode primer: button that closes the primer without starting")
            static let errorTitle = LocalizedStringResource("pilgrim.primer.error.title", defaultValue: "Couldn't load this route", comment: "Pilgrim Mode primer: title of the error state")

            static func title(_ route: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.primer.title", defaultValue: "Walk the \(route)", comment: "Pilgrim Mode primer title with the route name, e.g. 'Walk the Silk Road'")
            }

            static func subtitle(_ start: String, _ end: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.primer.subtitle", defaultValue: "Your everyday steps move you from \(start) toward \(end).", comment: "Pilgrim Mode primer: line under the title with the first and last stop, e.g. 'Your everyday steps move you from Chang'an toward Antioch.'")
            }

            static func footnote(_ distance: String, _ stops: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.primer.footnote", defaultValue: "\(distance), \(stops) stops. Counting starts when you tap Begin.", comment: "Pilgrim Mode primer: note under the length options with the route's real distance and number of stops, e.g. '6,809 km, 10 stops. Counting starts when you tap Begin.'")
            }
        }

        enum Story {
            static let comingSoonTitle = LocalizedStringResource("pilgrim.story.comingSoon.title", defaultValue: "Story Coming Soon", comment: "Pilgrim Mode: title shown in place of a waypoint story that is not written yet")
            static let comingSoon = LocalizedStringResource("pilgrim.story.comingSoon", defaultValue: "The story of this stop is coming soon.", comment: "Pilgrim Mode: shown in place of a waypoint story that is not written yet")
            static let done = LocalizedStringResource("pilgrim.story.done", defaultValue: "Done", comment: "Pilgrim Mode: button that closes the story sheet")
            static let showOnMap = LocalizedStringResource("pilgrim.story.showOnMap", defaultValue: "Show on Map", comment: "Pilgrim Mode: button in the story sheet that opens the matching ancient site on the Explore map")
            static let errorTitle = LocalizedStringResource("pilgrim.story.error.title", defaultValue: "Couldn't load this story", comment: "Pilgrim Mode: title of the error state in the story sheet")

            static func stop(_ number: Int, _ total: Int) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.story.stop", defaultValue: "Stop \(number) of \(total)", comment: "Pilgrim Mode: small heading of a stop's story, e.g. 'Stop 3 of 10'")
            }

            static func stopReached(_ number: Int, _ total: Int, _ date: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.story.stopReached", defaultValue: "Stop \(number) of \(total) · Reached \(date)", comment: "Pilgrim Mode: small heading of a stop's story with the date it was reached, e.g. 'Stop 3 of 10 · Reached Dec 5'")
            }

            static func continueTo(_ name: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.story.continueTo", defaultValue: "Continue to \(name)", comment: "Pilgrim Mode: button in the story sheet that shows the story of the next newly reached stop, e.g. 'Continue to Kashgar'")
            }
        }

        enum Complete {
            static let road = LocalizedStringResource("pilgrim.complete.road", defaultValue: "Your Road", comment: "Pilgrim Mode: section title above the names of all stops of a completed journey")
            static let readAgain = LocalizedStringResource("pilgrim.complete.readAgain", defaultValue: "Read the Stories Again", comment: "Pilgrim Mode: button after a completed journey that opens the stories of all stops")

            static func reached(_ name: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.complete.reached", defaultValue: "You reached \(name)", comment: "Pilgrim Mode: title after the last stop of the route, e.g. 'You reached Antioch'")
            }

            static func message(_ start: String) -> LocalizedStringResource {
                LocalizedStringResource("pilgrim.complete.message", defaultValue: "All the way from \(start), on foot, one day at a time.", comment: "Pilgrim Mode: line under 'You reached Antioch' with the first stop, e.g. 'All the way from Chang'an, on foot, one day at a time.'")
            }
        }

        enum Waypoint {
            static let changan = LocalizedStringResource("pilgrim.waypoint.silkRoad.changan", defaultValue: "Chang'an", comment: "Pilgrim Mode stop: Chang'an, Han and Tang capital of China (today Xi'an), start of the Silk Road")
            static let lanzhou = LocalizedStringResource("pilgrim.waypoint.silkRoad.lanzhou", defaultValue: "Lanzhou", comment: "Pilgrim Mode stop: Lanzhou, Silk Road crossing of the Yellow River in China")
            static let dunhuang = LocalizedStringResource("pilgrim.waypoint.silkRoad.dunhuang", defaultValue: "Dunhuang", comment: "Pilgrim Mode stop: Dunhuang, Silk Road oasis town in China at the edge of the Gobi desert")
            static let kashgar = LocalizedStringResource("pilgrim.waypoint.silkRoad.kashgar", defaultValue: "Kashgar", comment: "Pilgrim Mode stop: Kashgar, Silk Road oasis city in western China")
            static let samarkand = LocalizedStringResource("pilgrim.waypoint.silkRoad.samarkand", defaultValue: "Samarkand", comment: "Pilgrim Mode stop: Samarkand, Silk Road city in today's Uzbekistan")
            static let merv = LocalizedStringResource("pilgrim.waypoint.silkRoad.merv", defaultValue: "Merv", comment: "Pilgrim Mode stop: Merv, ancient Silk Road oasis city in today's Turkmenistan")
            static let rhagae = LocalizedStringResource("pilgrim.waypoint.silkRoad.rhagae", defaultValue: "Rhagae", comment: "Pilgrim Mode stop: Rhagae (Ray), ancient city near today's Tehran, Iran. Use the usual historic name in your language")
            static let ctesiphon = LocalizedStringResource("pilgrim.waypoint.silkRoad.ctesiphon", defaultValue: "Ctesiphon", comment: "Pilgrim Mode stop: Ctesiphon, Parthian and Sasanian capital on the Tigris in today's Iraq")
            static let palmyra = LocalizedStringResource("pilgrim.waypoint.silkRoad.palmyra", defaultValue: "Palmyra", comment: "Pilgrim Mode stop: Palmyra, caravan city in the Syrian desert")
            static let antioch = LocalizedStringResource("pilgrim.waypoint.silkRoad.antioch", defaultValue: "Antioch", comment: "Pilgrim Mode stop: Antioch (today Antakya, Turkey), end of the Silk Road at the Mediterranean")
            static let cornwall = LocalizedStringResource("pilgrim.waypoint.tinRoute.cornwall", defaultValue: "Cornwall", comment: "Pilgrim Mode stop: Cornwall, tin-mining region of south-west Britain, start of the Bronze Age Tin Route")
            static let ushant = LocalizedStringResource("pilgrim.waypoint.tinRoute.ushant", defaultValue: "Ushant", comment: "Pilgrim Mode stop: Ushant (French: Ouessant), island off the western tip of Brittany, France")
            static let finisterre = LocalizedStringResource("pilgrim.waypoint.tinRoute.finisterre", defaultValue: "Cape Finisterre", comment: "Pilgrim Mode stop: Cape Finisterre, headland in Galicia, north-west Spain")
            static let stVincent = LocalizedStringResource("pilgrim.waypoint.tinRoute.stVincent", defaultValue: "Cape St. Vincent", comment: "Pilgrim Mode stop: Cape St. Vincent, south-western tip of Portugal")
            static let gibraltar = LocalizedStringResource("pilgrim.waypoint.tinRoute.gibraltar", defaultValue: "Strait of Gibraltar", comment: "Pilgrim Mode stop: Strait of Gibraltar between Spain and Morocco")
            static let sardinia = LocalizedStringResource("pilgrim.waypoint.tinRoute.sardinia", defaultValue: "Sardinia", comment: "Pilgrim Mode stop: Sardinia, Mediterranean island (Italy)")
            static let sicily = LocalizedStringResource("pilgrim.waypoint.tinRoute.sicily", defaultValue: "Sicily", comment: "Pilgrim Mode stop: Sicily, Mediterranean island (Italy); the stop is at sea south of the island")
            static let crete = LocalizedStringResource("pilgrim.waypoint.tinRoute.crete", defaultValue: "Crete", comment: "Pilgrim Mode stop: Crete, Greek island; the stop is at sea south of the island")
            static let cyprus = LocalizedStringResource("pilgrim.waypoint.tinRoute.cyprus", defaultValue: "Cyprus", comment: "Pilgrim Mode stop: Cyprus, copper-rich island in the eastern Mediterranean")
            static let ugarit = LocalizedStringResource("pilgrim.waypoint.tinRoute.ugarit", defaultValue: "Ugarit", comment: "Pilgrim Mode stop: Ugarit, Bronze Age port city on the Syrian coast, end of the Tin Route")
            static let taiwan = LocalizedStringResource("pilgrim.waypoint.austronesian.taiwan", defaultValue: "Taiwan", comment: "Pilgrim Mode stop: Taiwan, homeland of the Austronesian languages, start of the Austronesian Voyages")
            static let luzon = LocalizedStringResource("pilgrim.waypoint.austronesian.luzon", defaultValue: "Luzon", comment: "Pilgrim Mode stop: Luzon, northern island of the Philippines")
            static let mindanao = LocalizedStringResource("pilgrim.waypoint.austronesian.mindanao", defaultValue: "Mindanao", comment: "Pilgrim Mode stop: Mindanao, southern island of the Philippines")
            static let halmahera = LocalizedStringResource("pilgrim.waypoint.austronesian.halmahera", defaultValue: "Halmahera", comment: "Pilgrim Mode stop: Halmahera, island in the northern Moluccas, Indonesia")
            static let newGuinea = LocalizedStringResource("pilgrim.waypoint.austronesian.newGuinea", defaultValue: "New Guinea Coast", comment: "Pilgrim Mode stop: The north coast of New Guinea")
            static let bismarck = LocalizedStringResource("pilgrim.waypoint.austronesian.bismarck", defaultValue: "Bismarck Archipelago", comment: "Pilgrim Mode stop: Bismarck Archipelago, island group north-east of New Guinea (Papua New Guinea)")
            static let solomons = LocalizedStringResource("pilgrim.waypoint.austronesian.solomons", defaultValue: "Solomon Islands", comment: "Pilgrim Mode stop: Solomon Islands, Pacific island group east of New Guinea")
            static let vanuatu = LocalizedStringResource("pilgrim.waypoint.austronesian.vanuatu", defaultValue: "Vanuatu", comment: "Pilgrim Mode stop: Vanuatu, Pacific island group")
            static let fiji = LocalizedStringResource("pilgrim.waypoint.austronesian.fiji", defaultValue: "Fiji", comment: "Pilgrim Mode stop: Fiji, Pacific island group")
            static let tonga = LocalizedStringResource("pilgrim.waypoint.austronesian.tonga", defaultValue: "Tonga", comment: "Pilgrim Mode stop: Tonga, Pacific island group in western Polynesia")
            static let samoa = LocalizedStringResource("pilgrim.waypoint.austronesian.samoa", defaultValue: "Samoa", comment: "Pilgrim Mode stop: Samoa, Pacific island group in western Polynesia")
            static let society = LocalizedStringResource("pilgrim.waypoint.austronesian.society", defaultValue: "Society Islands", comment: "Pilgrim Mode stop: Society Islands (Tahiti, Raiatea), French Polynesia")
            static let hawaii = LocalizedStringResource("pilgrim.waypoint.austronesian.hawaii", defaultValue: "Hawaii", comment: "Pilgrim Mode stop: Hawaii, Pacific island group, end of the Austronesian Voyages")
        }
    }
}
