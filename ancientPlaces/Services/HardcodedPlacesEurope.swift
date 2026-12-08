//
//  HardcodedPlacesEurope.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in Europe.
extension HardcodedPlaceService {
    static let europePlaces: [Place] = [
        mycenae, acropolis, delphi, olympia, pompeii, colosseum, pontdugard, carnac, skarabrae, brodgar, lepenskivir,
        hadrianswall, segovia, paestum, tiryns, phaistos, avebury
    ]

    static let mycenae = Place(
        id: "mycenae",
        name: L10n.Places.Mycenae.name,
        subtitle: L10n.Places.Mycenae.subtitle,
        summary: L10n.Places.Mycenae.summary,
        latitude: 37.7308,
        longitude: 22.7563,
        country: L10n.Places.Mycenae.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -1600,
        facts: [
            PlaceFact(id: "lionGate", icon: "building.columns", title: L10n.Places.Mycenae.factLionGateTitle, value: L10n.Places.Mycenae.factLionGateValue),
            PlaceFact(id: "mask", icon: "theatermasks", title: L10n.Places.Mycenae.factMaskTitle, value: L10n.Places.Mycenae.factMaskValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Mycenae.factHeritageTitle, value: L10n.Places.Mycenae.factHeritageValue)
        ],
        image: .asset(name: "place-mycenae"),
        imageCredit: L10n.Places.Mycenae.imageCredit,
        peopleIds: ["mycenaeans"],
        peakYears: -1400 ... -1200
    )

    static let acropolis = Place(
        id: "acropolis",
        name: L10n.Places.Acropolis.name,
        subtitle: L10n.Places.Acropolis.subtitle,
        summary: L10n.Places.Acropolis.summary,
        latitude: 37.9715,
        longitude: 23.7257,
        country: L10n.Places.Acropolis.country,
        era: .classicalAntiquity,
        kind: .temple,
        builtYear: -447,
        facts: [
            PlaceFact(id: "parthenon", icon: "calendar", title: L10n.Places.Acropolis.factParthenonTitle, value: L10n.Places.Acropolis.factParthenonValue),
            PlaceFact(id: "columns", icon: "ruler", title: L10n.Places.Acropolis.factColumnsTitle, value: L10n.Places.Acropolis.factColumnsValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Acropolis.factHeritageTitle, value: L10n.Places.Acropolis.factHeritageValue)
        ],
        image: .asset(name: "place-acropolis"),
        imageCredit: L10n.Places.Acropolis.imageCredit,
        peopleIds: ["greeks"],
        peakYears: -460 ... -400
    )

    static let delphi = Place(
        id: "delphi",
        name: L10n.Places.Delphi.name,
        subtitle: L10n.Places.Delphi.subtitle,
        summary: L10n.Places.Delphi.summary,
        latitude: 38.4824,
        longitude: 22.5010,
        country: L10n.Places.Delphi.country,
        era: .classicalAntiquity,
        kind: .temple,
        builtYear: -800,
        // The oracle fell silent as pagan cults were banned in the 390s CE (Britannica).
        abandonedYear: 390,
        facts: [
            PlaceFact(id: "oracle", icon: "bubble.left", title: L10n.Places.Delphi.factOracleTitle, value: L10n.Places.Delphi.factOracleValue),
            PlaceFact(id: "games", icon: "figure.run", title: L10n.Places.Delphi.factGamesTitle, value: L10n.Places.Delphi.factGamesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Delphi.factHeritageTitle, value: L10n.Places.Delphi.factHeritageValue)
        ],
        image: .asset(name: "place-delphi"),
        imageCredit: L10n.Places.Delphi.imageCredit,
        peopleIds: ["greeks"]
    )

    static let olympia = Place(
        id: "olympia",
        name: L10n.Places.Olympia.name,
        subtitle: L10n.Places.Olympia.subtitle,
        summary: L10n.Places.Olympia.summary,
        latitude: 37.6384,
        longitude: 21.6300,
        country: L10n.Places.Olympia.country,
        era: .classicalAntiquity,
        kind: .temple,
        // Temple of Hera, the oldest building of the sanctuary, c. 600 BCE.
        builtYear: -600,
        facts: [
            PlaceFact(id: "games", icon: "figure.run", title: L10n.Places.Olympia.factGamesTitle, value: L10n.Places.Olympia.factGamesValue),
            PlaceFact(id: "statue", icon: "sparkles", title: L10n.Places.Olympia.factStatueTitle, value: L10n.Places.Olympia.factStatueValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Olympia.factHeritageTitle, value: L10n.Places.Olympia.factHeritageValue)
        ],
        image: .asset(name: "place-olympia"),
        imageCredit: L10n.Places.Olympia.imageCredit,
        peopleIds: ["greeks"]
    )

