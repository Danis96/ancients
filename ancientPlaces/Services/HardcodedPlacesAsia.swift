//
//  HardcodedPlacesAsia.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in Asia.
extension HardcodedPlaceService {
    static let asiaPlaces: [Place] = [
        persepolis, petra, babylon, catalhoyuk, hattusa, ephesus, harappa, terracotta, yinxu, angkorwat, borobudur, sanchi, sigiriya
    ]

    static let persepolis = Place(
        id: "persepolis",
        name: L10n.Places.Persepolis.name,
        subtitle: L10n.Places.Persepolis.subtitle,
        summary: L10n.Places.Persepolis.summary,
        latitude: 29.9353,
        longitude: 52.8916,
        country: L10n.Places.Persepolis.country,
        era: .classicalAntiquity,
        kind: .monument,
        builtYear: -518,
        // Burned by Alexander the Great in 330 BCE.
        abandonedYear: -330,
        facts: [
            PlaceFact(id: "apadana", icon: "ruler", title: L10n.Places.Persepolis.factApadanaTitle, value: L10n.Places.Persepolis.factApadanaValue),
            PlaceFact(id: "gate", icon: "door.left.hand.open", title: L10n.Places.Persepolis.factGateTitle, value: L10n.Places.Persepolis.factGateValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Persepolis.factHeritageTitle, value: L10n.Places.Persepolis.factHeritageValue)
        ],
        image: .asset(name: "place-persepolis"),
        imageCredit: L10n.Places.Persepolis.imageCredit,
        peopleIds: ["persians"]
    )

    static let petra = Place(
        id: "petra",
        name: L10n.Places.Petra.name,
        subtitle: L10n.Places.Petra.subtitle,
        summary: L10n.Places.Petra.summary,
        latitude: 30.3285,
        longitude: 35.4444,
        country: L10n.Places.Petra.country,
        era: .classicalAntiquity,
        kind: .city,
        builtYear: -300,
        facts: [
            PlaceFact(id: "siq", icon: "arrow.left.and.right", title: L10n.Places.Petra.factSiqTitle, value: L10n.Places.Petra.factSiqValue),
            PlaceFact(id: "rediscovered", icon: "binoculars", title: L10n.Places.Petra.factRediscoveredTitle, value: L10n.Places.Petra.factRediscoveredValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Petra.factHeritageTitle, value: L10n.Places.Petra.factHeritageValue)
        ],
        image: .asset(name: "place-petra"),
        imageCredit: L10n.Places.Petra.imageCredit,
        peopleIds: ["nabataeans"]
    )

    static let babylon = Place(
        id: "babylon",
        name: L10n.Places.Babylon.name,
        subtitle: L10n.Places.Babylon.subtitle,
        summary: L10n.Places.Babylon.summary,
        latitude: 32.5364,
        longitude: 44.4209,
        country: L10n.Places.Babylon.country,
        era: .bronzeAge,
        kind: .city,
        // First Babylonian dynasty founded 1894 BCE.
        builtYear: -1894,
        facts: [
            PlaceFact(id: "ishtar", icon: "door.left.hand.open", title: L10n.Places.Babylon.factIshtarTitle, value: L10n.Places.Babylon.factIshtarValue),
            PlaceFact(id: "code", icon: "scroll", title: L10n.Places.Babylon.factCodeTitle, value: L10n.Places.Babylon.factCodeValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Babylon.factHeritageTitle, value: L10n.Places.Babylon.factHeritageValue)
        ],
        image: .asset(name: "place-babylon"),
        imageCredit: L10n.Places.Babylon.imageCredit,
        peopleIds: ["babylonians"],
        peakYears: -626 ... -539
    )

    static let catalhoyuk = Place(
        id: "catalhoyuk",
        name: L10n.Places.Catalhoyuk.name,
        subtitle: L10n.Places.Catalhoyuk.subtitle,
        summary: L10n.Places.Catalhoyuk.summary,
        latitude: 37.6676,
        longitude: 32.8274,
        country: L10n.Places.Catalhoyuk.country,
        era: .prePotteryNeolithic,
        kind: .city,
        builtYear: -7100,
        // Occupied c. 7100–5700 BCE; found by James Mellaart in 1958.
        abandonedYear: -5700,
        facts: [
            PlaceFact(id: "streets", icon: "figure.walk", title: L10n.Places.Catalhoyuk.factStreetsTitle, value: L10n.Places.Catalhoyuk.factStreetsValue),
            PlaceFact(id: "population", icon: "person.3.fill", title: L10n.Places.Catalhoyuk.factPopulationTitle, value: L10n.Places.Catalhoyuk.factPopulationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Catalhoyuk.factHeritageTitle, value: L10n.Places.Catalhoyuk.factHeritageValue)
        ],
        image: .asset(name: "place-catalhoyuk"),
        imageCredit: L10n.Places.Catalhoyuk.imageCredit,
        peopleIds: ["catalhoyukPeople"],
        rediscoveredYear: 1958
    )

