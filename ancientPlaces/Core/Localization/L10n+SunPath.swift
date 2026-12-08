//
//  L10n+SunPath.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    /// "Sun Path": where the sun rose and set at a site, in any year.
    enum SunPath {
        static let title = LocalizedStringResource("sunPath.title", defaultValue: "Sun Path", comment: "Screen and section title: where the sun rises, moves and sets at an ancient site in a chosen year")
        static let back = LocalizedStringResource("sunPath.back", defaultValue: "Back", comment: "Accessibility label of the button that returns from the Sun Path sheet to the place card")
        static let rowPlain = LocalizedStringResource("sunPath.row.plain", defaultValue: "See where the sun rose and set here, in any year.", comment: "Place card row that opens Sun Path, for a site without a known sun alignment")
        static let footnote = LocalizedStringResource("sunPath.footnote", defaultValue: "Times are local solar time. Directions assume a flat horizon, except along the monument's sightline. The sky before 8000 BCE is approximate.", comment: "Small print under the Sun Path readout")

        static func rowAligned(_ sightline: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.row.aligned", defaultValue: "Built to line up with the \(sightline).", comment: "Place card row that opens Sun Path. The argument is a sightline, e.g. 'June solstice sunrise'")
        }

        // MARK: Seasons

        static let season = LocalizedStringResource("sunPath.season", defaultValue: "Season", comment: "Label of the picker for equinoxes and solstices")

        static func eventShort(_ event: SolarEvent) -> LocalizedStringResource {
            switch event {
            case .marchEquinox: LocalizedStringResource("sunPath.event.march.short", defaultValue: "Mar", comment: "Short segmented-control label for the March equinox (abbreviated month)")
            case .juneSolstice: LocalizedStringResource("sunPath.event.june.short", defaultValue: "Jun", comment: "Short segmented-control label for the June solstice (abbreviated month)")
            case .septemberEquinox: LocalizedStringResource("sunPath.event.september.short", defaultValue: "Sep", comment: "Short segmented-control label for the September equinox (abbreviated month)")
            case .decemberSolstice: LocalizedStringResource("sunPath.event.december.short", defaultValue: "Dec", comment: "Short segmented-control label for the December solstice (abbreviated month)")
            }
        }

        static func event(_ event: SolarEvent) -> LocalizedStringResource {
            switch event {
            case .marchEquinox: LocalizedStringResource("sunPath.event.march", defaultValue: "March equinox", comment: "Name of the March equinox")
            case .juneSolstice: LocalizedStringResource("sunPath.event.june", defaultValue: "June solstice", comment: "Name of the June solstice")
            case .septemberEquinox: LocalizedStringResource("sunPath.event.september", defaultValue: "September equinox", comment: "Name of the September equinox")
            case .decemberSolstice: LocalizedStringResource("sunPath.event.december", defaultValue: "December solstice", comment: "Name of the December solstice")
            }
        }

        /// "June solstice sunrise". One key per case so each language can word it freely.
        static func sightline(_ event: SolarEvent, isRising: Bool) -> LocalizedStringResource {
            switch (event, isRising) {
            case (.marchEquinox, true): LocalizedStringResource("sunPath.sightline.march.rise", defaultValue: "March equinox sunrise", comment: "Sun sightline name")
            case (.marchEquinox, false): LocalizedStringResource("sunPath.sightline.march.set", defaultValue: "March equinox sunset", comment: "Sun sightline name")
            case (.juneSolstice, true): LocalizedStringResource("sunPath.sightline.june.rise", defaultValue: "June solstice sunrise", comment: "Sun sightline name")
            case (.juneSolstice, false): LocalizedStringResource("sunPath.sightline.june.set", defaultValue: "June solstice sunset", comment: "Sun sightline name")
            case (.septemberEquinox, true): LocalizedStringResource("sunPath.sightline.september.rise", defaultValue: "September equinox sunrise", comment: "Sun sightline name")
            case (.septemberEquinox, false): LocalizedStringResource("sunPath.sightline.september.set", defaultValue: "September equinox sunset", comment: "Sun sightline name")
            case (.decemberSolstice, true): LocalizedStringResource("sunPath.sightline.december.rise", defaultValue: "December solstice sunrise", comment: "Sun sightline name")
            case (.decemberSolstice, false): LocalizedStringResource("sunPath.sightline.december.set", defaultValue: "December solstice sunset", comment: "Sun sightline name")
            }
        }

        // MARK: Controls

        static let built = LocalizedStringResource("sunPath.year.built", defaultValue: "Built", comment: "Button that sets the Sun Path year to the year the site was built")
        static let today = LocalizedStringResource("sunPath.year.today", defaultValue: "Today", comment: "Button that sets the Sun Path year to the current year")
        static let year = LocalizedStringResource("sunPath.year", defaultValue: "Year", comment: "Accessibility label of the Sun Path year stepper")
        static let play = LocalizedStringResource("sunPath.play", defaultValue: "Play Day", comment: "Button that animates the sun from sunrise to sunset")
        static let pause = LocalizedStringResource("sunPath.pause", defaultValue: "Pause", comment: "Button that pauses the sun animation")

        // MARK: Readout

        static let solarTime = LocalizedStringResource("sunPath.readout.time", defaultValue: "Solar time", comment: "Readout label: local solar time (noon = sun highest)")
        static let altitude = LocalizedStringResource("sunPath.readout.altitude", defaultValue: "Sun height", comment: "Readout label: how high the sun is above the horizon, in degrees")
        static let direction = LocalizedStringResource("sunPath.readout.direction", defaultValue: "Direction", comment: "Readout label: compass bearing of the sun")
        static let belowHorizon = LocalizedStringResource("sunPath.readout.belowHorizon", defaultValue: "Below horizon", comment: "Readout value when the sun has set")
        static let noAlignment = LocalizedStringResource("sunPath.readout.noAlignment", defaultValue: "No known sun alignment here. The lines show where the sun rises and sets.", comment: "Readout for a site without a known sun sightline")
        static let polarDay = LocalizedStringResource("sunPath.polarDay", defaultValue: "The sun does not set on this day.", comment: "Shown instead of sunrise and sunset during the midnight sun")
        static let polarNight = LocalizedStringResource("sunPath.polarNight", defaultValue: "The sun does not rise on this day.", comment: "Shown instead of sunrise and sunset during the polar night")
        static let show = LocalizedStringResource("sunPath.readout.show", defaultValue: "Show", comment: "Button that switches the season to the one the monument is aligned with")
        static let onAxis = LocalizedStringResource("sunPath.readout.onAxis", defaultValue: "Right on the axis", comment: "Readout when the sun lines up with the monument's axis within a quarter of a degree")

        static func fromAxis(_ degrees: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.readout.fromAxis", defaultValue: "\(degrees) from the monument's axis", comment: "Readout: angle between the sun and the monument's axis, e.g. '0.6° from the monument's axis'")
        }

        static func alignedElsewhere(_ sightline: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.readout.alignedElsewhere", defaultValue: "The axis lines up with the \(sightline).", comment: "Readout when another season is selected than the one the monument is aligned with. The argument is a sightline, e.g. 'June solstice sunrise'")
        }

        static func directionValue(_ degrees: String, _ compass: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.readout.directionValue", defaultValue: "\(degrees) \(compass)", comment: "Compass bearing and compass point, e.g. '214° SW'")
        }

        static func compass(_ index: Int) -> LocalizedStringResource {
            switch index {
            case 1: LocalizedStringResource("sunPath.compass.ne", defaultValue: "NE", comment: "Compass point abbreviation: north-east")
            case 2: LocalizedStringResource("sunPath.compass.e", defaultValue: "E", comment: "Compass point abbreviation: east")
            case 3: LocalizedStringResource("sunPath.compass.se", defaultValue: "SE", comment: "Compass point abbreviation: south-east")
            case 4: LocalizedStringResource("sunPath.compass.s", defaultValue: "S", comment: "Compass point abbreviation: south")
            case 5: LocalizedStringResource("sunPath.compass.sw", defaultValue: "SW", comment: "Compass point abbreviation: south-west")
            case 6: LocalizedStringResource("sunPath.compass.w", defaultValue: "W", comment: "Compass point abbreviation: west")
            case 7: LocalizedStringResource("sunPath.compass.nw", defaultValue: "NW", comment: "Compass point abbreviation: north-west")
            default: LocalizedStringResource("sunPath.compass.n", defaultValue: "N", comment: "Compass point abbreviation: north")
            }
        }

        // MARK: Then and today

        static let compareToday = LocalizedStringResource("sunPath.compareToday", defaultValue: "Compare with Today", comment: "Toggle button that shows today's sun next to the chosen year's")
        static let horizon = LocalizedStringResource("sunPath.horizon.title", defaultValue: "Horizon", comment: "Title of the card that zooms in on the horizon around the sunrise or sunset point")
        static let noShift = LocalizedStringResource("sunPath.shift.none", defaultValue: "The sun rises and sets in almost the same place as today.", comment: "Shown when the sunrise point has barely moved between the chosen year and today")

        /// "Since 3200 BCE, the sunrise point has moved 1.4° north." One key per case so word order can differ.
        static func shift(_ degrees: String, since year: String, isRising: Bool, north: Bool) -> LocalizedStringResource {
            switch (isRising, north) {
            case (true, true): LocalizedStringResource("sunPath.shift.rise.north", defaultValue: "Since \(year), the sunrise point has moved \(degrees) north.", comment: "How far the sunrise point moved along the horizon between a past year and today, e.g. 'Since 3200 BCE, the sunrise point has moved 1.4° north.'")
            case (true, false): LocalizedStringResource("sunPath.shift.rise.south", defaultValue: "Since \(year), the sunrise point has moved \(degrees) south.", comment: "How far the sunrise point moved along the horizon between a past year and today, e.g. 'Since 3200 BCE, the sunrise point has moved 1.4° south.'")
            case (false, true): LocalizedStringResource("sunPath.shift.set.north", defaultValue: "Since \(year), the sunset point has moved \(degrees) north.", comment: "How far the sunset point moved along the horizon between a past year and today, e.g. 'Since 3000 BCE, the sunset point has moved 0.9° north.'")
            case (false, false): LocalizedStringResource("sunPath.shift.set.south", defaultValue: "Since \(year), the sunset point has moved \(degrees) south.", comment: "How far the sunset point moved along the horizon between a past year and today, e.g. 'Since 3000 BCE, the sunset point has moved 0.9° south.'")
            }
        }

        static func thenToday(then: String, today: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.shift.offsets", defaultValue: "From the axis: \(then) then, \(today) today", comment: "Angle between the sun and the monument's axis in the chosen year and today, e.g. 'From the axis: 0.1° then, 1.4° today'")
        }

        static func rulerAxis(_ degrees: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.ruler.axis", defaultValue: "axis \(degrees)", comment: "VoiceOver part of the horizon card: bearing of the monument's axis, e.g. 'axis 137.7°'")
        }

        static func rulerSun(_ label: String, _ degrees: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.ruler.sun", defaultValue: "\(label) \(degrees)", comment: "VoiceOver part of the horizon card: a year (or 'Today') and the sun's bearing, e.g. '3200 BCE 137.8°'")
        }

        // MARK: Map legend and accessibility

        static let legendSunrise = LocalizedStringResource("sunPath.legend.sunrise", defaultValue: "Sunrise", comment: "Map legend: line towards sunrise")
        static let legendSunset = LocalizedStringResource("sunPath.legend.sunset", defaultValue: "Sunset", comment: "Map legend: line towards sunset")
        static let legendAxis = LocalizedStringResource("sunPath.legend.axis", defaultValue: "Axis", comment: "Map legend: dashed line along the monument's axis")
        static let timeOfDay = LocalizedStringResource("sunPath.arc.label", defaultValue: "Time of day", comment: "VoiceOver label of the sun arc you drag to change the time")
        static let aligned = LocalizedStringResource("sunPath.announcement.aligned", defaultValue: "The sun lines up with the monument's axis.", comment: "VoiceOver announcement when the sun reaches the monument's sightline")

        static func arcValue(time: String, altitude: String, direction: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.arc.value", defaultValue: "\(time) solar time, sun \(altitude) high, \(direction)", comment: "VoiceOver value of the sun arc, e.g. '14:20 solar time, sun 32° high, 214° SW'")
        }

        static func arcValueBelow(time: String) -> LocalizedStringResource {
            LocalizedStringResource("sunPath.arc.valueBelow", defaultValue: "\(time) solar time, sun below the horizon", comment: "VoiceOver value of the sun arc at night, e.g. '23:10 solar time, sun below the horizon'")
        }
    }
}