    static let pompeii = Place(
        id: "pompeii",
        name: L10n.Places.Pompeii.name,
        subtitle: L10n.Places.Pompeii.subtitle,
        summary: L10n.Places.Pompeii.summary,
        latitude: 40.7491,
        longitude: 14.4848,
        country: L10n.Places.Pompeii.country,
        era: .classicalAntiquity,
        kind: .city,
        builtYear: -600,
        // Buried by the eruption of Vesuvius in 79 CE; excavations began in 1748.
        abandonedYear: 79,
        facts: [
            PlaceFact(id: "eruption", icon: "flame", title: L10n.Places.Pompeii.factEruptionTitle, value: L10n.Places.Pompeii.factEruptionValue),
            PlaceFact(id: "population", icon: "person.3.fill", title: L10n.Places.Pompeii.factPopulationTitle, value: L10n.Places.Pompeii.factPopulationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Pompeii.factHeritageTitle, value: L10n.Places.Pompeii.factHeritageValue)
        ],
        image: .asset(name: "place-pompeii"),
        imageCredit: L10n.Places.Pompeii.imageCredit,
        peopleIds: ["romans"],
        rediscoveredYear: 1748
    )

    static let colosseum = Place(
        id: "colosseum",
        name: L10n.Places.Colosseum.name,
        subtitle: L10n.Places.Colosseum.subtitle,
        summary: L10n.Places.Colosseum.summary,
        latitude: 41.8902,
        longitude: 12.4922,
        country: L10n.Places.Colosseum.country,
        era: .classicalAntiquity,
        kind: .monument,
        builtYear: 72,
        facts: [
            PlaceFact(id: "spectators", icon: "person.3.fill", title: L10n.Places.Colosseum.factSpectatorsTitle, value: L10n.Places.Colosseum.factSpectatorsValue),
            PlaceFact(id: "size", icon: "ruler", title: L10n.Places.Colosseum.factSizeTitle, value: L10n.Places.Colosseum.factSizeValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Colosseum.factHeritageTitle, value: L10n.Places.Colosseum.factHeritageValue)
        ],
        image: .asset(name: "place-colosseum"),
        imageCredit: L10n.Places.Colosseum.imageCredit,
        peopleIds: ["romans"]
    )

    static let pontdugard = Place(
        id: "pontdugard",
        name: L10n.Places.PontDuGard.name,
        subtitle: L10n.Places.PontDuGard.subtitle,
        summary: L10n.Places.PontDuGard.summary,
        latitude: 43.9475,
        longitude: 4.5355,
        country: L10n.Places.PontDuGard.country,
        era: .classicalAntiquity,
        kind: .monument,
        builtYear: 50,
        facts: [
            PlaceFact(id: "height", icon: "ruler", title: L10n.Places.PontDuGard.factHeightTitle, value: L10n.Places.PontDuGard.factHeightValue),
            PlaceFact(id: "length", icon: "drop", title: L10n.Places.PontDuGard.factLengthTitle, value: L10n.Places.PontDuGard.factLengthValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.PontDuGard.factHeritageTitle, value: L10n.Places.PontDuGard.factHeritageValue)
        ],
        image: .asset(name: "place-pontdugard"),
        imageCredit: L10n.Places.PontDuGard.imageCredit,
        peopleIds: ["romans"]
    )

    static let carnac = Place(
        id: "carnac",
        name: L10n.Places.Carnac.name,
        subtitle: L10n.Places.Carnac.subtitle,
        summary: L10n.Places.Carnac.summary,
        latitude: 47.5949,
        longitude: -3.0800,
        country: L10n.Places.Carnac.country,
        era: .neolithic,
        kind: .megalith,
        builtYear: -3300,
        facts: [
            PlaceFact(id: "stones", icon: "circle.dashed", title: L10n.Places.Carnac.factStonesTitle, value: L10n.Places.Carnac.factStonesValue),
            PlaceFact(id: "menec", icon: "line.3.horizontal", title: L10n.Places.Carnac.factMenecTitle, value: L10n.Places.Carnac.factMenecValue),
            PlaceFact(id: "length", icon: "ruler", title: L10n.Places.Carnac.factLengthTitle, value: L10n.Places.Carnac.factLengthValue)
        ],
        image: .asset(name: "place-carnac"),
        imageCredit: L10n.Places.Carnac.imageCredit,
        peopleIds: ["carnacBuilders"]
    )