    static let hattusa = Place(
        id: "hattusa",
        name: L10n.Places.Hattusa.name,
        subtitle: L10n.Places.Hattusa.subtitle,
        summary: L10n.Places.Hattusa.summary,
        latitude: 40.0190,
        longitude: 34.6150,
        country: L10n.Places.Hattusa.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -1650,
        // Abandoned around the collapse of the Hittite Empire, c. 1200 BCE; identified by Charles Texier in 1834.
        abandonedYear: -1190,
        facts: [
            PlaceFact(id: "tablets", icon: "scroll", title: L10n.Places.Hattusa.factTabletsTitle, value: L10n.Places.Hattusa.factTabletsValue),
            PlaceFact(id: "gate", icon: "door.left.hand.open", title: L10n.Places.Hattusa.factGateTitle, value: L10n.Places.Hattusa.factGateValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Hattusa.factHeritageTitle, value: L10n.Places.Hattusa.factHeritageValue)
        ],
        image: .asset(name: "place-hattusa"),
        imageCredit: L10n.Places.Hattusa.imageCredit,
        peopleIds: ["hittites"],
        rediscoveredYear: 1834
    )

    static let ephesus = Place(
        id: "ephesus",
        name: L10n.Places.Ephesus.name,
        subtitle: L10n.Places.Ephesus.subtitle,
        summary: L10n.Places.Ephesus.summary,
        latitude: 37.9395,
        longitude: 27.3417,
        country: L10n.Places.Ephesus.country,
        era: .ironAge,
        kind: .city,
        // Ionian Greek settlement, 10th century BCE.
        builtYear: -1000,
        facts: [
            PlaceFact(id: "artemis", icon: "sparkles", title: L10n.Places.Ephesus.factArtemisTitle, value: L10n.Places.Ephesus.factArtemisValue),
            PlaceFact(id: "theatre", icon: "theatermasks", title: L10n.Places.Ephesus.factTheatreTitle, value: L10n.Places.Ephesus.factTheatreValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Ephesus.factHeritageTitle, value: L10n.Places.Ephesus.factHeritageValue)
        ],
        image: .asset(name: "place-ephesus"),
        imageCredit: L10n.Places.Ephesus.imageCredit,
        peopleIds: ["greeks", "romans"],
        peakYears: 1...250
    )

    static let harappa = Place(
        id: "harappa",
        name: L10n.Places.Harappa.name,
        subtitle: L10n.Places.Harappa.subtitle,
        summary: L10n.Places.Harappa.summary,
        latitude: 30.6310,
        longitude: 72.8636,
        country: L10n.Places.Harappa.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -2600,
        facts: [
            PlaceFact(id: "population", icon: "person.3.fill", title: L10n.Places.Harappa.factPopulationTitle, value: L10n.Places.Harappa.factPopulationValue),
            PlaceFact(id: "seals", icon: "scroll", title: L10n.Places.Harappa.factSealsTitle, value: L10n.Places.Harappa.factSealsValue),
            PlaceFact(id: "railway", icon: "tram", title: L10n.Places.Harappa.factRailwayTitle, value: L10n.Places.Harappa.factRailwayValue)
        ],
        image: .asset(name: "place-harappa"),
        imageCredit: L10n.Places.Harappa.imageCredit,
        peopleIds: ["indusPeople"],
        peakYears: -2600 ... -1900
    )

    static let terracotta = Place(
        id: "terracotta",
        name: L10n.Places.TerracottaArmy.name,
        subtitle: L10n.Places.TerracottaArmy.subtitle,
        summary: L10n.Places.TerracottaArmy.summary,
        latitude: 34.3853,
        longitude: 109.2785,
        country: L10n.Places.TerracottaArmy.country,
        era: .classicalAntiquity,
        kind: .tomb,
        builtYear: -246,
        facts: [
            PlaceFact(id: "soldiers", icon: "person.3.fill", title: L10n.Places.TerracottaArmy.factSoldiersTitle, value: L10n.Places.TerracottaArmy.factSoldiersValue),
            PlaceFact(id: "found", icon: "hammer", title: L10n.Places.TerracottaArmy.factFoundTitle, value: L10n.Places.TerracottaArmy.factFoundValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.TerracottaArmy.factHeritageTitle, value: L10n.Places.TerracottaArmy.factHeritageValue)
        ],
        image: .asset(name: "place-terracotta"),
        imageCredit: L10n.Places.TerracottaArmy.imageCredit,
        peopleIds: ["qin"]
    )

