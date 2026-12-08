//
//  HardcodedReligionsEuropeAntiquity.swift
//  ancientPlaces
//

import Foundation

/// More built-in religions (Europe).
extension HardcodedPlaceService {
    static let europeAntiquityReligions: [Religion] = [
        greekReligion, romanReligion, carnacReligion, lepenskiVirReligion
    ]

    static let greekReligion = Religion(
        id: "greek",
        name: L10n.Religions.Greek.name,
        tradition: L10n.Peoples.Greeks.religion,
        overview: L10n.Religions.Greek.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Greek.evidenceNote,
        figures: [
            SacredFigure(id: "zeus", name: L10n.Religions.Greek.figureZeusName, role: L10n.Religions.Greek.figureZeusRole, symbol: "cloud.bolt"),
            SacredFigure(id: "athena", name: L10n.Religions.Greek.figureAthenaName, role: L10n.Religions.Greek.figureAthenaRole, symbol: "shield"),
            SacredFigure(id: "apollo", name: L10n.Religions.Greek.figureApolloName, role: L10n.Religions.Greek.figureApolloRole, symbol: "sun.max")
        ],
        practices: [
            ReligiousPractice(id: "sacrifice", symbol: "flame", title: L10n.Religions.Greek.practiceSacrificeTitle, detail: L10n.Religions.Greek.practiceSacrificeDetail),
            ReligiousPractice(id: "oracles", symbol: "bubble.left", title: L10n.Religions.Greek.practiceOraclesTitle, detail: L10n.Religions.Greek.practiceOraclesDetail)
        ],
        afterlife: L10n.Religions.Greek.afterlife,
        established: [L10n.Religions.Greek.established1, L10n.Religions.Greek.established2],
        debated: [L10n.Religions.Greek.debated1, L10n.Religions.Greek.debated2],
        sacredPlaceIds: ["acropolis", "delphi", "olympia", "mycenae", "ephesus", "tiryns", "paestum", "troy"],
        gallery: [
            ReligionImage(id: "erechtheion", image: .asset(name: "religion-greek-erechtheion"), caption: L10n.Religions.Greek.imageErechtheionCaption, credit: "MCAD Library, CC BY 2.0")
        ]
    )

    static let romanReligion = Religion(
        id: "roman",
        name: L10n.Religions.Roman.name,
        tradition: L10n.Peoples.Romans.religion,
        overview: L10n.Religions.Roman.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Roman.evidenceNote,
        figures: [
            SacredFigure(id: "jupiter", name: L10n.Religions.Roman.figureJupiterName, role: L10n.Religions.Roman.figureJupiterRole, symbol: "cloud.bolt"),
            SacredFigure(id: "vesta", name: L10n.Religions.Roman.figureVestaName, role: L10n.Religions.Roman.figureVestaRole, symbol: "flame"),
            SacredFigure(id: "lares", name: L10n.Religions.Roman.figureLaresName, role: L10n.Religions.Roman.figureLaresRole, symbol: "house")
        ],
        practices: [
            ReligiousPractice(id: "augury", symbol: "bird", title: L10n.Religions.Roman.practiceAuguryTitle, detail: L10n.Religions.Roman.practiceAuguryDetail),
            ReligiousPractice(id: "sacrifice", symbol: "drop", title: L10n.Religions.Roman.practiceSacrificeTitle, detail: L10n.Religions.Roman.practiceSacrificeDetail)
        ],
        afterlife: L10n.Religions.Roman.afterlife,
        established: [L10n.Religions.Roman.established1, L10n.Religions.Roman.established2],
        debated: [L10n.Religions.Roman.debated1, L10n.Religions.Roman.debated2],
        sacredPlaceIds: ["pompeii", "baalbek", "leptismagna"],
        gallery: [
            ReligionImage(id: "pantheon", image: .asset(name: "religion-roman-pantheon"), caption: L10n.Religions.Roman.imagePantheonCaption, credit: "j.reed, CC BY-SA 2.0")
        ]
    )

    static let carnacReligion = Religion(
        id: "carnac",
        name: L10n.Religions.Carnac.name,
        tradition: L10n.Peoples.CarnacBuilders.religion,
        overview: L10n.Religions.Carnac.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Carnac.evidenceNote,
        figures: [
            SacredFigure(id: "axe", name: L10n.Religions.Carnac.figureAxeName, role: L10n.Religions.Carnac.figureAxeRole, symbol: "hammer"),
            SacredFigure(id: "ancestors", name: L10n.Religions.Carnac.figureAncestorsName, role: L10n.Religions.Carnac.figureAncestorsRole, symbol: "person.3")
        ],
        practices: [
            ReligiousPractice(id: "rows", symbol: "line.3.horizontal", title: L10n.Religions.Carnac.practiceRowsTitle, detail: L10n.Religions.Carnac.practiceRowsDetail),
            ReligiousPractice(id: "tombs", symbol: "square.3.layers.3d", title: L10n.Religions.Carnac.practiceTombsTitle, detail: L10n.Religions.Carnac.practiceTombsDetail)
        ],
        afterlife: L10n.Religions.Carnac.afterlife,
        established: [L10n.Religions.Carnac.established1, L10n.Religions.Carnac.established2],
        debated: [L10n.Religions.Carnac.debated1, L10n.Religions.Carnac.debated2],
        sacredPlaceIds: ["carnac"],
        gallery: [
            ReligionImage(id: "gavrinis", image: .asset(name: "religion-carnac-gavrinis"), caption: L10n.Religions.Carnac.imageGavrinisCaption, credit: "hape662, CC BY 2.0")
        ]
    )

    static let lepenskiVirReligion = Religion(
        id: "lepenskiVir",
        name: L10n.Religions.LepenskiVir.name,
        tradition: L10n.Peoples.LepenskiVirPeople.religion,
        overview: L10n.Religions.LepenskiVir.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.LepenskiVir.evidenceNote,
        figures: [
            SacredFigure(id: "fishFaces", name: L10n.Religions.LepenskiVir.figureFishFacesName, role: L10n.Religions.LepenskiVir.figureFishFacesRole, symbol: "fish"),
            SacredFigure(id: "foremother", name: L10n.Religions.LepenskiVir.figureForemotherName, role: L10n.Religions.LepenskiVir.figureForemotherRole, symbol: "figure.stand")
        ],
        practices: [
            ReligiousPractice(id: "hearths", symbol: "flame", title: L10n.Religions.LepenskiVir.practiceHearthsTitle, detail: L10n.Religions.LepenskiVir.practiceHearthsDetail),
            ReligiousPractice(id: "burials", symbol: "person.2", title: L10n.Religions.LepenskiVir.practiceBurialsTitle, detail: L10n.Religions.LepenskiVir.practiceBurialsDetail)
        ],
        afterlife: L10n.Religions.LepenskiVir.afterlife,
        established: [L10n.Religions.LepenskiVir.established1, L10n.Religions.LepenskiVir.established2],
        debated: [L10n.Religions.LepenskiVir.debated1, L10n.Religions.LepenskiVir.debated2],
        sacredPlaceIds: ["lepenskivir"],
        gallery: [
            ReligionImage(id: "sculpture", image: .asset(name: "religion-lepenski-vir-sculpture"), caption: L10n.Religions.LepenskiVir.imageSculptureCaption, credit: "Beko, CC BY-SA 4.0")
        ]
    )
}
