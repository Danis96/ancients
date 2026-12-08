//
//  HardcodedPeopleAsiaPacific.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of Asia and the Pacific, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let asiaPacificPeoples: [People] = [
        pagan, rashtrakutas, tang, silla, cham, saudeleur, gunditjmara
    ]

    static let pagan = People(
        id: "pagan",
        name: L10n.Peoples.Pagan.name,
        subtitle: L10n.Peoples.Pagan.subtitle,
        period: L10n.Peoples.Pagan.period,
        region: L10n.Peoples.Pagan.region,
        summary: L10n.Peoples.Pagan.summary,
        religion: L10n.Peoples.Pagan.religion,
        religionSummary: L10n.Peoples.Pagan.religionSummary,
        religionID: "buddhism",
        image: .asset(name: "people-pagan"),
        imageCaption: L10n.Peoples.Pagan.imageCaption,
        imageCredit: "Vyacheslav Argenberg, CC BY 4.0"
    )

    static let rashtrakutas = People(
        id: "rashtrakutas",
        name: L10n.Peoples.Rashtrakutas.name,
        subtitle: L10n.Peoples.Rashtrakutas.subtitle,
        period: L10n.Peoples.Rashtrakutas.period,
        region: L10n.Peoples.Rashtrakutas.region,
        summary: L10n.Peoples.Rashtrakutas.summary,
        religion: L10n.Peoples.Rashtrakutas.religion,
        religionSummary: L10n.Peoples.Rashtrakutas.religionSummary,
        religionID: "hinduism",
        image: .asset(name: "people-rashtrakutas"),
        imageCaption: L10n.Peoples.Rashtrakutas.imageCaption,
        imageCredit: "Hiroki Ogawa, CC BY 3.0"
    )

    static let tang = People(
        id: "tang",
        name: L10n.Peoples.Tang.name,
        subtitle: L10n.Peoples.Tang.subtitle,
        period: L10n.Peoples.Tang.period,
        region: L10n.Peoples.Tang.region,
        summary: L10n.Peoples.Tang.summary,
        religion: L10n.Peoples.Tang.religion,
        religionSummary: L10n.Peoples.Tang.religionSummary,
        religionID: "buddhism",
        image: .asset(name: "people-tang"),
        imageCaption: L10n.Peoples.Tang.imageCaption,
        imageCredit: "Public domain"
    )

    static let silla = People(
        id: "silla",
        name: L10n.Peoples.Silla.name,
        subtitle: L10n.Peoples.Silla.subtitle,
        period: L10n.Peoples.Silla.period,
        region: L10n.Peoples.Silla.region,
        summary: L10n.Peoples.Silla.summary,
        religion: L10n.Peoples.Silla.religion,
        religionSummary: L10n.Peoples.Silla.religionSummary,
        religionID: "buddhism",
        image: .asset(name: "people-silla"),
        imageCaption: L10n.Peoples.Silla.imageCaption,
        imageCredit: "Gary Todd, CC0"
    )

    static let cham = People(
        id: "cham",
        name: L10n.Peoples.Cham.name,
        subtitle: L10n.Peoples.Cham.subtitle,
        period: L10n.Peoples.Cham.period,
        region: L10n.Peoples.Cham.region,
        summary: L10n.Peoples.Cham.summary,
        religion: L10n.Peoples.Cham.religion,
        religionSummary: L10n.Peoples.Cham.religionSummary,
        religionID: "hinduism",
        image: .asset(name: "people-cham"),
        imageCaption: L10n.Peoples.Cham.imageCaption,
        imageCredit: "Ms Sarah Welch, CC0"
    )

    static let saudeleur = People(
        id: "saudeleur",
        name: L10n.Peoples.Saudeleur.name,
        subtitle: L10n.Peoples.Saudeleur.subtitle,
        period: L10n.Peoples.Saudeleur.period,
        region: L10n.Peoples.Saudeleur.region,
        summary: L10n.Peoples.Saudeleur.summary,
        religion: L10n.Peoples.Saudeleur.religion,
        religionSummary: L10n.Peoples.Saudeleur.religionSummary,
        religionID: "pohnpeian",
        image: .asset(name: "people-saudeleur"),
        imageCaption: L10n.Peoples.Saudeleur.imageCaption,
        imageCredit: "Luigi Guarino, CC BY 2.0"
    )

    static let gunditjmara = People(
        id: "gunditjmara",
        name: L10n.Peoples.Gunditjmara.name,
        subtitle: L10n.Peoples.Gunditjmara.subtitle,
        period: L10n.Peoples.Gunditjmara.period,
        region: L10n.Peoples.Gunditjmara.region,
        summary: L10n.Peoples.Gunditjmara.summary,
        religion: L10n.Peoples.Gunditjmara.religion,
        religionSummary: L10n.Peoples.Gunditjmara.religionSummary,
        religionID: "gunditjmara",
        image: .asset(name: "people-gunditjmara"),
        imageCaption: L10n.Peoples.Gunditjmara.imageCaption,
        imageCredit: "Dhx1, CC0"
    )
}
