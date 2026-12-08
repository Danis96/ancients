//
//  HardcodedPeopleAmericas.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of North and South America, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let americasPeoples: [People] = [
        olmecs, teotihuacanos, maya, mississippians, ancestralPuebloans,
        caralPeople, chavinPeople, nasca, tiwanakuPeople, inca
    ]

    static let olmecs = People(
        id: "olmecs",
        name: L10n.Peoples.Olmecs.name,
        subtitle: L10n.Peoples.Olmecs.subtitle,
        period: L10n.Peoples.Olmecs.period,
        region: L10n.Peoples.Olmecs.region,
        summary: L10n.Peoples.Olmecs.summary,
        religion: L10n.Peoples.Olmecs.religion,
        religionSummary: L10n.Peoples.Olmecs.religionSummary,
        religionID: "olmec",
        image: .asset(name: "people-olmecs"),
        imageCaption: L10n.Peoples.Olmecs.imageCaption,
        imageCredit: "Mesoamerican, CC BY-SA 4.0"
    )

    static let teotihuacanos = People(
        id: "teotihuacanos",
        name: L10n.Peoples.Teotihuacanos.name,
        subtitle: L10n.Peoples.Teotihuacanos.subtitle,
        period: L10n.Peoples.Teotihuacanos.period,
        region: L10n.Peoples.Teotihuacanos.region,
        summary: L10n.Peoples.Teotihuacanos.summary,
        religion: L10n.Peoples.Teotihuacanos.religion,
        religionSummary: L10n.Peoples.Teotihuacanos.religionSummary,
        religionID: "teotihuacan",
        image: .asset(name: "people-teotihuacanos"),
        imageCaption: L10n.Peoples.Teotihuacanos.imageCaption,
        imageCredit: "Rama, CC BY-SA 3.0 FR"
    )

    static let maya = People(
        id: "maya",
        name: L10n.Peoples.Maya.name,
        subtitle: L10n.Peoples.Maya.subtitle,
        period: L10n.Peoples.Maya.period,
        region: L10n.Peoples.Maya.region,
        summary: L10n.Peoples.Maya.summary,
        religion: L10n.Peoples.Maya.religion,
        religionSummary: L10n.Peoples.Maya.religionSummary,
        religionID: "maya",
        image: .asset(name: "people-maya"),
        imageCaption: L10n.Peoples.Maya.imageCaption,
        imageCredit: "Joaquin Bravo Contreras, CC BY-SA 2.0"
    )

    static let mississippians = People(
        id: "mississippians",
        name: L10n.Peoples.Mississippians.name,
        subtitle: L10n.Peoples.Mississippians.subtitle,
        period: L10n.Peoples.Mississippians.period,
        region: L10n.Peoples.Mississippians.region,
        summary: L10n.Peoples.Mississippians.summary,
        religion: L10n.Peoples.Mississippians.religion,
        religionSummary: L10n.Peoples.Mississippians.religionSummary,
        religionID: "mississippian",
        image: .asset(name: "people-mississippians"),
        imageCaption: L10n.Peoples.Mississippians.imageCaption,
        imageCredit: "Daderot, CC0"
    )

    static let ancestralPuebloans = People(
        id: "ancestralPuebloans",
        name: L10n.Peoples.AncestralPuebloans.name,
        subtitle: L10n.Peoples.AncestralPuebloans.subtitle,
        period: L10n.Peoples.AncestralPuebloans.period,
        region: L10n.Peoples.AncestralPuebloans.region,
        summary: L10n.Peoples.AncestralPuebloans.summary,
        religion: L10n.Peoples.AncestralPuebloans.religion,
        religionSummary: L10n.Peoples.AncestralPuebloans.religionSummary,
        religionID: "puebloan",
        image: .asset(name: "people-ancestral-puebloans"),
        imageCaption: L10n.Peoples.AncestralPuebloans.imageCaption,
        imageCredit: "Andreas F. Borchert, CC BY-SA 4.0"
    )

    static let caralPeople = People(
        id: "caralPeople",
        name: L10n.Peoples.CaralPeople.name,
        subtitle: L10n.Peoples.CaralPeople.subtitle,
        period: L10n.Peoples.CaralPeople.period,
        region: L10n.Peoples.CaralPeople.region,
        summary: L10n.Peoples.CaralPeople.summary,
        religion: L10n.Peoples.CaralPeople.religion,
        religionSummary: L10n.Peoples.CaralPeople.religionSummary,
        religionID: "caral",
        image: .asset(name: "people-caral"),
        imageCaption: L10n.Peoples.CaralPeople.imageCaption,
        imageCredit: "José Morales, CC BY-SA 4.0"
    )

    static let chavinPeople = People(
        id: "chavinPeople",
        name: L10n.Peoples.ChavinPeople.name,
        subtitle: L10n.Peoples.ChavinPeople.subtitle,
        period: L10n.Peoples.ChavinPeople.period,
        region: L10n.Peoples.ChavinPeople.region,
        summary: L10n.Peoples.ChavinPeople.summary,
        religion: L10n.Peoples.ChavinPeople.religion,
        religionSummary: L10n.Peoples.ChavinPeople.religionSummary,
        religionID: "chavin",
        image: .asset(name: "people-chavin"),
        imageCaption: L10n.Peoples.ChavinPeople.imageCaption,
        imageCredit: "Cbrescia, CC BY-SA 4.0"
    )

    static let nasca = People(
        id: "nasca",
        name: L10n.Peoples.Nasca.name,
        subtitle: L10n.Peoples.Nasca.subtitle,
        period: L10n.Peoples.Nasca.period,
        region: L10n.Peoples.Nasca.region,
        summary: L10n.Peoples.Nasca.summary,
        religion: L10n.Peoples.Nasca.religion,
        religionSummary: L10n.Peoples.Nasca.religionSummary,
        religionID: "nasca",
        image: .asset(name: "people-nasca"),
        imageCaption: L10n.Peoples.Nasca.imageCaption,
        imageCredit: "Walters Art Museum, public domain"
    )

    static let tiwanakuPeople = People(
        id: "tiwanakuPeople",
        name: L10n.Peoples.TiwanakuPeople.name,
        subtitle: L10n.Peoples.TiwanakuPeople.subtitle,
        period: L10n.Peoples.TiwanakuPeople.period,
        region: L10n.Peoples.TiwanakuPeople.region,
        summary: L10n.Peoples.TiwanakuPeople.summary,
        religion: L10n.Peoples.TiwanakuPeople.religion,
        religionSummary: L10n.Peoples.TiwanakuPeople.religionSummary,
        religionID: "tiwanaku",
        image: .asset(name: "people-tiwanaku"),
        imageCaption: L10n.Peoples.TiwanakuPeople.imageCaption,
        imageCredit: "P. Hughes, CC BY 4.0"
    )

    static let inca = People(
        id: "inca",
        name: L10n.Peoples.Inca.name,
        subtitle: L10n.Peoples.Inca.subtitle,
        period: L10n.Peoples.Inca.period,
        region: L10n.Peoples.Inca.region,
        summary: L10n.Peoples.Inca.summary,
        religion: L10n.Peoples.Inca.religion,
        religionSummary: L10n.Peoples.Inca.religionSummary,
        religionID: "inca",
        image: .asset(name: "people-inca"),
        imageCaption: L10n.Peoples.Inca.imageCaption,
        imageCredit: "bobistraveling, CC BY 2.0"
    )
}
