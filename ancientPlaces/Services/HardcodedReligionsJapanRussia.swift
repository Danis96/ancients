//
//  HardcodedReligionsJapanRussia.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of peoples in Japan and Russia.
extension HardcodedPlaceService {
    static let japanRussiaReligions: [Religion] = [
        jomonReligion, shintoReligion, sintashtaReligion, pazyrykReligion
    ]

    static let jomonReligion = Religion(
        id: "jomon",
        name: L10n.Religions.Jomon.name,
        tradition: L10n.Peoples.Jomon.religion,
        overview: L10n.Religions.Jomon.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Jomon.evidenceNote,
        figures: [
            SacredFigure(id: "dogu", name: L10n.Religions.Jomon.figureDoguName, role: L10n.Religions.Jomon.figureDoguRole, symbol: "figure.stand"),
            SacredFigure(id: "sekibo", name: L10n.Religions.Jomon.figureSekiboName, role: L10n.Religions.Jomon.figureSekiboRole, symbol: "rectangle.portrait"),
            SacredFigure(id: "dead", name: L10n.Religions.Jomon.figureDeadName, role: L10n.Religions.Jomon.figureDeadRole, symbol: "person.3")
        ],
        practices: [
            ReligiousPractice(id: "breaking", symbol: "hammer", title: L10n.Religions.Jomon.practiceBreakingTitle, detail: L10n.Religions.Jomon.practiceBreakingDetail),
            ReligiousPractice(id: "circles", symbol: "circle.dashed", title: L10n.Religions.Jomon.practiceCirclesTitle, detail: L10n.Religions.Jomon.practiceCirclesDetail),
            ReligiousPractice(id: "jars", symbol: "leaf", title: L10n.Religions.Jomon.practiceJarsTitle, detail: L10n.Religions.Jomon.practiceJarsDetail)
        ],
        afterlife: L10n.Religions.Jomon.afterlife,
        established: [L10n.Religions.Jomon.established1, L10n.Religions.Jomon.established2, L10n.Religions.Jomon.established3],
        debated: [L10n.Religions.Jomon.debated1, L10n.Religions.Jomon.debated2, L10n.Religions.Jomon.debated3],
        sacredPlaceIds: ["sannaimaruyama"],
        gallery: [
            ReligionImage(id: "dogu", image: .asset(name: "religion-jomon-dogu"), caption: L10n.Religions.Jomon.imageDoguCaption, credit: "World Imaging, CC BY-SA 3.0"),
            ReligionImage(id: "crossDogu", image: .asset(name: "religion-jomon-cross-dogu"), caption: L10n.Religions.Jomon.imageCrossDoguCaption, credit: "掬茶, CC BY-SA 4.0")
        ]
    )

    static let shintoReligion = Religion(
        id: "shinto",
        name: L10n.Religions.Shinto.name,
        tradition: L10n.Peoples.Yamato.religion,
        overview: L10n.Religions.Shinto.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Shinto.evidenceNote,
        figures: [
            SacredFigure(id: "amaterasu", name: L10n.Religions.Shinto.figureAmaterasuName, role: L10n.Religions.Shinto.figureAmaterasuRole, symbol: "sun.max"),
            SacredFigure(id: "susanoo", name: L10n.Religions.Shinto.figureSusanooName, role: L10n.Religions.Shinto.figureSusanooRole, symbol: "wind"),
            SacredFigure(id: "okuninushi", name: L10n.Religions.Shinto.figureOkuninushiName, role: L10n.Religions.Shinto.figureOkuninushiRole, symbol: "leaf")
        ],
        practices: [
            ReligiousPractice(id: "purification", symbol: "drop", title: L10n.Religions.Shinto.practicePurificationTitle, detail: L10n.Religions.Shinto.practicePurificationDetail),
            ReligiousPractice(id: "renewal", symbol: "arrow.triangle.2.circlepath", title: L10n.Religions.Shinto.practiceRenewalTitle, detail: L10n.Religions.Shinto.practiceRenewalDetail),
            ReligiousPractice(id: "offerings", symbol: "fork.knife", title: L10n.Religions.Shinto.practiceOfferingsTitle, detail: L10n.Religions.Shinto.practiceOfferingsDetail)
        ],
        afterlife: L10n.Religions.Shinto.afterlife,
        established: [L10n.Religions.Shinto.established1, L10n.Religions.Shinto.established2, L10n.Religions.Shinto.established3],
        debated: [L10n.Religions.Shinto.debated1, L10n.Religions.Shinto.debated2, L10n.Religions.Shinto.debated3],
        sacredPlaceIds: ["ise"],
        gallery: [
            ReligionImage(id: "izumo", image: .asset(name: "religion-yamato-izumo"), caption: L10n.Religions.Shinto.imageIzumoCaption, credit: "663highland, CC BY 2.5")
        ]
    )

