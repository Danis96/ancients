//
//  HistoryEventTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct HistoryEventTests {
    private let events = HardcodedHistoryEventService.events

    @Test func hardcodedEventsAreSortedUniqueAndOnTheRuler() {
        let years = events.map(\.year)
        #expect(years == years.sorted())
        #expect(Set(events.map(\.id)).count == events.count)
        for event in events {
            #expect(event.year >= DeepTimeScale.start && event.year <= 2_026, "\(event.id) is off the ruler")
        }
    }

    @Test func nearestPicksClosestEvent() {
        #expect(HistoryEvent.nearest(to: -3_000, in: events)?.id == "egypt")
        #expect(HistoryEvent.nearest(to: 2_000, in: events)?.id == "moon")
        #expect(HistoryEvent.nearest(to: 1_500, in: events)?.id == "columbus")
    }

    @Test func nearestIsNilTodayOrWhenNothingIsClose() {
        #expect(HistoryEvent.nearest(to: nil, in: events) == nil)
        #expect(HistoryEvent.nearest(to: -10_000, in: events) == nil)
        #expect(HistoryEvent.nearest(to: -3_000, in: []) == nil)
    }

    @Test func tieGoesToTheEarlierEvent() {
        let early = HistoryEvent(id: "early", year: -100, text: L10n.History.caesar)
        let late = HistoryEvent(id: "late", year: 100, text: L10n.History.pompeii)
        #expect(HistoryEvent.nearest(to: 0, in: [late, early])?.id == "early")
    }

    @Test func windowEdgeIsInclusive() {
        let event = HistoryEvent(id: "edge", year: -250, text: L10n.History.caesar)
        #expect(HistoryEvent.nearest(to: 0, in: [event])?.id == "edge")
        #expect(HistoryEvent.nearest(to: 1, in: [event]) == nil)
    }
}
