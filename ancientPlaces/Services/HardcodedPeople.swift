//
//  HardcodedPeople.swift
//  ancientPlaces
//

import Foundation

/// Built-in peoples, linked from `Place.peopleIds`.
extension HardcodedPlaceService {
    static let peoples: [People] = [
        egyptians, neolithicBritons, goboklitepeBuilders, jerichoVillagers, maltaTempleBuilders, boyneFarmers, indusPeople, sumerians, minoans
    ] + americasPeoples + europePeoples + asiaPeoples + africaOceaniaPeoples + japanRussiaPeoples
        + africaMediterraneanPeoples + asiaPacificPeoples + moreAmericasPeoples

    static let egyptians = People(
        id: "egyptians",
        name: L10n.Peoples.Egyptians.name,
        subtitle: L10n.Peoples.Egyptians.subtitle,
        period: L10n.Peoples.Egyptians.period,
        region: L10n.Peoples.Egyptians.region,
        summary: L10n.Peoples.Egyptians.summary,
        religion: L10n.Peoples.Egyptians.religion,
        religionSummary: L10n.Peoples.Egyptians.religionSummary,
        religionID: "egyptian",
        image: .asset(name: "people-egyptians"),
        imageCaption: L10n.Peoples.Egyptians.imageCaption,
        imageCredit: "Anonymous, public domain"
    )

    static let neolithicBritons = People(
        id: "neolithicBritons",
        name: L10n.Peoples.NeolithicBritons.name,
        subtitle: L10n.Peoples.NeolithicBritons.subtitle,
        period: L10n.Peoples.NeolithicBritons.period,
        region: L10n.Peoples.NeolithicBritons.region,
        summary: L10n.Peoples.NeolithicBritons.summary,
        religion: L10n.Peoples.NeolithicBritons.religion,
        religionSummary: L10n.Peoples.NeolithicBritons.religionSummary,
        religionID: "neolithicBritons",
        image: .asset(name: "people-neolithic-britons"),
        imageCaption: L10n.Peoples.NeolithicBritons.imageCaption,
        imageCredit: "Mike Pennington, CC BY-SA 2.0"
    )

    static let goboklitepeBuilders = People(
        id: "goboklitepeBuilders",
        name: L10n.Peoples.GobekliTepeBuilders.name,
        subtitle: L10n.Peoples.GobekliTepeBuilders.subtitle,
        period: L10n.Peoples.GobekliTepeBuilders.period,
        region: L10n.Peoples.GobekliTepeBuilders.region,
        summary: L10n.Peoples.GobekliTepeBuilders.summary,
        religion: L10n.Peoples.GobekliTepeBuilders.religion,
        religionSummary: L10n.Peoples.GobekliTepeBuilders.religionSummary,
        religionID: "gobekliTepe",
        image: .asset(name: "people-gobekli-tepe-builders"),
        imageCaption: L10n.Peoples.GobekliTepeBuilders.imageCaption,
        imageCredit: "Zhengan, CC BY-SA 4.0"
    )

    static let jerichoVillagers = People(
        id: "jerichoVillagers",
        name: L10n.Peoples.JerichoVillagers.name,
        subtitle: L10n.Peoples.JerichoVillagers.subtitle,
        period: L10n.Peoples.JerichoVillagers.period,
        region: L10n.Peoples.JerichoVillagers.region,
        summary: L10n.Peoples.JerichoVillagers.summary,
        religion: L10n.Peoples.JerichoVillagers.religion,
        religionSummary: L10n.Peoples.JerichoVillagers.religionSummary,
        religionID: "jericho",
        image: .asset(name: "people-jericho-villagers"),
        imageCaption: L10n.Peoples.JerichoVillagers.imageCaption,
        imageCredit: "Allan Gluck, CC BY-SA 4.0"
    )

    static let maltaTempleBuilders = People(
        id: "maltaTempleBuilders",
        name: L10n.Peoples.MaltaTempleBuilders.name,
        subtitle: L10n.Peoples.MaltaTempleBuilders.subtitle,
        period: L10n.Peoples.MaltaTempleBuilders.period,
        region: L10n.Peoples.MaltaTempleBuilders.region,
        summary: L10n.Peoples.MaltaTempleBuilders.summary,
        religion: L10n.Peoples.MaltaTempleBuilders.religion,
        religionSummary: L10n.Peoples.MaltaTempleBuilders.religionSummary,
        religionID: "malta",
        image: .asset(name: "people-malta-temple-builders"),
        imageCaption: L10n.Peoples.MaltaTempleBuilders.imageCaption,
        imageCredit: "A.-K. D., CC BY-SA 4.0"
    )

    static let boyneFarmers = People(
        id: "boyneFarmers",
        name: L10n.Peoples.BoyneFarmers.name,
        subtitle: L10n.Peoples.BoyneFarmers.subtitle,
        period: L10n.Peoples.BoyneFarmers.period,
        region: L10n.Peoples.BoyneFarmers.region,
        summary: L10n.Peoples.BoyneFarmers.summary,
        religion: L10n.Peoples.BoyneFarmers.religion,
        religionSummary: L10n.Peoples.BoyneFarmers.religionSummary,
        religionID: "boyne",
        image: .asset(name: "people-boyne-farmers"),
        imageCaption: L10n.Peoples.BoyneFarmers.imageCaption,
        imageCredit: "young shanahan, CC BY 2.0"
    )

    static let indusPeople = People(
        id: "indusPeople",
        name: L10n.Peoples.IndusPeople.name,
        subtitle: L10n.Peoples.IndusPeople.subtitle,
        period: L10n.Peoples.IndusPeople.period,
        region: L10n.Peoples.IndusPeople.region,
        summary: L10n.Peoples.IndusPeople.summary,
        religion: L10n.Peoples.IndusPeople.religion,
        religionSummary: L10n.Peoples.IndusPeople.religionSummary,
        religionID: "indus",
        image: .asset(name: "people-indus-people"),
        imageCaption: L10n.Peoples.IndusPeople.imageCaption,
        imageCredit: "Gary Todd, CC0"
    )

    static let sumerians = People(
        id: "sumerians",
        name: L10n.Peoples.Sumerians.name,
        subtitle: L10n.Peoples.Sumerians.subtitle,
        period: L10n.Peoples.Sumerians.period,
        region: L10n.Peoples.Sumerians.region,
        summary: L10n.Peoples.Sumerians.summary,
        religion: L10n.Peoples.Sumerians.religion,
        religionSummary: L10n.Peoples.Sumerians.religionSummary,
        religionID: "sumerian",
        image: .asset(name: "people-sumerians"),
        imageCaption: L10n.Peoples.Sumerians.imageCaption,
        imageCredit: "Unknown author, public domain"
    )

    static let minoans = People(
        id: "minoans",
        name: L10n.Peoples.Minoans.name,
        subtitle: L10n.Peoples.Minoans.subtitle,
        period: L10n.Peoples.Minoans.period,
        region: L10n.Peoples.Minoans.region,
        summary: L10n.Peoples.Minoans.summary,
        religion: L10n.Peoples.Minoans.religion,
        religionSummary: L10n.Peoples.Minoans.religionSummary,
        religionID: "minoan",
        image: .asset(name: "people-minoans"),
        imageCaption: L10n.Peoples.Minoans.imageCaption,
        imageCredit: "C messier, CC BY-SA 4.0"
    )
}
