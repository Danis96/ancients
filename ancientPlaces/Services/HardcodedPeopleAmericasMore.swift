//
//  HardcodedPeopleAmericasMore.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of the Americas and the North Atlantic (second batch), linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let moreAmericasPeoples: [People] = [
        zapotecs, chimu, norse, povertyPointPeople
    ]

    static let zapotecs = People(
        id: "zapotecs",
        name: L10n.Peoples.Zapotecs.name,
        subtitle: L10n.Peoples.Zapotecs.subtitle,
        period: L10n.Peoples.Zapotecs.period,
        region: L10n.Peoples.Zapotecs.region,
        summary: L10n.Peoples.Zapotecs.summary,
        religion: L10n.Peoples.Zapotecs.religion,
        religionSummary: L10n.Peoples.Zapotecs.religionSummary,
        religionID: "zapotec",
        image: .asset(name: "people-zapotecs"),
        imageCaption: L10n.Peoples.Zapotecs.imageCaption,
        imageCredit: "Walters Art Museum, public domain"
    )

    static let chimu = People(
        id: "chimu",
        name: L10n.Peoples.Chimu.name,
        subtitle: L10n.Peoples.Chimu.subtitle,
        period: L10n.Peoples.Chimu.period,
        region: L10n.Peoples.Chimu.region,
        summary: L10n.Peoples.Chimu.summary,
        religion: L10n.Peoples.Chimu.religion,
        religionSummary: L10n.Peoples.Chimu.religionSummary,
        religionID: "chimu",
        image: .asset(name: "people-chimu"),
        imageCaption: L10n.Peoples.Chimu.imageCaption,
        imageCredit: "Thad Zajdowicz, CC0"
    )

    static let norse = People(
        id: "norse",
        name: L10n.Peoples.Norse.name,
        subtitle: L10n.Peoples.Norse.subtitle,
        period: L10n.Peoples.Norse.period,
        region: L10n.Peoples.Norse.region,
        summary: L10n.Peoples.Norse.summary,
        religion: L10n.Peoples.Norse.religion,
        religionSummary: L10n.Peoples.Norse.religionSummary,
        religionID: "norse",
        image: .asset(name: "people-norse"),
        imageCaption: L10n.Peoples.Norse.imageCaption,
        imageCredit: "Gregory Matthews, CC BY-SA 3.0"
    )

    static let povertyPointPeople = People(
        id: "povertyPointPeople",
        name: L10n.Peoples.PovertyPointPeople.name,
        subtitle: L10n.Peoples.PovertyPointPeople.subtitle,
        period: L10n.Peoples.PovertyPointPeople.period,
        region: L10n.Peoples.PovertyPointPeople.region,
        summary: L10n.Peoples.PovertyPointPeople.summary,
        religion: L10n.Peoples.PovertyPointPeople.religion,
        religionSummary: L10n.Peoples.PovertyPointPeople.religionSummary,
        religionID: "povertyPoint",
        image: .asset(name: "people-povertyPointPeople"),
        imageCaption: L10n.Peoples.PovertyPointPeople.imageCaption,
        imageCredit: "Jennifer R. Trotter, CC BY-SA 4.0"
    )
}
