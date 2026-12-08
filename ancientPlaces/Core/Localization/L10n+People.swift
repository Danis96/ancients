//
//  L10n+People.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    enum People {
        static let sectionTitle = LocalizedStringResource("people.section.title", defaultValue: "Peoples", comment: "Section title above the peoples who lived at a place")
        static let religion = LocalizedStringResource("people.religion", defaultValue: "Religion", comment: "Section title above the religion of a people")
        static let about = LocalizedStringResource("people.about", defaultValue: "About", comment: "Section title above the summary of a people")
        static let period = LocalizedStringResource("people.period", defaultValue: "Period", comment: "Label of the time span of a people")
        static let region = LocalizedStringResource("people.region", defaultValue: "Region", comment: "Label of the region of a people")
        static let back = LocalizedStringResource("people.back", defaultValue: "Back", comment: "Accessibility label of the button that returns from a people sheet to the place card")
        static let errorTitle = LocalizedStringResource("people.error.title", defaultValue: "Couldn't load this people", comment: "Title of the error state in the people detail sheet")
    }
}