    static let skarabrae = Place(
        id: "skarabrae",
        name: L10n.Places.SkaraBrae.name,
        subtitle: L10n.Places.SkaraBrae.subtitle,
        summary: L10n.Places.SkaraBrae.summary,
        latitude: 59.0487,
        longitude: -3.3418,
        country: L10n.Places.SkaraBrae.country,
        era: .neolithic,
        kind: .city,
        builtYear: -3180,
        // Lived in c. 3180–2500 BCE; uncovered by a storm in 1850 (Historic Environment Scotland).
        abandonedYear: -2500,
        facts: [
            PlaceFact(id: "houses", icon: "house", title: L10n.Places.SkaraBrae.factHousesTitle, value: L10n.Places.SkaraBrae.factHousesValue),
            PlaceFact(id: "age", icon: "hourglass", title: L10n.Places.SkaraBrae.factAgeTitle, value: L10n.Places.SkaraBrae.factAgeValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.SkaraBrae.factHeritageTitle, value: L10n.Places.SkaraBrae.factHeritageValue)
        ],
        image: .asset(name: "place-skarabrae"),
        imageCredit: L10n.Places.SkaraBrae.imageCredit,
        peopleIds: ["neolithicBritons"],
        rediscoveredYear: 1850
    )

    static let brodgar = Place(
        id: "brodgar",
        name: L10n.Places.Brodgar.name,
        subtitle: L10n.Places.Brodgar.subtitle,
        summary: L10n.Places.Brodgar.summary,
        latitude: 59.0015,
        longitude: -3.2296,
        country: L10n.Places.Brodgar.country,
        era: .neolithic,
        kind: .megalith,
        builtYear: -2500,
        facts: [
            PlaceFact(id: "diameter", icon: "ruler", title: L10n.Places.Brodgar.factDiameterTitle, value: L10n.Places.Brodgar.factDiameterValue),
            PlaceFact(id: "stones", icon: "circle.dashed", title: L10n.Places.Brodgar.factStonesTitle, value: L10n.Places.Brodgar.factStonesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Brodgar.factHeritageTitle, value: L10n.Places.Brodgar.factHeritageValue)
        ],
        image: .asset(name: "place-brodgar"),
        imageCredit: L10n.Places.Brodgar.imageCredit,
        peopleIds: ["neolithicBritons"]
    )

    static let lepenskivir = Place(
        id: "lepenskivir",
        name: L10n.Places.LepenskiVir.name,
        subtitle: L10n.Places.LepenskiVir.subtitle,
        summary: L10n.Places.LepenskiVir.summary,
        latitude: 44.5574,
        longitude: 22.0266,
        country: L10n.Places.LepenskiVir.country,
        era: .mesolithic,
        kind: .city,
        builtYear: -7200,
        // Main village c. 7200–5900 BCE; farming replaced the hunter-fisher way of life (Wikipedia).
        abandonedYear: -5900,
        facts: [
            PlaceFact(id: "sculptures", icon: "fish", title: L10n.Places.LepenskiVir.factSculpturesTitle, value: L10n.Places.LepenskiVir.factSculpturesValue),
            PlaceFact(id: "houses", icon: "house", title: L10n.Places.LepenskiVir.factHousesTitle, value: L10n.Places.LepenskiVir.factHousesValue),
            PlaceFact(id: "moved", icon: "arrow.up", title: L10n.Places.LepenskiVir.factMovedTitle, value: L10n.Places.LepenskiVir.factMovedValue)
        ],
        image: .asset(name: "place-lepenskivir"),
        imageCredit: L10n.Places.LepenskiVir.imageCredit,
        peopleIds: ["lepenskiVirPeople"],
        peakYears: -6300 ... -5900
    )

    static let hadrianswall = Place(
        id: "hadrianswall",
        name: L10n.Places.HadriansWall.name,
        subtitle: L10n.Places.HadriansWall.subtitle,
        summary: L10n.Places.HadriansWall.summary,
        latitude: 55.0130,
        longitude: -2.3310,
        country: L10n.Places.HadriansWall.country,
        era: .classicalAntiquity,
        kind: .monument,
        builtYear: 122,
        // Roman rule in Britain ended c. 410 CE (English Heritage).
        abandonedYear: 410,
        facts: [
            PlaceFact(id: "length", icon: "ruler", title: L10n.Places.HadriansWall.factLengthTitle, value: L10n.Places.HadriansWall.factLengthValue),
            PlaceFact(id: "milecastles", icon: "flag", title: L10n.Places.HadriansWall.factMilecastlesTitle, value: L10n.Places.HadriansWall.factMilecastlesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.HadriansWall.factHeritageTitle, value: L10n.Places.HadriansWall.factHeritageValue)
        ],
        image: .asset(name: "place-hadrianswall"),
        imageCredit: L10n.Places.HadriansWall.imageCredit,
        peopleIds: ["romans"]
    )

