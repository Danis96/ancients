//
//  HardcodedPlaceService.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites. Swap for a remote implementation later without touching features.
struct HardcodedPlaceService: PlaceService {
    func fetchPlaces() async throws -> [Place] {
        Self.places
    }

    func place(id: Place.ID) async throws -> Place {
        guard let place = Self.places.first(where: { $0.id == id }) else {
            throw AppError.notFound
        }
        return place
    }

    func people(id: People.ID) async throws -> People {
        guard let people = Self.peoples.first(where: { $0.id == id }) else {
            throw AppError.notFound
        }
        return people
    }

    func religion(id: Religion.ID) async throws -> Religion {
        guard let religion = Self.religions.first(where: { $0.id == id }) else {
            throw AppError.notFound
        }
        return religion
    }
}

extension HardcodedPlaceService {
    static let religions: [Religion] = [
        egyptianReligion, neolithicBritonsReligion, gobekliTepeReligion, jerichoReligion, maltaReligion,
        boyneReligion, indusReligion, sumerianReligion, minoanReligion
    ] + americasReligions + europeAntiquityReligions + asiaReligions + africaOceaniaReligions + japanRussiaReligions
        + africaMediterraneanReligions + asiaPacificReligions + moreAmericasReligions
}

extension HardcodedPlaceService {
    static let places: [Place] = [
        giza, stonehenge, goboklitepe,
        jericho, ggantija, newgrange, djoser, mohenjodaro, ur, knossos
    ] + americasPlaces + europePlaces + asiaPlaces + africaOceaniaPlaces + japanRussiaPlaces
        + africaMediterraneanPlaces + asiaPacificPlaces + moreAmericasPlaces

    static let giza = Place(
        id: "giza",
        name: L10n.Places.Giza.name,
        subtitle: L10n.Places.Giza.subtitle,
        summary: L10n.Places.Giza.summary,
        latitude: 29.9792,
        longitude: 31.1342,
        country: L10n.Places.Giza.country,
        era: .oldKingdom,
        kind: .tomb,
        builtYear: -2560,
        facts: [
            PlaceFact(id: "builder", icon: "person.fill", title: L10n.Places.Giza.factBuilderTitle, value: L10n.Places.Giza.factBuilderValue),
            PlaceFact(id: "height", icon: "ruler", title: L10n.Places.Giza.factHeightTitle, value: L10n.Places.Giza.factHeightValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Giza.factHeritageTitle, value: L10n.Places.Giza.factHeritageValue)
        ],
        image: .asset(name: "place-giza"),
        imageCredit: L10n.Places.Giza.imageCredit,
        peopleIds: ["egyptians"]
    )

    static let stonehenge = Place(
        id: "stonehenge",
        name: L10n.Places.Stonehenge.name,
        subtitle: L10n.Places.Stonehenge.subtitle,
        summary: L10n.Places.Stonehenge.summary,
        latitude: 51.1789,
        longitude: -1.8262,
        country: L10n.Places.Stonehenge.country,
        era: .neolithic,
        kind: .megalith,
        builtYear: -3000,
        facts: [
            PlaceFact(id: "sarsens", icon: "ruler", title: L10n.Places.Stonehenge.factSarsensTitle, value: L10n.Places.Stonehenge.factSarsensValue),
            PlaceFact(id: "bluestones", icon: "mappin.and.ellipse", title: L10n.Places.Stonehenge.factBluestonesTitle, value: L10n.Places.Stonehenge.factBluestonesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Stonehenge.factHeritageTitle, value: L10n.Places.Stonehenge.factHeritageValue)
        ],
        image: .asset(name: "place-stonehenge"),
        imageCredit: L10n.Places.Stonehenge.imageCredit,
        peopleIds: ["neolithicBritons"],
        peakYears: -2500 ... -1600,
        // Axis along the Avenue, NE to midsummer sunrise and SW to midwinter sunset: ~49.9° / 229.9°
        // (Ruggles, "Astronomy in Prehistoric Britain and Ireland", 1999; Historic England sightline study).
        // Sightline uses the first / last gleam over a ~0.6° horizon, so the sun's centre is about -0.1°.
        solarAlignments: [
            SolarAlignment(event: .juneSolstice, isRising: true, axisAzimuth: 49.9, sightAltitude: -0.1),
            SolarAlignment(event: .decemberSolstice, isRising: false, axisAzimuth: 229.9, sightAltitude: -0.1)
        ]
    )

