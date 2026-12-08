//
//  HardcodedPlacesJapanRussia.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in Japan and Russia.
extension HardcodedPlaceService {
    static let japanRussiaPlaces: [Place] = [
        sannaimaruyama, daisenkofun, horyuji, ise,
        arkaim, pazyryk, phanagoria, tanais
    ]

    static let sannaimaruyama = Place(
        id: "sannaimaruyama",
        name: L10n.Places.SannaiMaruyama.name,
        subtitle: L10n.Places.SannaiMaruyama.subtitle,
        summary: L10n.Places.SannaiMaruyama.summary,
        latitude: 40.8114,
        longitude: 140.6964,
        country: L10n.Places.SannaiMaruyama.country,
        era: .neolithic,
        kind: .city,
        builtYear: -3900,
        // Occupation ended c. 2200 BCE (Jōmon Prehistoric Sites in Northern Japan, UNESCO nomination).
        abandonedYear: -2200,
        facts: [
            PlaceFact(id: "pillars", icon: "ruler", title: L10n.Places.SannaiMaruyama.factPillarsTitle, value: L10n.Places.SannaiMaruyama.factPillarsValue),
            PlaceFact(id: "figurines", icon: "figure.stand", title: L10n.Places.SannaiMaruyama.factFigurinesTitle, value: L10n.Places.SannaiMaruyama.factFigurinesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.SannaiMaruyama.factHeritageTitle, value: L10n.Places.SannaiMaruyama.factHeritageValue)
        ],
        image: .asset(name: "place-sannaimaruyama"),
        imageCredit: L10n.Places.SannaiMaruyama.imageCredit,
        peopleIds: ["jomon"],
        rediscoveredYear: 1992
    )

    static let daisenkofun = Place(
        id: "daisenkofun",
        name: L10n.Places.DaisenKofun.name,
        subtitle: L10n.Places.DaisenKofun.subtitle,
        summary: L10n.Places.DaisenKofun.summary,
        latitude: 34.5640,
        longitude: 135.4870,
        country: L10n.Places.DaisenKofun.country,
        era: .classicalAntiquity,
        kind: .tomb,
        builtYear: 450,
        facts: [
            PlaceFact(id: "length", icon: "ruler", title: L10n.Places.DaisenKofun.factLengthTitle, value: L10n.Places.DaisenKofun.factLengthValue),
            PlaceFact(id: "builder", icon: "person.fill", title: L10n.Places.DaisenKofun.factBuilderTitle, value: L10n.Places.DaisenKofun.factBuilderValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.DaisenKofun.factHeritageTitle, value: L10n.Places.DaisenKofun.factHeritageValue)
        ],
        image: .asset(name: "place-daisenkofun"),
        imageCredit: L10n.Places.DaisenKofun.imageCredit,
        peopleIds: ["yamato"]
    )

    static let horyuji = Place(
        id: "horyuji",
        name: L10n.Places.Horyuji.name,
        subtitle: L10n.Places.Horyuji.subtitle,
        summary: L10n.Places.Horyuji.summary,
        latitude: 34.6147,
        longitude: 135.7344,
        country: L10n.Places.Horyuji.country,
        era: .medieval,
        kind: .temple,
        builtYear: 607,
        facts: [
            PlaceFact(id: "founder", icon: "person.fill", title: L10n.Places.Horyuji.factFounderTitle, value: L10n.Places.Horyuji.factFounderValue),
            PlaceFact(id: "pagoda", icon: "ruler", title: L10n.Places.Horyuji.factPagodaTitle, value: L10n.Places.Horyuji.factPagodaValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Horyuji.factHeritageTitle, value: L10n.Places.Horyuji.factHeritageValue)
        ],
        image: .asset(name: "place-horyuji"),
        imageCredit: L10n.Places.Horyuji.imageCredit,
        peopleIds: ["yamato"]
    )

    static let ise = Place(
        id: "ise",
        name: L10n.Places.Ise.name,
        subtitle: L10n.Places.Ise.subtitle,
        summary: L10n.Places.Ise.summary,
        latitude: 34.4551,
        longitude: 136.7258,
        country: L10n.Places.Ise.country,
        era: .medieval,
        kind: .temple,
        builtYear: 690,
        facts: [
            PlaceFact(id: "deity", icon: "sun.max", title: L10n.Places.Ise.factDeityTitle, value: L10n.Places.Ise.factDeityValue),
            PlaceFact(id: "rebuild", icon: "arrow.triangle.2.circlepath", title: L10n.Places.Ise.factRebuildTitle, value: L10n.Places.Ise.factRebuildValue),
            PlaceFact(id: "mirror", icon: "circle", title: L10n.Places.Ise.factMirrorTitle, value: L10n.Places.Ise.factMirrorValue)
        ],
        image: .asset(name: "place-ise"),
        imageCredit: L10n.Places.Ise.imageCredit,
        peopleIds: ["yamato"]
    )

