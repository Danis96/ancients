//
//  HardcodedPeopleAsia.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples of Asia, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let asiaPeoples: [People] = [
        persians, nabataeans, babylonians, catalhoyukPeople, hittites, qin, shang, khmer, shailendra, mauryans, sinhalese
    ]

    static let persians = People(
        id: "persians",
        name: L10n.Peoples.Persians.name,
        subtitle: L10n.Peoples.Persians.subtitle,
        period: L10n.Peoples.Persians.period,
        region: L10n.Peoples.Persians.region,
        summary: L10n.Peoples.Persians.summary,
        religion: L10n.Peoples.Persians.religion,
        religionSummary: L10n.Peoples.Persians.religionSummary,
        religionID: "persian",
        image: .asset(name: "people-persians"),
        imageCaption: L10n.Peoples.Persians.imageCaption,
        imageCredit: "A.Davey, CC BY 2.0"
    )

    static let nabataeans = People(
        id: "nabataeans",
        name: L10n.Peoples.Nabataeans.name,
        subtitle: L10n.Peoples.Nabataeans.subtitle,
        period: L10n.Peoples.Nabataeans.period,
        region: L10n.Peoples.Nabataeans.region,
        summary: L10n.Peoples.Nabataeans.summary,
        religion: L10n.Peoples.Nabataeans.religion,
        religionSummary: L10n.Peoples.Nabataeans.religionSummary,
        religionID: "nabataean",
        image: .asset(name: "people-nabataeans"),
        imageCaption: L10n.Peoples.Nabataeans.imageCaption,
        imageCredit: "Following Hadrian, CC BY-SA 2.0"
    )

    static let babylonians = People(
        id: "babylonians",
        name: L10n.Peoples.Babylonians.name,
        subtitle: L10n.Peoples.Babylonians.subtitle,
        period: L10n.Peoples.Babylonians.period,
        region: L10n.Peoples.Babylonians.region,
        summary: L10n.Peoples.Babylonians.summary,
        religion: L10n.Peoples.Babylonians.religion,
        religionSummary: L10n.Peoples.Babylonians.religionSummary,
        religionID: "babylonian",
        image: .asset(name: "people-babylonians"),
        imageCaption: L10n.Peoples.Babylonians.imageCaption,
        imageCredit: "waitscm, CC BY 2.0"
    )

    static let catalhoyukPeople = People(
        id: "catalhoyukPeople",
        name: L10n.Peoples.CatalhoyukPeople.name,
        subtitle: L10n.Peoples.CatalhoyukPeople.subtitle,
        period: L10n.Peoples.CatalhoyukPeople.period,
        region: L10n.Peoples.CatalhoyukPeople.region,
        summary: L10n.Peoples.CatalhoyukPeople.summary,
        religion: L10n.Peoples.CatalhoyukPeople.religion,
        religionSummary: L10n.Peoples.CatalhoyukPeople.religionSummary,
        religionID: "catalhoyuk",
        image: .asset(name: "people-catalhoyuk"),
        imageCaption: L10n.Peoples.CatalhoyukPeople.imageCaption,
        imageCredit: "brewbooks, CC BY-SA 2.0"
    )

    static let hittites = People(
        id: "hittites",
        name: L10n.Peoples.Hittites.name,
        subtitle: L10n.Peoples.Hittites.subtitle,
        period: L10n.Peoples.Hittites.period,
        region: L10n.Peoples.Hittites.region,
        summary: L10n.Peoples.Hittites.summary,
        religion: L10n.Peoples.Hittites.religion,
        religionSummary: L10n.Peoples.Hittites.religionSummary,
        religionID: "hittite",
        image: .asset(name: "people-hittites"),
        imageCaption: L10n.Peoples.Hittites.imageCaption,
        imageCredit: "Following Hadrian, CC BY-SA 2.0"
    )

    static let qin = People(
        id: "qin",
        name: L10n.Peoples.Qin.name,
        subtitle: L10n.Peoples.Qin.subtitle,
        period: L10n.Peoples.Qin.period,
        region: L10n.Peoples.Qin.region,
        summary: L10n.Peoples.Qin.summary,
        religion: L10n.Peoples.Qin.religion,
        religionSummary: L10n.Peoples.Qin.religionSummary,
        religionID: "earlyChinese",
        image: .asset(name: "people-qin"),
        imageCaption: L10n.Peoples.Qin.imageCaption,
        imageCredit: "akasped, CC BY 2.0"
    )

    static let shang = People(
        id: "shang",
        name: L10n.Peoples.Shang.name,
        subtitle: L10n.Peoples.Shang.subtitle,
        period: L10n.Peoples.Shang.period,
        region: L10n.Peoples.Shang.region,
        summary: L10n.Peoples.Shang.summary,
        religion: L10n.Peoples.Shang.religion,
        religionSummary: L10n.Peoples.Shang.religionSummary,
        religionID: "earlyChinese",
        image: .asset(name: "people-shang"),
        imageCaption: L10n.Peoples.Shang.imageCaption,
        imageCredit: "Gary Lee Todd, public domain"
    )

    static let khmer = People(
        id: "khmer",
        name: L10n.Peoples.Khmer.name,
        subtitle: L10n.Peoples.Khmer.subtitle,
        period: L10n.Peoples.Khmer.period,
        region: L10n.Peoples.Khmer.region,
        summary: L10n.Peoples.Khmer.summary,
        religion: L10n.Peoples.Khmer.religion,
        religionSummary: L10n.Peoples.Khmer.religionSummary,
        religionID: "khmer",
        image: .asset(name: "people-khmer"),
        imageCaption: L10n.Peoples.Khmer.imageCaption,
        imageCredit: "PiktourUK, CC BY 2.0"
    )

    static let shailendra = People(
        id: "shailendra",
        name: L10n.Peoples.Shailendra.name,
        subtitle: L10n.Peoples.Shailendra.subtitle,
        period: L10n.Peoples.Shailendra.period,
        region: L10n.Peoples.Shailendra.region,
        summary: L10n.Peoples.Shailendra.summary,
        religion: L10n.Peoples.Shailendra.religion,
        religionSummary: L10n.Peoples.Shailendra.religionSummary,
        religionID: "buddhism",
        image: .asset(name: "people-shailendra"),
        imageCaption: L10n.Peoples.Shailendra.imageCaption,
        imageCredit: "Andrea Kirkby, CC BY-SA 2.0"
    )

    static let mauryans = People(
        id: "mauryans",
        name: L10n.Peoples.Mauryans.name,
        subtitle: L10n.Peoples.Mauryans.subtitle,
        period: L10n.Peoples.Mauryans.period,
        region: L10n.Peoples.Mauryans.region,
        summary: L10n.Peoples.Mauryans.summary,
        religion: L10n.Peoples.Mauryans.religion,
        religionSummary: L10n.Peoples.Mauryans.religionSummary,
        religionID: "buddhism",
        image: .asset(name: "people-mauryans"),
        imageCaption: L10n.Peoples.Mauryans.imageCaption,
        imageCredit: "joegoauk73, CC BY-SA 2.0"
    )

    static let sinhalese = People(
        id: "sinhalese",
        name: L10n.Peoples.Sinhalese.name,
        subtitle: L10n.Peoples.Sinhalese.subtitle,
        period: L10n.Peoples.Sinhalese.period,
        region: L10n.Peoples.Sinhalese.region,
        summary: L10n.Peoples.Sinhalese.summary,
        religion: L10n.Peoples.Sinhalese.religion,
        religionSummary: L10n.Peoples.Sinhalese.religionSummary,
        religionID: "buddhism",
        image: .asset(name: "people-sinhalese"),
        imageCaption: L10n.Peoples.Sinhalese.imageCaption,
        imageCredit: "ciamabue, CC BY 2.0"
    )
}
