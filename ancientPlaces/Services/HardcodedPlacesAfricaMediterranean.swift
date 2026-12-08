//
//  HardcodedPlacesAfricaMediterranean.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in Africa, the Levant and the Mediterranean, added in the second batch.
extension HardcodedPlaceService {
    static let africaMediterraneanPlaces: [Place] = [
        greatzimbabwe, lalibela, leptismagna, palmyra, baalbek, troy, akrotiri, hypogeum
    ]

    static let greatzimbabwe = Place(
        id: "greatzimbabwe",
        name: L10n.Places.GreatZimbabwe.name,
        subtitle: L10n.Places.GreatZimbabwe.subtitle,
        summary: L10n.Places.GreatZimbabwe.summary,
        latitude: -20.2675,
        longitude: 30.9338,
        country: L10n.Places.GreatZimbabwe.country,
        era: .medieval,
        kind: .city,
        // UNESCO: built c. 1100-1450; capital abandoned c. 1450.
        builtYear: 1100,
        abandonedYear: 1450,
        facts: [
            PlaceFact(id: "enclosure", icon: "ruler", title: L10n.Places.GreatZimbabwe.factEnclosureTitle, value: L10n.Places.GreatZimbabwe.factEnclosureValue),
            PlaceFact(id: "trade", icon: "shippingbox", title: L10n.Places.GreatZimbabwe.factTradeTitle, value: L10n.Places.GreatZimbabwe.factTradeValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.GreatZimbabwe.factHeritageTitle, value: L10n.Places.GreatZimbabwe.factHeritageValue)
        ],
        image: .asset(name: "place-greatzimbabwe"),
        imageCredit: L10n.Places.GreatZimbabwe.imageCredit,
        peopleIds: ["greatZimbabweBuilders"],
        peakYears: 1250...1450
    )

    static let lalibela = Place(
        id: "lalibela",
        name: L10n.Places.Lalibela.name,
        subtitle: L10n.Places.Lalibela.subtitle,
        summary: L10n.Places.Lalibela.summary,
        latitude: 12.0317,
        longitude: 39.0410,
        country: L10n.Places.Lalibela.country,
        era: .medieval,
        kind: .temple,
        // Attributed to King Lalibela (reigned c. 1181-1221); some parts may be older.
        builtYear: 1200,
        facts: [
            PlaceFact(id: "churches", icon: "building.columns", title: L10n.Places.Lalibela.factChurchesTitle, value: L10n.Places.Lalibela.factChurchesValue),
            PlaceFact(id: "giyorgis", icon: "cross", title: L10n.Places.Lalibela.factGiyorgisTitle, value: L10n.Places.Lalibela.factGiyorgisValue),
            PlaceFact(id: "heritage", icon: "checkmark.seal", title: L10n.Places.Lalibela.factHeritageTitle, value: L10n.Places.Lalibela.factHeritageValue)
        ],
        image: .asset(name: "place-lalibela"),
        imageCredit: L10n.Places.Lalibela.imageCredit,
        peopleIds: ["zagwe"]
    )

    static let leptismagna = Place(
        id: "leptismagna",
        name: L10n.Places.LeptisMagna.name,
        subtitle: L10n.Places.LeptisMagna.subtitle,
        summary: L10n.Places.LeptisMagna.summary,
        latitude: 32.6383,
        longitude: 14.2906,
        country: L10n.Places.LeptisMagna.country,
        era: .classicalAntiquity,
        kind: .city,
        // UNESCO: founded as a Phoenician port in the 7th century BCE. Decline after the 7th-century Arab conquest is gradual, so no end year.
        builtYear: -650,
        facts: [
            PlaceFact(id: "emperor", icon: "crown", title: L10n.Places.LeptisMagna.factEmperorTitle, value: L10n.Places.LeptisMagna.factEmperorValue),
            PlaceFact(id: "theatre", icon: "theatermasks", title: L10n.Places.LeptisMagna.factTheatreTitle, value: L10n.Places.LeptisMagna.factTheatreValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.LeptisMagna.factHeritageTitle, value: L10n.Places.LeptisMagna.factHeritageValue)
        ],
        image: .asset(name: "place-leptismagna"),
        imageCredit: L10n.Places.LeptisMagna.imageCredit,
        peopleIds: ["carthaginians", "romans"],
        peakYears: 193...235
    )

    static let palmyra = Place(
        id: "palmyra",
        name: L10n.Places.Palmyra.name,
        subtitle: L10n.Places.Palmyra.subtitle,
        summary: L10n.Places.Palmyra.summary,
        latitude: 34.5513,
        longitude: 38.2690,
        country: L10n.Places.Palmyra.country,
        era: .classicalAntiquity,
        kind: .city,
        // The oasis town is much older; 32 CE is the dedication of the Temple of Bel, its oldest great monument.
        builtYear: 32,
        facts: [
            PlaceFact(id: "bel", icon: "building.columns", title: L10n.Places.Palmyra.factBelTitle, value: L10n.Places.Palmyra.factBelValue),
            PlaceFact(id: "queen", icon: "crown", title: L10n.Places.Palmyra.factQueenTitle, value: L10n.Places.Palmyra.factQueenValue),
            PlaceFact(id: "heritage", icon: "exclamationmark.triangle", title: L10n.Places.Palmyra.factHeritageTitle, value: L10n.Places.Palmyra.factHeritageValue)
        ],
        image: .asset(name: "place-palmyra"),
        imageCredit: L10n.Places.Palmyra.imageCredit,
        peopleIds: ["palmyrenes"],
        peakYears: 100...272
    )