    static let goboklitepe = Place(
        id: "goboklitepe",
        name: L10n.Places.GobekliTepe.name,
        subtitle: L10n.Places.GobekliTepe.subtitle,
        summary: L10n.Places.GobekliTepe.summary,
        latitude: 37.2231,
        longitude: 38.9223,
        country: L10n.Places.GobekliTepe.country,
        era: .prePotteryNeolithic,
        kind: .temple,
        builtYear: -9500,
        // Enclosures backfilled and use ended c. 8000 BCE; abandonment was gradual (DAI Tepe Telegrams; Wikipedia).
        abandonedYear: -8000,
        facts: [
            PlaceFact(id: "pillars", icon: "ruler", title: L10n.Places.GobekliTepe.factPillarsTitle, value: L10n.Places.GobekliTepe.factPillarsValue),
            PlaceFact(id: "excavation", icon: "hammer", title: L10n.Places.GobekliTepe.factExcavationTitle, value: L10n.Places.GobekliTepe.factExcavationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.GobekliTepe.factHeritageTitle, value: L10n.Places.GobekliTepe.factHeritageValue)
        ],
        image: .asset(name: "place-gobekli-tepe"),
        imageCredit: L10n.Places.GobekliTepe.imageCredit,
        deepTimeNote: L10n.Places.GobekliTepe.deepTimeNote,
        peopleIds: ["goboklitepeBuilders"],
        peakYears: -9200 ... -8800,
        rediscoveredYear: 1994
    )

    static let jericho = Place(
        id: "jericho",
        name: L10n.Places.Jericho.name,
        subtitle: L10n.Places.Jericho.subtitle,
        summary: L10n.Places.Jericho.summary,
        latitude: 31.8711,
        longitude: 35.4440,
        country: L10n.Places.Jericho.country,
        era: .prePotteryNeolithic,
        kind: .city,
        builtYear: -8000,
        facts: [
            PlaceFact(id: "height", icon: "ruler", title: L10n.Places.Jericho.factHeightTitle, value: L10n.Places.Jericho.factHeightValue),
            PlaceFact(id: "stairs", icon: "stairs", title: L10n.Places.Jericho.factStairsTitle, value: L10n.Places.Jericho.factStairsValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Jericho.factHeritageTitle, value: L10n.Places.Jericho.factHeritageValue)
        ],
        image: .asset(name: "place-jericho"),
        imageCredit: L10n.Places.Jericho.imageCredit,
        deepTimeNote: L10n.Places.Jericho.deepTimeNote,
        peopleIds: ["jerichoVillagers"],
        peakYears: -8000 ... -7000
    )

    static let ggantija = Place(
        id: "ggantija",
        name: L10n.Places.Ggantija.name,
        subtitle: L10n.Places.Ggantija.subtitle,
        summary: L10n.Places.Ggantija.summary,
        latitude: 36.0472,
        longitude: 14.2689,
        country: L10n.Places.Ggantija.country,
        era: .neolithic,
        kind: .temple,
        builtYear: -3600,
        facts: [
            PlaceFact(id: "temples", icon: "square.split.2x1", title: L10n.Places.Ggantija.factTemplesTitle, value: L10n.Places.Ggantija.factTemplesValue),
            PlaceFact(id: "wall", icon: "ruler", title: L10n.Places.Ggantija.factWallTitle, value: L10n.Places.Ggantija.factWallValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Ggantija.factHeritageTitle, value: L10n.Places.Ggantija.factHeritageValue)
        ],
        image: .asset(name: "place-ggantija"),
        imageCredit: L10n.Places.Ggantija.imageCredit,
        deepTimeNote: L10n.Places.Ggantija.deepTimeNote,
        peopleIds: ["maltaTempleBuilders"],
        peakYears: -3600 ... -2500
    )

    static let newgrange = Place(
        id: "newgrange",
        name: L10n.Places.Newgrange.name,
        subtitle: L10n.Places.Newgrange.subtitle,
        summary: L10n.Places.Newgrange.summary,
        latitude: 53.6947,
        longitude: -6.4755,
        country: L10n.Places.Newgrange.country,
        era: .neolithic,
        kind: .tomb,
        builtYear: -3200,
        facts: [
            PlaceFact(id: "mound", icon: "circle.dashed", title: L10n.Places.Newgrange.factMoundTitle, value: L10n.Places.Newgrange.factMoundValue),
            PlaceFact(id: "passage", icon: "ruler", title: L10n.Places.Newgrange.factPassageTitle, value: L10n.Places.Newgrange.factPassageValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Newgrange.factHeritageTitle, value: L10n.Places.Newgrange.factHeritageValue)
        ],
        image: .asset(name: "place-newgrange"),
        imageCredit: L10n.Places.Newgrange.imageCredit,
        deepTimeNote: L10n.Places.Newgrange.deepTimeNote,
        peopleIds: ["boyneFarmers"],
        // Ray 1989, Nature 337: sun leaves the roof-box at azimuth 137°42′ seen from the chamber,
        // lower limb at ~2°11′ above the ridge, i.e. the sun's centre at ~2.2° geometric altitude.
        solarAlignments: [
            SolarAlignment(event: .decemberSolstice, isRising: true, axisAzimuth: 137.7, sightAltitude: 2.2)
        ]
    )