    static let segovia = Place(
        id: "segovia",
        name: L10n.Places.Segovia.name,
        subtitle: L10n.Places.Segovia.subtitle,
        summary: L10n.Places.Segovia.summary,
        latitude: 40.9480,
        longitude: -4.1180,
        country: L10n.Places.Segovia.country,
        era: .classicalAntiquity,
        kind: .monument,
        builtYear: 100,
        facts: [
            PlaceFact(id: "arches", icon: "ruler", title: L10n.Places.Segovia.factArchesTitle, value: L10n.Places.Segovia.factArchesValue),
            PlaceFact(id: "mortar", icon: "square.stack.3d.up", title: L10n.Places.Segovia.factMortarTitle, value: L10n.Places.Segovia.factMortarValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Segovia.factHeritageTitle, value: L10n.Places.Segovia.factHeritageValue)
        ],
        image: .asset(name: "place-segovia"),
        imageCredit: L10n.Places.Segovia.imageCredit,
        peopleIds: ["romans"]
    )

    static let paestum = Place(
        id: "paestum",
        name: L10n.Places.Paestum.name,
        subtitle: L10n.Places.Paestum.subtitle,
        summary: L10n.Places.Paestum.summary,
        latitude: 40.4200,
        longitude: 15.0050,
        country: L10n.Places.Paestum.country,
        era: .classicalAntiquity,
        kind: .temple,
        builtYear: -600,
        facts: [
            PlaceFact(id: "temples", icon: "building.columns", title: L10n.Places.Paestum.factTemplesTitle, value: L10n.Places.Paestum.factTemplesValue),
            PlaceFact(id: "diver", icon: "figure.pool.swim", title: L10n.Places.Paestum.factDiverTitle, value: L10n.Places.Paestum.factDiverValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Paestum.factHeritageTitle, value: L10n.Places.Paestum.factHeritageValue)
        ],
        image: .asset(name: "place-paestum"),
        imageCredit: L10n.Places.Paestum.imageCredit,
        peopleIds: ["greeks"]
    )

    static let tiryns = Place(
        id: "tiryns",
        name: L10n.Places.Tiryns.name,
        subtitle: L10n.Places.Tiryns.subtitle,
        summary: L10n.Places.Tiryns.summary,
        latitude: 37.5995,
        longitude: 22.7997,
        country: L10n.Places.Tiryns.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -1400,
        facts: [
            PlaceFact(id: "galleries", icon: "archivebox", title: L10n.Places.Tiryns.factGalleriesTitle, value: L10n.Places.Tiryns.factGalleriesValue),
            PlaceFact(id: "homer", icon: "book", title: L10n.Places.Tiryns.factHomerTitle, value: L10n.Places.Tiryns.factHomerValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Tiryns.factHeritageTitle, value: L10n.Places.Tiryns.factHeritageValue)
        ],
        image: .asset(name: "place-tiryns"),
        imageCredit: L10n.Places.Tiryns.imageCredit,
        peopleIds: ["mycenaeans"]
    )

    static let phaistos = Place(
        id: "phaistos",
        name: L10n.Places.Phaistos.name,
        subtitle: L10n.Places.Phaistos.subtitle,
        summary: L10n.Places.Phaistos.summary,
        latitude: 35.0513,
        longitude: 24.8137,
        country: L10n.Places.Phaistos.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -1900,
        facts: [
            PlaceFact(id: "disc", icon: "circle.circle", title: L10n.Places.Phaistos.factDiscTitle, value: L10n.Places.Phaistos.factDiscValue),
            PlaceFact(id: "rebuilt", icon: "hammer", title: L10n.Places.Phaistos.factRebuiltTitle, value: L10n.Places.Phaistos.factRebuiltValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Phaistos.factHeritageTitle, value: L10n.Places.Phaistos.factHeritageValue)
        ],
        image: .asset(name: "place-phaistos"),
        imageCredit: L10n.Places.Phaistos.imageCredit,
        peopleIds: ["minoans"]
    )

    static let avebury = Place(
        id: "avebury",
        name: L10n.Places.Avebury.name,
        subtitle: L10n.Places.Avebury.subtitle,
        summary: L10n.Places.Avebury.summary,
        latitude: 51.4286,
        longitude: -1.8542,
        country: L10n.Places.Avebury.country,
        era: .neolithic,
        kind: .megalith,
        builtYear: -2600,
        facts: [
            PlaceFact(id: "henge", icon: "ruler", title: L10n.Places.Avebury.factHengeTitle, value: L10n.Places.Avebury.factHengeValue),
            PlaceFact(id: "stones", icon: "circle.dashed", title: L10n.Places.Avebury.factStonesTitle, value: L10n.Places.Avebury.factStonesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Avebury.factHeritageTitle, value: L10n.Places.Avebury.factHeritageValue)
        ],
        image: .asset(name: "place-avebury"),
        imageCredit: L10n.Places.Avebury.imageCredit,
        peopleIds: ["neolithicBritons"]
    )
}