    static let baalbek = Place(
        id: "baalbek",
        name: L10n.Places.Baalbek.name,
        subtitle: L10n.Places.Baalbek.subtitle,
        summary: L10n.Places.Baalbek.summary,
        latitude: 34.0069,
        longitude: 36.2039,
        country: L10n.Places.Baalbek.country,
        era: .classicalAntiquity,
        kind: .temple,
        // Temple of Jupiter begun in the late 1st century BCE, built until about 60 CE.
        builtYear: -30,
        facts: [
            PlaceFact(id: "trilithon", icon: "scalemass", title: L10n.Places.Baalbek.factTrilithonTitle, value: L10n.Places.Baalbek.factTrilithonValue),
            PlaceFact(id: "quarry", icon: "hammer", title: L10n.Places.Baalbek.factQuarryTitle, value: L10n.Places.Baalbek.factQuarryValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Baalbek.factHeritageTitle, value: L10n.Places.Baalbek.factHeritageValue)
        ],
        image: .asset(name: "place-baalbek"),
        imageCredit: L10n.Places.Baalbek.imageCredit,
        peopleIds: ["romans"]
    )

    static let troy = Place(
        id: "troy",
        name: L10n.Places.Troy.name,
        subtitle: L10n.Places.Troy.subtitle,
        summary: L10n.Places.Troy.summary,
        latitude: 39.9575,
        longitude: 26.2389,
        country: L10n.Places.Troy.country,
        era: .bronzeAge,
        kind: .city,
        // Troy I, a small fortified town, c. 3000 BCE. Settled into Roman and Byzantine times, so no end year.
        builtYear: -3000,
        facts: [
            PlaceFact(id: "layers", icon: "square.stack.3d.up", title: L10n.Places.Troy.factLayersTitle, value: L10n.Places.Troy.factLayersValue),
            PlaceFact(id: "excavation", icon: "hammer", title: L10n.Places.Troy.factExcavationTitle, value: L10n.Places.Troy.factExcavationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Troy.factHeritageTitle, value: L10n.Places.Troy.factHeritageValue)
        ],
        image: .asset(name: "place-troy"),
        imageCredit: L10n.Places.Troy.imageCredit,
        peopleIds: ["greeks", "romans"],
        peakYears: -1700 ... -1180
    )

    static let akrotiri = Place(
        id: "akrotiri",
        name: L10n.Places.Akrotiri.name,
        subtitle: L10n.Places.Akrotiri.subtitle,
        summary: L10n.Places.Akrotiri.summary,
        latitude: 36.3517,
        longitude: 25.4036,
        country: L10n.Places.Akrotiri.country,
        era: .bronzeAge,
        kind: .city,
        // Village since the Neolithic, a town in the Early Bronze Age. Eruption dated 1620-1530 BCE, debated; rounded to c. 1600.
        builtYear: -3000,
        abandonedYear: -1600,
        facts: [
            PlaceFact(id: "eruption", icon: "flame", title: L10n.Places.Akrotiri.factEruptionTitle, value: L10n.Places.Akrotiri.factEruptionValue),
            PlaceFact(id: "frescoes", icon: "paintpalette", title: L10n.Places.Akrotiri.factFrescoesTitle, value: L10n.Places.Akrotiri.factFrescoesValue),
            PlaceFact(id: "victims", icon: "figure.walk", title: L10n.Places.Akrotiri.factVictimsTitle, value: L10n.Places.Akrotiri.factVictimsValue)
        ],
        image: .asset(name: "place-akrotiri"),
        imageCredit: L10n.Places.Akrotiri.imageCredit,
        peopleIds: ["minoans"],
        peakYears: -1700 ... -1600
    )

    static let hypogeum = Place(
        id: "hypogeum",
        name: L10n.Places.Hypogeum.name,
        subtitle: L10n.Places.Hypogeum.subtitle,
        summary: L10n.Places.Hypogeum.summary,
        latitude: 35.8695,
        longitude: 14.5069,
        country: L10n.Places.Hypogeum.country,
        era: .neolithic,
        kind: .tomb,
        // In use c. 4000-2500 BCE.
        builtYear: -4000,
        abandonedYear: -2500,
        facts: [
            PlaceFact(id: "levels", icon: "square.stack.3d.down.right", title: L10n.Places.Hypogeum.factLevelsTitle, value: L10n.Places.Hypogeum.factLevelsValue),
            PlaceFact(id: "oracle", icon: "waveform", title: L10n.Places.Hypogeum.factOracleTitle, value: L10n.Places.Hypogeum.factOracleValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Hypogeum.factHeritageTitle, value: L10n.Places.Hypogeum.factHeritageValue)
        ],
        image: .asset(name: "place-hypogeum"),
        imageCredit: L10n.Places.Hypogeum.imageCredit,
        peopleIds: ["maltaTempleBuilders"]
    )
}