    static let sintashtaReligion = Religion(
        id: "sintashta",
        name: L10n.Religions.Sintashta.name,
        tradition: L10n.Peoples.Sintashta.religion,
        overview: L10n.Religions.Sintashta.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Sintashta.evidenceNote,
        figures: [
            SacredFigure(id: "horse", name: L10n.Religions.Sintashta.figureHorseName, role: L10n.Religions.Sintashta.figureHorseRole, symbol: "figure.equestrian.sports"),
            SacredFigure(id: "fire", name: L10n.Religions.Sintashta.figureFireName, role: L10n.Religions.Sintashta.figureFireRole, symbol: "flame"),
            SacredFigure(id: "ancestors", name: L10n.Religions.Sintashta.figureAncestorsName, role: L10n.Religions.Sintashta.figureAncestorsRole, symbol: "person.3")
        ],
        practices: [
            ReligiousPractice(id: "horseSacrifice", symbol: "figure.equestrian.sports", title: L10n.Religions.Sintashta.practiceHorseSacrificeTitle, detail: L10n.Religions.Sintashta.practiceHorseSacrificeDetail),
            ReligiousPractice(id: "feasts", symbol: "fork.knife", title: L10n.Religions.Sintashta.practiceFeastsTitle, detail: L10n.Religions.Sintashta.practiceFeastsDetail)
        ],
        afterlife: L10n.Religions.Sintashta.afterlife,
        established: [L10n.Religions.Sintashta.established1, L10n.Religions.Sintashta.established2],
        debated: [L10n.Religions.Sintashta.debated1, L10n.Religions.Sintashta.debated2],
        sacredPlaceIds: ["arkaim"],
        gallery: [
            ReligionImage(id: "mace", image: .asset(name: "religion-sintashta-mace"), caption: L10n.Religions.Sintashta.imageMaceCaption, credit: "Лапоть, CC0")
        ]
    )

    static let pazyrykReligion = Religion(
        id: "pazyryk",
        name: L10n.Religions.Pazyryk.name,
        tradition: L10n.Peoples.Pazyryk.religion,
        overview: L10n.Religions.Pazyryk.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Pazyryk.evidenceNote,
        figures: [
            SacredFigure(id: "seatedFigure", name: L10n.Religions.Pazyryk.figureSeatedFigureName, role: L10n.Religions.Pazyryk.figureSeatedFigureRole, symbol: "person.crop.square"),
            SacredFigure(id: "griffin", name: L10n.Religions.Pazyryk.figureGriffinName, role: L10n.Religions.Pazyryk.figureGriffinRole, symbol: "bird"),
            SacredFigure(id: "animals", name: L10n.Religions.Pazyryk.figureAnimalsName, role: L10n.Religions.Pazyryk.figureAnimalsRole, symbol: "pawprint")
        ],
        practices: [
            ReligiousPractice(id: "horses", symbol: "figure.equestrian.sports", title: L10n.Religions.Pazyryk.practiceHorsesTitle, detail: L10n.Religions.Pazyryk.practiceHorsesDetail),
            ReligiousPractice(id: "hemp", symbol: "flame", title: L10n.Religions.Pazyryk.practiceHempTitle, detail: L10n.Religions.Pazyryk.practiceHempDetail),
            ReligiousPractice(id: "tattoos", symbol: "paintbrush", title: L10n.Religions.Pazyryk.practiceTattoosTitle, detail: L10n.Religions.Pazyryk.practiceTattoosDetail)
        ],
        afterlife: L10n.Religions.Pazyryk.afterlife,
        established: [L10n.Religions.Pazyryk.established1, L10n.Religions.Pazyryk.established2, L10n.Religions.Pazyryk.established3],
        debated: [L10n.Religions.Pazyryk.debated1, L10n.Religions.Pazyryk.debated2],
        sacredPlaceIds: ["pazyryk"],
        gallery: [
            ReligionImage(id: "felt", image: .asset(name: "religion-pazyryk-felt"), caption: L10n.Religions.Pazyryk.imageFeltCaption, credit: "Public domain"),
            ReligionImage(id: "creature", image: .asset(name: "religion-pazyryk-hermitage"), caption: L10n.Religions.Pazyryk.imageCreatureCaption, credit: "State Hermitage Museum, CC0")
        ]
    )
}
