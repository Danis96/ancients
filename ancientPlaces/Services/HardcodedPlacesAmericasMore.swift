//
//  HardcodedPlacesAmericasMore.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in the Americas, added in the second batch.
extension HardcodedPlaceService {
    static let moreAmericasPlaces: [Place] = [
        montealban, chanchan, copan, lanseauxmeadows, povertypoint
    ]

    static let montealban = Place(
        id: "montealban",
        name: L10n.Places.MonteAlban.name,
        subtitle: L10n.Places.MonteAlban.subtitle,
        summary: L10n.Places.MonteAlban.summary,
        latitude: 17.0436,
        longitude: -96.7678,
        country: L10n.Places.MonteAlban.country,
        era: .formative,
        kind: .city,
        // Founded c. 500 BCE (INAH). End dates range from 850 to 1000 CE, so no end year.
        builtYear: -500,
        facts: [
            PlaceFact(id: "danzantes", icon: "figure.dance", title: L10n.Places.MonteAlban.factDanzantesTitle, value: L10n.Places.MonteAlban.factDanzantesValue),
            PlaceFact(id: "tomb", icon: "sparkles", title: L10n.Places.MonteAlban.factTombTitle, value: L10n.Places.MonteAlban.factTombValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.MonteAlban.factHeritageTitle, value: L10n.Places.MonteAlban.factHeritageValue)
        ],
        image: .asset(name: "place-montealban"),
        imageCredit: L10n.Places.MonteAlban.imageCredit,
        peopleIds: ["zapotecs"],
        peakYears: 250...700
    )

    static let chanchan = Place(
        id: "chanchan",
        name: L10n.Places.ChanChan.name,
        subtitle: L10n.Places.ChanChan.subtitle,
        summary: L10n.Places.ChanChan.summary,
        latitude: -8.1061,
        longitude: -79.0747,
        country: L10n.Places.ChanChan.country,
        era: .classic,
        kind: .city,
        // Built from c. 850 CE (later dates also proposed). Conquered by the Incas c. 1470, not abandoned at once.
        builtYear: 850,
        facts: [
            PlaceFact(id: "adobe", icon: "square.grid.3x3", title: L10n.Places.ChanChan.factAdobeTitle, value: L10n.Places.ChanChan.factAdobeValue),
            PlaceFact(id: "conquest", icon: "shield", title: L10n.Places.ChanChan.factConquestTitle, value: L10n.Places.ChanChan.factConquestValue),
            PlaceFact(id: "heritage", icon: "exclamationmark.triangle", title: L10n.Places.ChanChan.factHeritageTitle, value: L10n.Places.ChanChan.factHeritageValue)
        ],
        image: .asset(name: "place-chanchan"),
        imageCredit: L10n.Places.ChanChan.imageCredit,
        peopleIds: ["chimu"],
        peakYears: 1300...1470
    )

    static let copan = Place(
        id: "copan",
        name: L10n.Places.Copan.name,
        subtitle: L10n.Places.Copan.subtitle,
        summary: L10n.Places.Copan.summary,
        latitude: 14.8403,
        longitude: -89.1422,
        country: L10n.Places.Copan.country,
        era: .classic,
        kind: .city,
        // Dynasty founded by Yax K'uk' Mo' in 426/427. Gradual decline in the 9th-10th century, so no end year.
        builtYear: 426,
        facts: [
            PlaceFact(id: "stairway", icon: "stairs", title: L10n.Places.Copan.factStairwayTitle, value: L10n.Places.Copan.factStairwayValue),
            PlaceFact(id: "kings", icon: "crown", title: L10n.Places.Copan.factKingsTitle, value: L10n.Places.Copan.factKingsValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Copan.factHeritageTitle, value: L10n.Places.Copan.factHeritageValue)
        ],
        image: .asset(name: "place-copan"),
        imageCredit: L10n.Places.Copan.imageCredit,
        peopleIds: ["maya"],
        peakYears: 600...800
    )

    static let lanseauxmeadows = Place(
        id: "lanseauxmeadows",
        name: L10n.Places.LAnseAuxMeadows.name,
        subtitle: L10n.Places.LAnseAuxMeadows.subtitle,
        summary: L10n.Places.LAnseAuxMeadows.summary,
        latitude: 51.5957,
        longitude: -55.5331,
        country: L10n.Places.LAnseAuxMeadows.country,
        era: .medieval,
        kind: .city,
        // Nature 2021: wood felled in 1021, dated by the 993 CE radiocarbon spike. Used only briefly.
        builtYear: 1021,
        facts: [
            PlaceFact(id: "dated", icon: "calendar", title: L10n.Places.LAnseAuxMeadows.factDatedTitle, value: L10n.Places.LAnseAuxMeadows.factDatedValue),
            PlaceFact(id: "houses", icon: "house", title: L10n.Places.LAnseAuxMeadows.factHousesTitle, value: L10n.Places.LAnseAuxMeadows.factHousesValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.LAnseAuxMeadows.factHeritageTitle, value: L10n.Places.LAnseAuxMeadows.factHeritageValue)
        ],
        image: .asset(name: "place-lanseauxmeadows"),
        imageCredit: L10n.Places.LAnseAuxMeadows.imageCredit,
        peopleIds: ["norse"]
    )

    static let povertypoint = Place(
        id: "povertypoint",
        name: L10n.Places.PovertyPoint.name,
        subtitle: L10n.Places.PovertyPoint.subtitle,
        summary: L10n.Places.PovertyPoint.summary,
        latitude: 32.6369,
        longitude: -91.4074,
        country: L10n.Places.PovertyPoint.country,
        era: .lateArchaic,
        kind: .monument,
        // UNESCO: built c. 1700-1100 BCE.
        builtYear: -1700,
        abandonedYear: -1100,
        facts: [
            PlaceFact(id: "ridges", icon: "circle.dashed", title: L10n.Places.PovertyPoint.factRidgesTitle, value: L10n.Places.PovertyPoint.factRidgesValue),
            PlaceFact(id: "mound", icon: "mountain.2", title: L10n.Places.PovertyPoint.factMoundTitle, value: L10n.Places.PovertyPoint.factMoundValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.PovertyPoint.factHeritageTitle, value: L10n.Places.PovertyPoint.factHeritageValue)
        ],
        image: .asset(name: "place-povertypoint"),
        imageCredit: L10n.Places.PovertyPoint.imageCredit,
        peopleIds: ["povertyPointPeople"]
    )
}
