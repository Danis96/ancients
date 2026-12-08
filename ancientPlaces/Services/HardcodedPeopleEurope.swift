//
//  HardcodedPeopleEurope.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of Europe, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let europePeoples: [People] = [
        mycenaeans, greeks, romans, carnacBuilders, lepenskiVirPeople
    ]

    static let mycenaeans = People(
        id: "mycenaeans",
        name: L10n.Peoples.Mycenaeans.name,
        subtitle: L10n.Peoples.Mycenaeans.subtitle,
        period: L10n.Peoples.Mycenaeans.period,
        region: L10n.Peoples.Mycenaeans.region,
        summary: L10n.Peoples.Mycenaeans.summary,
        religion: L10n.Peoples.Mycenaeans.religion,
        religionSummary: L10n.Peoples.Mycenaeans.religionSummary,
        religionID: "greek",
        image: .asset(name: "people-mycenaeans"),
        imageCaption: L10n.Peoples.Mycenaeans.imageCaption,
        imageCredit: "Gary Lee Todd, CC0"
    )

    static let greeks = People(
        id: "greeks",
        name: L10n.Peoples.Greeks.name,
        subtitle: L10n.Peoples.Greeks.subtitle,
        period: L10n.Peoples.Greeks.period,
        region: L10n.Peoples.Greeks.region,
        summary: L10n.Peoples.Greeks.summary,
        religion: L10n.Peoples.Greeks.religion,
        religionSummary: L10n.Peoples.Greeks.religionSummary,
        religionID: "greek",
        image: .asset(name: "people-greeks"),
        imageCaption: L10n.Peoples.Greeks.imageCaption,
        imageCredit: "Following Hadrian, CC BY-SA 2.0"
    )

    static let romans = People(
        id: "romans",
        name: L10n.Peoples.Romans.name,
        subtitle: L10n.Peoples.Romans.subtitle,
        period: L10n.Peoples.Romans.period,
        region: L10n.Peoples.Romans.region,
        summary: L10n.Peoples.Romans.summary,
        religion: L10n.Peoples.Romans.religion,
        religionSummary: L10n.Peoples.Romans.religionSummary,
        religionID: "roman",
        image: .asset(name: "people-romans"),
        imageCaption: L10n.Peoples.Romans.imageCaption,
        imageCredit: "TyB, CC BY 2.0"
    )

    static let carnacBuilders = People(
        id: "carnacBuilders",
        name: L10n.Peoples.CarnacBuilders.name,
        subtitle: L10n.Peoples.CarnacBuilders.subtitle,
        period: L10n.Peoples.CarnacBuilders.period,
        region: L10n.Peoples.CarnacBuilders.region,
        summary: L10n.Peoples.CarnacBuilders.summary,
        religion: L10n.Peoples.CarnacBuilders.religion,
        religionSummary: L10n.Peoples.CarnacBuilders.religionSummary,
        religionID: "carnac",
        image: .asset(name: "people-carnac-builders"),
        imageCaption: L10n.Peoples.CarnacBuilders.imageCaption,
        imageCredit: "hape662, CC BY 2.0"
    )

    static let lepenskiVirPeople = People(
        id: "lepenskiVirPeople",
        name: L10n.Peoples.LepenskiVirPeople.name,
        subtitle: L10n.Peoples.LepenskiVirPeople.subtitle,
        period: L10n.Peoples.LepenskiVirPeople.period,
        region: L10n.Peoples.LepenskiVirPeople.region,
        summary: L10n.Peoples.LepenskiVirPeople.summary,
        religion: L10n.Peoples.LepenskiVirPeople.religion,
        religionSummary: L10n.Peoples.LepenskiVirPeople.religionSummary,
        religionID: "lepenskiVir",
        image: .asset(name: "people-lepenski-vir"),
        imageCaption: L10n.Peoples.LepenskiVirPeople.imageCaption,
        imageCredit: "Ted Potters, public domain"
    )
}
