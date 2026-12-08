//
//  L10n+Timeline.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    enum Timeline {
        static let title = LocalizedStringResource("timeline.title", defaultValue: "Through Time", comment: "Caption at the top of the timeline panel on the map")
        static let today = LocalizedStringResource("timeline.today", defaultValue: "Today", comment: "Big year readout when the timeline is at the present")
        static let allEras = LocalizedStringResource("timeline.allEras", defaultValue: "All eras", comment: "Capsule button that moves the timeline back to today and shows every site")
        static let allErasHint = LocalizedStringResource("timeline.allEras.hint", defaultValue: "Moves the timeline back to today.", comment: "VoiceOver hint of the 'All eras' button")
        static let rulerLabel = LocalizedStringResource("timeline.ruler.accessibilityLabel", defaultValue: "Timeline", comment: "VoiceOver label of the draggable deep-time ruler")
        static let rulerNow = LocalizedStringResource("timeline.ruler.now", defaultValue: "Now", comment: "Label at the right end of the deep-time ruler (the present)")
        static let rulerFirstCE = LocalizedStringResource("timeline.ruler.firstCE", defaultValue: "1 CE", comment: "Ruler label for year 1 of the common era")
        static let beingBuilt = LocalizedStringResource("timeline.pin.beingBuilt", defaultValue: "Being built", comment: "Caption under a map pin when the site was under construction at the selected year")
        static let play = LocalizedStringResource("timeline.play", defaultValue: "Play timeline", comment: "VoiceOver label of the button that sweeps the timeline from 10,000 BCE to today")
        static let pause = LocalizedStringResource("timeline.pause", defaultValue: "Pause timeline", comment: "VoiceOver label of the button that stops the timeline sweep")
        static let jumpToEraHint = LocalizedStringResource("timeline.jumpToEra.hint", defaultValue: "Opens a list of eras to jump to.", comment: "VoiceOver hint of the timeline subtitle, which opens the era menu")
        static let jumpToEra = LocalizedStringResource("timeline.jumpToEra", defaultValue: "Jump to Era", comment: "Title of the menu listing broad periods (Neolithic, Bronze Age…) to move the timeline to")

        /// Big readout and VoiceOver value: "Today", "3000 BCE", "500 CE". Year 0 on the ruler reads as 1 CE.
        static func year(_ year: Int?) -> LocalizedStringResource {
            guard let year else { return today }
            if year < 0 {
                return LocalizedStringResource(
                    "timeline.year.bce",
                    defaultValue: "\(-year, format: .number.grouping(.never)) BCE",
                    comment: "A year before the common era, e.g. '3000 BCE'"
                )
            }
            return LocalizedStringResource(
                "timeline.year.ce",
                defaultValue: "\(max(year, 1), format: .number.grouping(.never)) CE",
                comment: "A year of the common era, e.g. '500 CE'"
            )
        }

        /// Era label shown beside the big year number: "BCE" before year 1, "CE" from it.
        static func era(_ year: Int) -> LocalizedStringResource {
            if year < 0 {
                return LocalizedStringResource("timeline.era.bce", defaultValue: "BCE", comment: "Short era label next to the big timeline year number, years before the common era")
            }
            return LocalizedStringResource("timeline.era.ce", defaultValue: "CE", comment: "Short era label next to the big timeline year number, years of the common era")
        }

        /// First ruler label, e.g. "10,000 BCE".
        static func rulerStart(_ yearBCE: Int) -> LocalizedStringResource {
            LocalizedStringResource(
                "timeline.ruler.startBCE",
                defaultValue: "\(yearBCE, format: .number) BCE",
                comment: "Ruler label at the left end, e.g. '10,000 BCE'"
            )
        }

        static func placeCount(_ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.placeCount", defaultValue: "\(count) places", comment: "Part of the timeline subtitle: number of sites on the map, e.g. '3 places'")
        }

        static func historySpan(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.historySpan", defaultValue: "\(years) years of history", comment: "Part of the timeline subtitle: years from the oldest site to today, e.g. '11,500 years of history'")
        }

        static func standing(_ count: Int, of total: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.standing", defaultValue: "\(count) of \(total) places standing", comment: "Timeline subtitle while scrubbing: how many sites existed at the selected year, e.g. '2 of 3 places standing'")
        }

        static func inYears(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.pin.inYears", defaultValue: "in \(years) years", comment: "Caption under a ghost map pin: the site will be built this many years after the selected year")
        }

        static func abandoned(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.pin.abandoned", defaultValue: "abandoned \(years) yrs ago", comment: "Caption under a map pin: the site had been abandoned this many years before the selected year. yrs = years")
        }

        /// Header of the "Meanwhile" line, e.g. "Meanwhile · 3100 BCE".
        static func meanwhile(_ year: String) -> LocalizedStringResource {
            LocalizedStringResource("timeline.meanwhile", defaultValue: "Meanwhile · \(year)", comment: "Header above a world-history line on the timeline. The argument is a year, e.g. '3100 BCE'")
        }

        /// VoiceOver announcement while the timeline plays, e.g. "3000 BCE: Stonehenge, Newgrange".
        static func builtAnnouncement(year: String, names: String) -> LocalizedStringResource {
            LocalizedStringResource("timeline.builtAnnouncement", defaultValue: "\(year): \(names)", comment: "VoiceOver announcement while the timeline plays: year, then the sites built at that point, e.g. '3000 BCE: Stonehenge, Newgrange'")
        }

        static func yearsOld(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.pin.yearsOld", defaultValue: "\(years) yrs old", comment: "Caption under a map pin: age of the site at the selected year. yrs = years")
        }
    }
}