    static let arkaim = Place(
        id: "arkaim",
        name: L10n.Places.Arkaim.name,
        subtitle: L10n.Places.Arkaim.subtitle,
        summary: L10n.Places.Arkaim.summary,
        latitude: 52.6486,
        longitude: 59.5711,
        country: L10n.Places.Arkaim.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -2000,
        // Lived in for about two centuries; radiocarbon dates cluster c. 2050–1800 BCE (Britannica, Sintashta culture).
        abandonedYear: -1800,
        facts: [
            PlaceFact(id: "houses", icon: "house", title: L10n.Places.Arkaim.factHousesTitle, value: L10n.Places.Arkaim.factHousesValue),
            PlaceFact(id: "metal", icon: "flame", title: L10n.Places.Arkaim.factMetalTitle, value: L10n.Places.Arkaim.factMetalValue),
            PlaceFact(id: "found", icon: "hammer", title: L10n.Places.Arkaim.factFoundTitle, value: L10n.Places.Arkaim.factFoundValue)
        ],
        image: .asset(name: "place-arkaim"),
        imageCredit: L10n.Places.Arkaim.imageCredit,
        peopleIds: ["sintashta"],
        rediscoveredYear: 1987
    )

    static let pazyryk = Place(
        id: "pazyryk",
        name: L10n.Places.Pazyryk.name,
        subtitle: L10n.Places.Pazyryk.subtitle,
        summary: L10n.Places.Pazyryk.summary,
        latitude: 50.7333,
        longitude: 88.0500,
        country: L10n.Places.Pazyryk.country,
        era: .classicalAntiquity,
        kind: .tomb,
        builtYear: -300,
        facts: [
            PlaceFact(id: "carpet", icon: "square.grid.3x3", title: L10n.Places.Pazyryk.factCarpetTitle, value: L10n.Places.Pazyryk.factCarpetValue),
            PlaceFact(id: "ice", icon: "snowflake", title: L10n.Places.Pazyryk.factIceTitle, value: L10n.Places.Pazyryk.factIceValue),
            PlaceFact(id: "excavation", icon: "hammer", title: L10n.Places.Pazyryk.factExcavationTitle, value: L10n.Places.Pazyryk.factExcavationValue)
        ],
        image: .asset(name: "place-pazyryk"),
        imageCredit: L10n.Places.Pazyryk.imageCredit,
        peopleIds: ["pazyryk"]
    )

    static let phanagoria = Place(
        id: "phanagoria",
        name: L10n.Places.Phanagoria.name,
        subtitle: L10n.Places.Phanagoria.subtitle,
        summary: L10n.Places.Phanagoria.summary,
        latitude: 45.2783,
        longitude: 36.9667,
        country: L10n.Places.Phanagoria.country,
        era: .classicalAntiquity,
        kind: .city,
        builtYear: -543,
        // Abandoned in the 10th century CE (Phanagoria Archaeological Expedition; Wikipedia).
        abandonedYear: 950,
        facts: [
            PlaceFact(id: "founded", icon: "calendar", title: L10n.Places.Phanagoria.factFoundedTitle, value: L10n.Places.Phanagoria.factFoundedValue),
            PlaceFact(id: "capital", icon: "crown", title: L10n.Places.Phanagoria.factCapitalTitle, value: L10n.Places.Phanagoria.factCapitalValue),
            PlaceFact(id: "underwater", icon: "water.waves", title: L10n.Places.Phanagoria.factUnderwaterTitle, value: L10n.Places.Phanagoria.factUnderwaterValue)
        ],
        image: .asset(name: "place-phanagoria"),
        imageCredit: L10n.Places.Phanagoria.imageCredit,
        peopleIds: ["greeks"]
    )

    static let tanais = Place(
        id: "tanais",
        name: L10n.Places.Tanais.name,
        subtitle: L10n.Places.Tanais.subtitle,
        summary: L10n.Places.Tanais.summary,
        latitude: 47.2678,
        longitude: 39.3364,
        country: L10n.Places.Tanais.country,
        era: .classicalAntiquity,
        kind: .city,
        builtYear: -280,
        // Sacked by the Goths c. 250 CE, rebuilt, and abandoned in the 5th century (Britannica; Wikipedia).
        abandonedYear: 450,
        facts: [
            PlaceFact(id: "founded", icon: "calendar", title: L10n.Places.Tanais.factFoundedTitle, value: L10n.Places.Tanais.factFoundedValue),
            PlaceFact(id: "trade", icon: "arrow.left.arrow.right", title: L10n.Places.Tanais.factTradeTitle, value: L10n.Places.Tanais.factTradeValue),
            PlaceFact(id: "museum", icon: "building.columns", title: L10n.Places.Tanais.factMuseumTitle, value: L10n.Places.Tanais.factMuseumValue)
        ],
        image: .asset(name: "place-tanais"),
        imageCredit: L10n.Places.Tanais.imageCredit,
        peopleIds: ["greeks"]
    )
}