    static let djoser = Place(
        id: "djoser",
        name: L10n.Places.Djoser.name,
        subtitle: L10n.Places.Djoser.subtitle,
        summary: L10n.Places.Djoser.summary,
        latitude: 29.8713,
        longitude: 31.2165,
        country: L10n.Places.Djoser.country,
        era: .oldKingdom,
        kind: .tomb,
        builtYear: -2670,
        facts: [
            PlaceFact(id: "architect", icon: "person.fill", title: L10n.Places.Djoser.factArchitectTitle, value: L10n.Places.Djoser.factArchitectValue),
            PlaceFact(id: "height", icon: "ruler", title: L10n.Places.Djoser.factHeightTitle, value: L10n.Places.Djoser.factHeightValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Djoser.factHeritageTitle, value: L10n.Places.Djoser.factHeritageValue)
        ],
        image: .asset(name: "place-djoser"),
        imageCredit: L10n.Places.Djoser.imageCredit,
        peopleIds: ["egyptians"]
    )

    static let mohenjodaro = Place(
        id: "mohenjodaro",
        name: L10n.Places.MohenjoDaro.name,
        subtitle: L10n.Places.MohenjoDaro.subtitle,
        summary: L10n.Places.MohenjoDaro.summary,
        latitude: 27.3292,
        longitude: 68.1389,
        country: L10n.Places.MohenjoDaro.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -2500,
        // Sources range 1900–1700 BCE (Harappa.com radiocarbon; Britannica, Indus civilization).
        abandonedYear: -1800,
        facts: [
            PlaceFact(id: "landmark", icon: "drop.fill", title: L10n.Places.MohenjoDaro.factLandmarkTitle, value: L10n.Places.MohenjoDaro.factLandmarkValue),
            PlaceFact(id: "rediscovered", icon: "hammer", title: L10n.Places.MohenjoDaro.factRediscoveredTitle, value: L10n.Places.MohenjoDaro.factRediscoveredValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.MohenjoDaro.factHeritageTitle, value: L10n.Places.MohenjoDaro.factHeritageValue)
        ],
        image: .asset(name: "place-mohenjodaro"),
        imageCredit: L10n.Places.MohenjoDaro.imageCredit,
        peopleIds: ["indusPeople"],
        peakYears: -2300 ... -1900,
        rediscoveredYear: 1922
    )

    static let ur = Place(
        id: "ur",
        name: L10n.Places.Ur.name,
        subtitle: L10n.Places.Ur.subtitle,
        summary: L10n.Places.Ur.summary,
        latitude: 30.9626,
        longitude: 46.1031,
        country: L10n.Places.Ur.country,
        era: .bronzeAge,
        kind: .temple,
        builtYear: -2100,
        // Declined after 550 BCE, abandoned c. 500 BCE as the Euphrates shifted (Univ. of Hawaii course notes; Wikipedia).
        abandonedYear: -500,
        facts: [
            PlaceFact(id: "builder", icon: "person.fill", title: L10n.Places.Ur.factBuilderTitle, value: L10n.Places.Ur.factBuilderValue),
            PlaceFact(id: "dedication", icon: "moon.fill", title: L10n.Places.Ur.factDedicationTitle, value: L10n.Places.Ur.factDedicationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Ur.factHeritageTitle, value: L10n.Places.Ur.factHeritageValue)
        ],
        image: .asset(name: "place-ur"),
        imageCredit: L10n.Places.Ur.imageCredit,
        peopleIds: ["sumerians"],
        peakYears: -2100 ... -2000,
        rediscoveredYear: 1854
    )

    static let knossos = Place(
        id: "knossos",
        name: L10n.Places.Knossos.name,
        subtitle: L10n.Places.Knossos.subtitle,
        summary: L10n.Places.Knossos.summary,
        latitude: 35.2980,
        longitude: 25.1632,
        country: L10n.Places.Knossos.country,
        era: .bronzeAge,
        kind: .city,
        builtYear: -1900,
        // Final palace destruction c. 1375 BCE; some scholars argue 1450 or 1300 BCE (World History Encyclopedia; Wikipedia).
        abandonedYear: -1375,
        facts: [
            PlaceFact(id: "culture", icon: "person.3.fill", title: L10n.Places.Knossos.factCultureTitle, value: L10n.Places.Knossos.factCultureValue),
            PlaceFact(id: "excavation", icon: "hammer", title: L10n.Places.Knossos.factExcavationTitle, value: L10n.Places.Knossos.factExcavationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Knossos.factHeritageTitle, value: L10n.Places.Knossos.factHeritageValue)
        ],
        image: .asset(name: "place-knossos"),
        imageCredit: L10n.Places.Knossos.imageCredit,
        peopleIds: ["minoans"],
        peakYears: -1700 ... -1450,
        rediscoveredYear: 1900
    )
}
