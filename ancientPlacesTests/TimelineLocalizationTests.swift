//
//  TimelineLocalizationTests.swift
//  ancientPlacesTests
//

import Foundation
import Testing
@testable import ancientPlaces

/// English plural variations and year formats resolve from the String Catalog.
struct TimelineLocalizationTests {
    private let english = Locale(identifier: "en_US")

    private func text(_ resource: LocalizedStringResource) -> String {
        var resource = resource
        resource.locale = english
        return String(localized: resource)
    }

    @Test func years() {
        #expect(text(L10n.Timeline.year(nil)) == "Today")
        #expect(text(L10n.Timeline.year(-3_000)) == "3000 BCE")
        #expect(text(L10n.Timeline.year(-10_000)) == "10000 BCE")
        #expect(text(L10n.Timeline.year(500)) == "500 CE")
        #expect(text(L10n.Timeline.year(0)) == "1 CE")
        #expect(text(L10n.Timeline.rulerStart(10_000)) == "10,000 BCE")
    }

    @Test func approxBuiltYear() {
        #expect(text(L10n.Common.approxYear(-9_500)) == "c. 9500 BCE")
        #expect(text(L10n.Common.approxYear(1_450)) == "c. 1450 CE")
        #expect(text(L10n.Common.approxYear(0)) == "c. 1 CE")
    }

    @Test func plurals() {
        #expect(text(L10n.Timeline.inYears(1)) == "in 1 year")
        #expect(text(L10n.Timeline.inYears(440)) == "in 440 years")
        #expect(text(L10n.Timeline.yearsOld(6_500)) == "6,500 yrs old")
        #expect(text(L10n.Timeline.placeCount(3)) == "3 places")
        #expect(text(L10n.Timeline.historySpan(11_500)) == "11,500 years of history")
        #expect(text(L10n.PlaceDetail.yearsLater(6_500)) == "6,500 yrs later")
    }

    @Test func standingUsesTotalForPlural() {
        #expect(text(L10n.Timeline.standing(2, of: 3)) == "2 of 3 places standing")
        #expect(text(L10n.Timeline.standing(1, of: 1)) == "1 of 1 place standing")
    }

    @Test func separatorAndCoordinates() {
        #expect(text(L10n.Common.separated("A", "B")) == "A · B")
        #expect(text(L10n.PlaceDetail.latitude(51.1789)) == "51.1789° N")
        #expect(text(L10n.PlaceDetail.longitude(-1.8262)) == "1.8262° W")
    }
}