    static let yinxu = Place(
        id: "yinxu",
        name: L10n.Places.Yinxu.name,
        subtitle: L10n.Places.Yinxu.subtitle,
        summary: L10n.Places.Yinxu.summary,
        latitude: 36.1270,
        longitude: 114.3150,
        country: L10n.Places.Yinxu.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -1300,
        // Capital until the Zhou conquest, c. 1046 BCE.
        abandonedYear: -1046,
        facts: [
            PlaceFact(id: "oracle", icon: "scroll", title: L10n.Places.Yinxu.factOracleTitle, value: L10n.Places.Yinxu.factOracleValue),
            PlaceFact(id: "fuhao", icon: "crown", title: L10n.Places.Yinxu.factFuhaoTitle, value: L10n.Places.Yinxu.factFuhaoValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Yinxu.factHeritageTitle, value: L10n.Places.Yinxu.factHeritageValue)
        ],
        image: .asset(name: "place-yinxu"),
        imageCredit: L10n.Places.Yinxu.imageCredit,
        peopleIds: ["shang"]
    )

    static let angkorwat = Place(
        id: "angkorwat",
        name: L10n.Places.AngkorWat.name,
        subtitle: L10n.Places.AngkorWat.subtitle,
        summary: L10n.Places.AngkorWat.summary,
        latitude: 13.4125,
        longitude: 103.8670,
        country: L10n.Places.AngkorWat.country,
        era: .medieval,
        kind: .temple,
        // Begun under Suryavarman II, who came to the throne in 1113.
        builtYear: 1113,
        facts: [
            PlaceFact(id: "area", icon: "map", title: L10n.Places.AngkorWat.factAreaTitle, value: L10n.Places.AngkorWat.factAreaValue),
            PlaceFact(id: "moat", icon: "water.waves", title: L10n.Places.AngkorWat.factMoatTitle, value: L10n.Places.AngkorWat.factMoatValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.AngkorWat.factHeritageTitle, value: L10n.Places.AngkorWat.factHeritageValue)
        ],
        image: .asset(name: "place-angkorwat"),
        imageCredit: L10n.Places.AngkorWat.imageCredit,
        peopleIds: ["khmer"]
    )

    static let borobudur = Place(
        id: "borobudur",
        name: L10n.Places.Borobudur.name,
        subtitle: L10n.Places.Borobudur.subtitle,
        summary: L10n.Places.Borobudur.summary,
        latitude: -7.6079,
        longitude: 110.2038,
        country: L10n.Places.Borobudur.country,
        era: .medieval,
        kind: .temple,
        builtYear: 780,
        facts: [
            PlaceFact(id: "reliefs", icon: "photo.on.rectangle", title: L10n.Places.Borobudur.factReliefsTitle, value: L10n.Places.Borobudur.factReliefsValue),
            PlaceFact(id: "buddhas", icon: "figure.mind.and.body", title: L10n.Places.Borobudur.factBuddhasTitle, value: L10n.Places.Borobudur.factBuddhasValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Borobudur.factHeritageTitle, value: L10n.Places.Borobudur.factHeritageValue)
        ],
        image: .asset(name: "place-borobudur"),
        imageCredit: L10n.Places.Borobudur.imageCredit,
        peopleIds: ["shailendra"]
    )

    static let sanchi = Place(
        id: "sanchi",
        name: L10n.Places.Sanchi.name,
        subtitle: L10n.Places.Sanchi.subtitle,
        summary: L10n.Places.Sanchi.summary,
        latitude: 23.4794,
        longitude: 77.7398,
        country: L10n.Places.Sanchi.country,
        era: .classicalAntiquity,
        kind: .temple,
        builtYear: -250,
        facts: [
            PlaceFact(id: "gateways", icon: "door.left.hand.open", title: L10n.Places.Sanchi.factGatewaysTitle, value: L10n.Places.Sanchi.factGatewaysValue),
            PlaceFact(id: "dome", icon: "ruler", title: L10n.Places.Sanchi.factDomeTitle, value: L10n.Places.Sanchi.factDomeValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Sanchi.factHeritageTitle, value: L10n.Places.Sanchi.factHeritageValue)
        ],
        image: .asset(name: "place-sanchi"),
        imageCredit: L10n.Places.Sanchi.imageCredit,
        peopleIds: ["mauryans"]
    )

    static let sigiriya = Place(
        id: "sigiriya",
        name: L10n.Places.Sigiriya.name,
        subtitle: L10n.Places.Sigiriya.subtitle,
        summary: L10n.Places.Sigiriya.summary,
        latitude: 7.9570,
        longitude: 80.7603,
        country: L10n.Places.Sigiriya.country,
        era: .classicalAntiquity,
        kind: .monument,
        // Kashyapa I reigned 477–495 CE.
        builtYear: 477,
        facts: [
            PlaceFact(id: "height", icon: "mountain.2", title: L10n.Places.Sigiriya.factHeightTitle, value: L10n.Places.Sigiriya.factHeightValue),
            PlaceFact(id: "frescoes", icon: "paintpalette", title: L10n.Places.Sigiriya.factFrescoesTitle, value: L10n.Places.Sigiriya.factFrescoesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Sigiriya.factHeritageTitle, value: L10n.Places.Sigiriya.factHeritageValue)
        ],
        image: .asset(name: "place-sigiriya"),
        imageCredit: L10n.Places.Sigiriya.imageCredit,
        peopleIds: ["sinhalese"]
    )
}
