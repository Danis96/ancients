//
//  L10n+Religion.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    enum Religion {
        static let learnMore = LocalizedStringResource("religion.learnMore", defaultValue: "Gods, rituals and evidence", comment: "Row at the bottom of the religion card in a people sheet that opens the religion sheet")
        static let learnMoreHint = LocalizedStringResource("religion.learnMore.hint", defaultValue: "Opens details about this religion", comment: "VoiceOver hint of the religion card in a people sheet")
        static let back = LocalizedStringResource("religion.back", defaultValue: "Back", comment: "Accessibility label of the button that returns from a religion sheet to the people sheet")
        static let errorTitle = LocalizedStringResource("religion.error.title", defaultValue: "Couldn't load this religion", comment: "Title of the error state in the religion detail sheet")

        static let overview = LocalizedStringResource("religion.overview", defaultValue: "Overview", comment: "Section title above the overview paragraph of a religion")
        static let howWeKnow = LocalizedStringResource("religion.howWeKnow", defaultValue: "How We Know", comment: "Section title above the card that explains the kind of evidence for a religion")
        static let figures = LocalizedStringResource("religion.figures", defaultValue: "Gods and Sacred Figures", comment: "Section title above the grid of gods, sacred figures and symbols of a religion")
        static let practices = LocalizedStringResource("religion.practices", defaultValue: "Rituals and Practices", comment: "Section title above the list of rituals of a religion")
        static let afterlife = LocalizedStringResource("religion.afterlife", defaultValue: "Death and the Afterlife", comment: "Section title above the paragraph about beliefs on death of a religion")
        static let established = LocalizedStringResource("religion.established", defaultValue: "What the Evidence Shows", comment: "Heading above the list of firmly established facts about a religion")
        static let debated = LocalizedStringResource("religion.debated", defaultValue: "Still Debated", comment: "Heading above the list of open scholarly questions about a religion")
        static let sacredPlaces = LocalizedStringResource("religion.sacredPlaces", defaultValue: "Sacred Places", comment: "Section title above the list of places linked to a religion")

        static let evidenceTexts = LocalizedStringResource("religion.evidence.texts", defaultValue: "Written texts", comment: "Kind of evidence: the believers left readable writing")
        static let evidenceUndeciphered = LocalizedStringResource("religion.evidence.undeciphered", defaultValue: "Undeciphered script", comment: "Kind of evidence: the believers wrote, but the script can't be read yet")
        static let evidenceArchaeology = LocalizedStringResource("religion.evidence.archaeology", defaultValue: "Archaeology only", comment: "Kind of evidence: no writing, only monuments, burials and objects")
    }
}
