//
//  HardcodedPeopleAfricaMediterranean.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of Africa, the Levant and the Mediterranean, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let africaMediterraneanPeoples: [People] = [
        greatZimbabweBuilders, zagwe, palmyrenes
    ]

    static let greatZimbabweBuilders = People(
        id: "greatZimbabweBuilders",
        name: L10n.Peoples.GreatZimbabweBuilders.name,
        subtitle: L10n.Peoples.GreatZimbabweBuilders.subtitle,
        period: L10n.Peoples.GreatZimbabweBuilders.period,
        region: L10n.Peoples.GreatZimbabweBuilders.region,
        summary: L10n.Peoples.GreatZimbabweBuilders.summary,
        religion: L10n.Peoples.GreatZimbabweBuilders.religion,
        religionSummary: L10n.Peoples.GreatZimbabweBuilders.religionSummary,
        religionID: "greatZimbabwe",
        image: .asset(name: "people-greatZimbabweBuilders"),
        imageCaption: L10n.Peoples.GreatZimbabweBuilders.imageCaption,
        imageCredit: "James Theodore Bent, public domain"
    )

    static let zagwe = People(
        id: "zagwe",
        name: L10n.Peoples.Zagwe.name,
        subtitle: L10n.Peoples.Zagwe.subtitle,
        period: L10n.Peoples.Zagwe.period,
        region: L10n.Peoples.Zagwe.region,
        summary: L10n.Peoples.Zagwe.summary,
        religion: L10n.Peoples.Zagwe.religion,
        religionSummary: L10n.Peoples.Zagwe.religionSummary,
        religionID: "ethiopianOrthodox",
        image: .asset(name: "people-zagwe"),
        imageCaption: L10n.Peoples.Zagwe.imageCaption,
        imageCredit: "Anne Saurat, CC BY-SA 3.0 IGO"
    )

    static let palmyrenes = People(
        id: "palmyrenes",
        name: L10n.Peoples.Palmyrenes.name,
        subtitle: L10n.Peoples.Palmyrenes.subtitle,
        period: L10n.Peoples.Palmyrenes.period,
        region: L10n.Peoples.Palmyrenes.region,
        summary: L10n.Peoples.Palmyrenes.summary,
        religion: L10n.Peoples.Palmyrenes.religion,
        religionSummary: L10n.Peoples.Palmyrenes.religionSummary,
        religionID: "palmyrene",
        image: .asset(name: "people-palmyrenes"),
        imageCaption: L10n.Peoples.Palmyrenes.imageCaption,
        imageCredit: "14GTR, CC0"
    )
}
