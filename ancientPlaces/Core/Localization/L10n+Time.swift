//
//  L10n+Time.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    /// Timeline jump targets in the Moments menu.
    enum Moments {
        static let menu = LocalizedStringResource("moments.menu", defaultValue: "Moments", comment: "Capsule menu under the timeline listing famous moments to jump to")
        static let header = LocalizedStringResource("moments.header", defaultValue: "Jump to Moment", comment: "Title of the menu listing famous moments the timeline can jump to")
        static let hint = LocalizedStringResource("moments.hint", defaultValue: "Opens famous moments to jump the timeline to.", comment: "VoiceOver hint of the Moments menu")
        static let gobekliTepe = LocalizedStringResource("moments.gobekliTepe", defaultValue: "Göbekli Tepe raised", comment: "Timeline moment, c. 9500 BCE: the stone pillars of Göbekli Tepe are put up")
        static let farming = LocalizedStringResource("moments.farming", defaultValue: "First farms", comment: "Timeline moment, c. 9000 BCE: farming begins")
        static let writing = LocalizedStringResource("moments.writing", defaultValue: "Writing invented", comment: "Timeline moment, c. 3200 BCE: writing appears in Sumer and Egypt")
        static let stonehenge = LocalizedStringResource("moments.stonehenge", defaultValue: "Stonehenge begun", comment: "Timeline moment, c. 3000 BCE: the first phase of Stonehenge")
        static let greatPyramid = LocalizedStringResource("moments.greatPyramid", defaultValue: "Great Pyramid built", comment: "Timeline moment, c. 2560 BCE: the Great Pyramid of Giza is finished")
        static let bronzeCollapse = LocalizedStringResource("moments.bronzeCollapse", defaultValue: "Bronze Age collapse", comment: "Timeline moment, c. 1177 BCE: many Bronze Age kingdoms fall")
        static let romeFounded = LocalizedStringResource("moments.romeFounded", defaultValue: "Rome founded", comment: "Timeline moment, 753 BCE: legendary founding of Rome")
        static let romeFalls = LocalizedStringResource("moments.romeFalls", defaultValue: "Rome falls", comment: "Timeline moment, 476 CE: the Western Roman Empire falls")
        static let machuPicchu = LocalizedStringResource("moments.machuPicchu", defaultValue: "Machu Picchu built", comment: "Timeline moment, c. 1450 CE: the Inca build Machu Picchu")
        static let columbus = LocalizedStringResource("moments.columbus", defaultValue: "Columbus reaches the Americas", comment: "Timeline moment, 1492 CE")
    }

    /// Pin captions for the new phases.
    enum PinLife {
        static let peak = LocalizedStringResource("timeline.pin.peak", defaultValue: "at its height", comment: "Caption under a map pin: the site was at its peak at the selected year")

        static func rediscovered(_ year: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.pin.rediscovered", defaultValue: "rediscovered \(year, format: .number.grouping(.never))", comment: "Caption under a map pin: the lost site was found again in this year, e.g. 'rediscovered 1911'")
        }
    }

    /// The place card's "Life Story" card.
    enum Life {
        static let title = LocalizedStringResource("life.title", defaultValue: "Life Story", comment: "Section title of the card showing when a site was built, at its height, abandoned and rediscovered")
        static let built = LocalizedStringResource("life.built", defaultValue: "Built", comment: "Life story row: approximate construction date")
        static let peak = LocalizedStringResource("life.peak", defaultValue: "At Its Height", comment: "Life story row: years when the site was at its peak")
        static let abandoned = LocalizedStringResource("life.abandoned", defaultValue: "Abandoned", comment: "Life story row: approximate year the site fell out of use")
        static let rediscovered = LocalizedStringResource("life.rediscovered", defaultValue: "Rediscovered", comment: "Life story row: year the lost site was found again")
        static let stillStanding = LocalizedStringResource("life.stillStanding", defaultValue: "Still Standing", comment: "Life story row when the site was never abandoned")
        static let today = LocalizedStringResource("life.today", defaultValue: "Today", comment: "Life story row value: the site is still in use or visited today")

        /// Exact modern year without "CE", e.g. "1911".
        static func modernYear(_ year: Int) -> LocalizedStringResource {
            LocalizedStringResource("life.year.modern", defaultValue: "\(year, format: .number.grouping(.never))", comment: "A modern year on its own, e.g. '1911'")
        }

        /// Approximate span: "c. 2500–1600 BCE", "c. 100 BCE – 550 CE" or "c. 350–550 CE".
        static func yearRange(_ range: ClosedRange<Int>) -> LocalizedStringResource {
            let from = range.lowerBound
            let to = range.upperBound
            if to < 0 {
                return LocalizedStringResource("life.range.bce", defaultValue: "c. \(-from, format: .number.grouping(.never))–\(-to, format: .number.grouping(.never)) BCE", comment: "Approximate span of years, both before the common era, e.g. 'c. 2500–1600 BCE'")
            }
            if from < 0 {
                return LocalizedStringResource("life.range.mixed", defaultValue: "c. \(-from, format: .number.grouping(.never)) BCE – \(max(to, 1), format: .number.grouping(.never)) CE", comment: "Approximate span of years from before to after the start of the common era, e.g. 'c. 100 BCE – 550 CE'")
            }
            return LocalizedStringResource("life.range.ce", defaultValue: "c. \(max(from, 1), format: .number.grouping(.never))–\(to, format: .number.grouping(.never)) CE", comment: "Approximate span of years in the common era, e.g. 'c. 350–550 CE'")
        }
    }

    /// The "Compare Sites" sheet.
    enum SiteCompare {
        static let title = LocalizedStringResource("siteCompare.title", defaultValue: "Compare Sites", comment: "Title of the sheet comparing the ages of two sites")
        static let button = LocalizedStringResource("siteCompare.button", defaultValue: "Compare", comment: "Accessibility label of the place card button that opens Compare Sites")
        static let first = LocalizedStringResource("siteCompare.first", defaultValue: "First site", comment: "VoiceOver label of the first site picker in Compare Sites")
        static let second = LocalizedStringResource("siteCompare.second", defaultValue: "Second site", comment: "VoiceOver label of the second site picker in Compare Sites")
        static let choose = LocalizedStringResource("siteCompare.choose", defaultValue: "Choose a Site", comment: "Picker placeholder in Compare Sites before a site is chosen")
        static let chooseMessage = LocalizedStringResource("siteCompare.choose.message", defaultValue: "Pick a second site to see which is older.", comment: "Empty state in Compare Sites while only one site is chosen")
        static let swap = LocalizedStringResource("siteCompare.swap", defaultValue: "Swap sites", comment: "VoiceOver label of the button that swaps the two compared sites")

        static func compareWith(_ name: String) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.compareWith", defaultValue: "Compare with \(name)", comment: "Context menu item on an 'Other Places' row: compare this site with that one")
        }

        static func older(_ older: String, _ younger: String, years: Int) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.headline.older", defaultValue: "\(older) is \(years) years older than \(younger).", comment: "Compare Sites headline, e.g. 'Göbekli Tepe is 6,500 years older than Stonehenge.'")
        }

        static func sameTime(_ first: String, _ second: String) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.headline.same", defaultValue: "\(first) and \(second) were built around the same time.", comment: "Compare Sites headline when both sites were built within about a century")
        }

        static func atBuildStanding(younger: String, older: String, age: Int) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.atBuild.standing", defaultValue: "When \(younger) was built, \(older) was already \(age) years old.", comment: "Compare Sites line: age of the older site when the younger one was built")
        }

        static func atBuildAbandoned(younger: String, older: String, years: Int) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.atBuild.abandoned", defaultValue: "When \(younger) was built, \(older) had been abandoned for \(years) years.", comment: "Compare Sites line: the older site was already abandoned when the younger one was built")
        }

        static func together(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.overlap.together", defaultValue: "They stood side by side for \(years) years.", comment: "Compare Sites line: how long both sites existed at the same time")
        }

        static func stillTogether(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.overlap.stillTogether", defaultValue: "Both still stand today, side by side for \(years) years.", comment: "Compare Sites line: both sites still exist, and have existed together this long")
        }

        static func never(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("siteCompare.overlap.never", defaultValue: "They never stood at the same time: \(years) years lie between them.", comment: "Compare Sites line: the older site was abandoned before the younger one was built")
        }
    }

    /// The split-map "Compare Years" screen.
    enum YearCompare {
        static let title = LocalizedStringResource("yearCompare.title", defaultValue: "Compare Years", comment: "Map menu item and screen title: split map showing two different years side by side")
        static let leftSide = LocalizedStringResource("yearCompare.left", defaultValue: "Left side", comment: "VoiceOver label of the year control for the left half of the split map")
        static let rightSide = LocalizedStringResource("yearCompare.right", defaultValue: "Right side", comment: "VoiceOver label of the year control for the right half of the split map")
        static let earlier = LocalizedStringResource("yearCompare.earlier", defaultValue: "500 years earlier", comment: "VoiceOver label of the button that moves one side of the split map 500 years back")
        static let later = LocalizedStringResource("yearCompare.later", defaultValue: "500 years later", comment: "VoiceOver label of the button that moves one side of the split map 500 years forward")
        static let swap = LocalizedStringResource("yearCompare.swap", defaultValue: "Swap years", comment: "VoiceOver label of the button that swaps the two years of the split map")
        static let divider = LocalizedStringResource("yearCompare.divider", defaultValue: "Divider", comment: "VoiceOver label of the draggable line between the two halves of the split map")
        static let dividerHint = LocalizedStringResource("yearCompare.divider.hint", defaultValue: "Swipe up or down to move the line.", comment: "VoiceOver hint of the split map divider")
    }
}
