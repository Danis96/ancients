//
//  HardcodedPeopleAfricaOceania.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of Africa and Oceania, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let africaOceaniaPeoples: [People] = [
        kushites, carthaginians, aksumites, rapaNui
    ]

    static let kushites = People(
        id: "kushites",
        name: L10n.Peoples.Kushites.name,
        subtitle: L10n.Peoples.Kushites.subtitle,
        period: L10n.Peoples.Kushites.period,
        region: L10n.Peoples.Kushites.region,
        summary: L10n.Peoples.Kushites.summary,
        religion: L10n.Peoples.Kushites.religion,
        religionSummary: L10n.Peoples.Kushites.religionSummary,
        religionID: "kushite",
        image: .asset(name: "people-kushites"),
        imageCaption: L10n.Peoples.Kushites.imageCaption,
        imageCredit: "D-Stanley, CC BY 2.0"
    )

    static let carthaginians = People(
        id: "carthaginians",
        name: L10n.Peoples.Carthaginians.name,
        subtitle: L10n.Peoples.Carthaginians.subtitle,
        period: L10n.Peoples.Carthaginians.period,
        region: L10n.Peoples.Carthaginians.region,
        summary: L10n.Peoples.Carthaginians.summary,
        religion: L10n.Peoples.Carthaginians.religion,
        religionSummary: L10n.Peoples.Carthaginians.religionSummary,
        religionID: "punic",
        image: .asset(name: "people-carthaginians"),
        imageCaption: L10n.Peoples.Carthaginians.imageCaption,
        imageCredit: "ukdamian, CC BY-SA 2.0"
    )

    static let aksumites = People(
        id: "aksumites",
        name: L10n.Peoples.Aksumites.name,
        subtitle: L10n.Peoples.Aksumites.subtitle,
        period: L10n.Peoples.Aksumites.period,
        region: L10n.Peoples.Aksumites.region,
        summary: L10n.Peoples.Aksumites.summary,
        religion: L10n.Peoples.Aksumites.religion,
        religionSummary: L10n.Peoples.Aksumites.religionSummary,
        religionID: "aksumite",
        image: .asset(name: "people-aksumites"),
        imageCaption: L10n.Peoples.Aksumites.imageCaption,
        imageCredit: "Walters Art Museum, CC0"
    )

    static let rapaNui = People(
        id: "rapaNui",
        name: L10n.Peoples.RapaNui.name,
        subtitle: L10n.Peoples.RapaNui.subtitle,
        period: L10n.Peoples.RapaNui.period,
        region: L10n.Peoples.RapaNui.region,
        summary: L10n.Peoples.RapaNui.summary,
        religion: L10n.Peoples.RapaNui.religion,
        religionSummary: L10n.Peoples.RapaNui.religionSummary,
        religionID: "rapaNui",
        image: .asset(name: "people-rapanui"),
        imageCaption: L10n.Peoples.RapaNui.imageCaption,
        imageCredit: "Arian Zwegers, CC BY 2.0"
    )
}
