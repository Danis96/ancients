//
//  HardcodedPeopleJapanRussia.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of Japan and Russia, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let japanRussiaPeoples: [People] = [
        jomonPeople, yamato, sintashtaPeople, pazyrykPeople
    ]

    static let jomonPeople = People(
        id: "jomon",
        name: L10n.Peoples.Jomon.name,
        subtitle: L10n.Peoples.Jomon.subtitle,
        period: L10n.Peoples.Jomon.period,
        region: L10n.Peoples.Jomon.region,
        summary: L10n.Peoples.Jomon.summary,
        religion: L10n.Peoples.Jomon.religion,
        religionSummary: L10n.Peoples.Jomon.religionSummary,
        religionID: "jomon",
        image: .asset(name: "people-jomon"),
        imageCaption: L10n.Peoples.Jomon.imageCaption,
        imageCredit: "Netherzone, CC BY-SA 4.0"
    )

    static let yamato = People(
        id: "yamato",
        name: L10n.Peoples.Yamato.name,
        subtitle: L10n.Peoples.Yamato.subtitle,
        period: L10n.Peoples.Yamato.period,
        region: L10n.Peoples.Yamato.region,
        summary: L10n.Peoples.Yamato.summary,
        religion: L10n.Peoples.Yamato.religion,
        religionSummary: L10n.Peoples.Yamato.religionSummary,
        religionID: "shinto",
        image: .asset(name: "people-yamato"),
        imageCaption: L10n.Peoples.Yamato.imageCaption,
        imageCredit: "Daderot, CC0"
    )

    static let sintashtaPeople = People(
        id: "sintashta",
        name: L10n.Peoples.Sintashta.name,
        subtitle: L10n.Peoples.Sintashta.subtitle,
        period: L10n.Peoples.Sintashta.period,
        region: L10n.Peoples.Sintashta.region,
        summary: L10n.Peoples.Sintashta.summary,
        religion: L10n.Peoples.Sintashta.religion,
        religionSummary: L10n.Peoples.Sintashta.religionSummary,
        religionID: "sintashta",
        image: .asset(name: "people-sintashta"),
        imageCaption: L10n.Peoples.Sintashta.imageCaption,
        imageCredit: "Лапоть, CC0"
    )

    static let pazyrykPeople = People(
        id: "pazyryk",
        name: L10n.Peoples.Pazyryk.name,
        subtitle: L10n.Peoples.Pazyryk.subtitle,
        period: L10n.Peoples.Pazyryk.period,
        region: L10n.Peoples.Pazyryk.region,
        summary: L10n.Peoples.Pazyryk.summary,
        religion: L10n.Peoples.Pazyryk.religion,
        religionSummary: L10n.Peoples.Pazyryk.religionSummary,
        religionID: "pazyryk",
        image: .asset(name: "people-pazyryk"),
        imageCaption: L10n.Peoples.Pazyryk.imageCaption,
        imageCredit: "Ludvig14, CC BY-SA 4.0"
    )
}
