//
//  HistoryEventService.swift
//  ancientPlaces
//

import Foundation

protocol HistoryEventService: Sendable {
    /// Events sorted by year, oldest first.
    func fetchEvents() async throws -> [HistoryEvent]
    /// Jump targets for the timeline's Moments menu, oldest first.
    func fetchMoments() async throws -> [TimelineMoment]
}

/// Built-in events. Prehistoric years are approximate.
struct HardcodedHistoryEventService: HistoryEventService {
    func fetchEvents() async throws -> [HistoryEvent] {
        Self.events
    }

    func fetchMoments() async throws -> [TimelineMoment] {
        Self.moments
    }

    static let moments: [TimelineMoment] = [
        TimelineMoment(id: "gobekliTepe", year: -9_500, title: L10n.Moments.gobekliTepe),
        TimelineMoment(id: "farming", year: -9_000, title: L10n.Moments.farming),
        TimelineMoment(id: "writing", year: -3_200, title: L10n.Moments.writing),
        TimelineMoment(id: "stonehenge", year: -3_000, title: L10n.Moments.stonehenge),
        TimelineMoment(id: "greatPyramid", year: -2_560, title: L10n.Moments.greatPyramid),
        TimelineMoment(id: "bronzeCollapse", year: -1_177, title: L10n.Moments.bronzeCollapse),
        TimelineMoment(id: "romeFounded", year: -753, title: L10n.Moments.romeFounded),
        TimelineMoment(id: "romeFalls", year: 476, title: L10n.Moments.romeFalls),
        TimelineMoment(id: "machuPicchu", year: 1_450, title: L10n.Moments.machuPicchu),
        TimelineMoment(id: "columbus", year: 1_492, title: L10n.Moments.columbus)
    ]

    static let events: [HistoryEvent] = [
        HistoryEvent(id: "iceAgeEnds", year: -9_700, text: L10n.History.iceAgeEnds),
        HistoryEvent(id: "farming", year: -9_000, text: L10n.History.farming),
        HistoryEvent(id: "cattle", year: -8_500, text: L10n.History.cattle),
        HistoryEvent(id: "catalhoyuk", year: -7_400, text: L10n.History.catalhoyuk),
        HistoryEvent(id: "rice", year: -7_000, text: L10n.History.rice),
        HistoryEvent(id: "doggerland", year: -6_500, text: L10n.History.doggerland),
        HistoryEvent(id: "farmingEurope", year: -6_000, text: L10n.History.farmingEurope),
        HistoryEvent(id: "copper", year: -5_000, text: L10n.History.copper),
        HistoryEvent(id: "wheel", year: -3_500, text: L10n.History.wheel),
        HistoryEvent(id: "writing", year: -3_200, text: L10n.History.writing),
        HistoryEvent(id: "egypt", year: -3_100, text: L10n.History.egypt),
        HistoryEvent(id: "akkad", year: -2_334, text: L10n.History.akkad),
        HistoryEvent(id: "hammurabi", year: -1_754, text: L10n.History.hammurabi),
        HistoryEvent(id: "thera", year: -1_600, text: L10n.History.thera),
        HistoryEvent(id: "tutankhamun", year: -1_332, text: L10n.History.tutankhamun),
        HistoryEvent(id: "oracleBones", year: -1_250, text: L10n.History.oracleBones),
        HistoryEvent(id: "bronzeCollapse", year: -1_200, text: L10n.History.bronzeCollapse),
        HistoryEvent(id: "alphabet", year: -1_050, text: L10n.History.alphabet),
        HistoryEvent(id: "olympics", year: -776, text: L10n.History.olympics),
        HistoryEvent(id: "rome", year: -753, text: L10n.History.rome),
        HistoryEvent(id: "confucius", year: -500, text: L10n.History.confucius),
        HistoryEvent(id: "parthenon", year: -438, text: L10n.History.parthenon),
        HistoryEvent(id: "qin", year: -221, text: L10n.History.qin),
        HistoryEvent(id: "caesar", year: -44, text: L10n.History.caesar),
        HistoryEvent(id: "pompeii", year: 79, text: L10n.History.pompeii),
        HistoryEvent(id: "romeFalls", year: 476, text: L10n.History.romeFalls),
        HistoryEvent(id: "norse", year: 1_000, text: L10n.History.norse),
        HistoryEvent(id: "blackDeath", year: 1_347, text: L10n.History.blackDeath),
        HistoryEvent(id: "printing", year: 1_440, text: L10n.History.printing),
        HistoryEvent(id: "columbus", year: 1_492, text: L10n.History.columbus),
        HistoryEvent(id: "moon", year: 1_969, text: L10n.History.moon)
    ]
}
