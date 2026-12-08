//
//  HardcodedPlacesAfricaOceania.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in Africa and Oceania.
extension HardcodedPlaceService {
    static let africaOceaniaPlaces: [Place] = [
        karnak, abusimbel, meroe, carthage, aksum, rapanui
    ]

    static let karnak = Place(
        id: "karnak",
        name: L10n.Places.Karnak.name,
        subtitle: L10n.Places.Karnak.subtitle,
        summary: L10n.Places.Karnak.summary,
        latitude: 25.7188,
        longitude: 32.6573,
        country: L10n.Places.Karnak.country,
        era: .bronzeAge,
        kind: .temple,
        // Earliest surviving work under Senusret I (from 1971 BCE).
        builtYear: -1971,
        facts: [
            PlaceFact(id: "columns", icon: "ruler", title: L10n.Places.Karnak.factColumnsTitle, value: L10n.Places.Karnak.factColumnsValue),
            PlaceFact(id: "span", icon: "hourglass", title: L10n.Places.Karnak.factSpanTitle, value: L10n.Places.Karnak.factSpanValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Karnak.factHeritageTitle, value: L10n.Places.Karnak.factHeritageValue)
        ],
        image: .asset(name: "place-karnak"),
        imageCredit: L10n.Places.Karnak.imageCredit,
        peopleIds: ["egyptians"],
        peakYears: -1550 ... -1070
    )

    static let abusimbel = Place(
        id: "abusimbel",
        name: L10n.Places.AbuSimbel.name,
        subtitle: L10n.Places.AbuSimbel.subtitle,
        summary: L10n.Places.AbuSimbel.summary,
        latitude: 22.3372,
        longitude: 31.6258,
        country: L10n.Places.AbuSimbel.country,
        era: .bronzeAge,
        kind: .temple,
        builtYear: -1264,
        facts: [
            PlaceFact(id: "statues", icon: "ruler", title: L10n.Places.AbuSimbel.factStatuesTitle, value: L10n.Places.AbuSimbel.factStatuesValue),
            PlaceFact(id: "sun", icon: "sun.max", title: L10n.Places.AbuSimbel.factSunTitle, value: L10n.Places.AbuSimbel.factSunValue),
            PlaceFact(id: "moved", icon: "arrow.up", title: L10n.Places.AbuSimbel.factMovedTitle, value: L10n.Places.AbuSimbel.factMovedValue)
        ],
        image: .asset(name: "place-abusimbel"),
        imageCredit: L10n.Places.AbuSimbel.imageCredit,
        peopleIds: ["egyptians"]
    )

    static let meroe = Place(
        id: "meroe",
        name: L10n.Places.Meroe.name,
        subtitle: L10n.Places.Meroe.subtitle,
        summary: L10n.Places.Meroe.summary,
        latitude: 16.9383,
        longitude: 33.7489,
        country: L10n.Places.Meroe.country,
        era: .classicalAntiquity,
        kind: .tomb,
        // Royal pyramids at Meroë from c. 300 BCE.
        builtYear: -300,
        // Royal burials end and Kush declines in the 4th century CE.
        abandonedYear: 350,
        facts: [
            PlaceFact(id: "pyramids", icon: "triangle", title: L10n.Places.Meroe.factPyramidsTitle, value: L10n.Places.Meroe.factPyramidsValue),
            PlaceFact(id: "script", icon: "scroll", title: L10n.Places.Meroe.factScriptTitle, value: L10n.Places.Meroe.factScriptValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Meroe.factHeritageTitle, value: L10n.Places.Meroe.factHeritageValue)
        ],
        image: .asset(name: "place-meroe"),
        imageCredit: L10n.Places.Meroe.imageCredit,
        peopleIds: ["kushites"]
    )

    static let carthage = Place(
        id: "carthage",
        name: L10n.Places.Carthage.name,
        subtitle: L10n.Places.Carthage.subtitle,
        summary: L10n.Places.Carthage.summary,
        latitude: 36.8528,
        longitude: 10.3233,
        country: L10n.Places.Carthage.country,
        era: .ironAge,
        kind: .city,
        // Traditional founding date.
        builtYear: -814,
        facts: [
            PlaceFact(id: "harbour", icon: "sailboat", title: L10n.Places.Carthage.factHarbourTitle, value: L10n.Places.Carthage.factHarbourValue),
            PlaceFact(id: "hannibal", icon: "shield", title: L10n.Places.Carthage.factHannibalTitle, value: L10n.Places.Carthage.factHannibalValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Carthage.factHeritageTitle, value: L10n.Places.Carthage.factHeritageValue)
        ],
        image: .asset(name: "place-carthage"),
        imageCredit: L10n.Places.Carthage.imageCredit,
        peopleIds: ["carthaginians"]
    )

    static let aksum = Place(
        id: "aksum",
        name: L10n.Places.Aksum.name,
        subtitle: L10n.Places.Aksum.subtitle,
        summary: L10n.Places.Aksum.summary,
        latitude: 14.1311,
        longitude: 38.7196,
        country: L10n.Places.Aksum.country,
        era: .classicalAntiquity,
        kind: .city,
        builtYear: 100,
        facts: [
            PlaceFact(id: "stela", icon: "ruler", title: L10n.Places.Aksum.factStelaTitle, value: L10n.Places.Aksum.factStelaValue),
            PlaceFact(id: "obelisk", icon: "airplane", title: L10n.Places.Aksum.factObeliskTitle, value: L10n.Places.Aksum.factObeliskValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Aksum.factHeritageTitle, value: L10n.Places.Aksum.factHeritageValue)
        ],
        image: .asset(name: "place-aksum"),
        imageCredit: L10n.Places.Aksum.imageCredit,
        peopleIds: ["aksumites"],
        peakYears: 300...600
    )

    static let rapanui = Place(
        id: "rapanui",
        name: L10n.Places.RapaNui.name,
        subtitle: L10n.Places.RapaNui.subtitle,
        summary: L10n.Places.RapaNui.summary,
        latitude: -27.1258,
        longitude: -109.2767,
        country: L10n.Places.RapaNui.country,
        era: .medieval,
        kind: .megalith,
        builtYear: 1250,
        facts: [
            PlaceFact(id: "moai", icon: "figure.stand", title: L10n.Places.RapaNui.factMoaiTitle, value: L10n.Places.RapaNui.factMoaiValue),
            PlaceFact(id: "quarry", icon: "hammer", title: L10n.Places.RapaNui.factQuarryTitle, value: L10n.Places.RapaNui.factQuarryValue),
            PlaceFact(id: "status", icon: "flag", title: L10n.Places.RapaNui.factStatusTitle, value: L10n.Places.RapaNui.factStatusValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.RapaNui.factHeritageTitle, value: L10n.Places.RapaNui.factHeritageValue)
        ],
        image: .asset(name: "place-rapanui"),
        imageCredit: L10n.Places.RapaNui.imageCredit,
        peopleIds: ["rapaNui"]
    )
}
