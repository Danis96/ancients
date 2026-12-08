//
//  HardcodedReligionsAfricaMediterranean.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of Africa, the Levant and the Mediterranean.
extension HardcodedPlaceService {
    static let africaMediterraneanReligions: [Religion] = [
        greatZimbabweReligion, ethiopianOrthodoxReligion, palmyreneReligion
    ]

    static let greatZimbabweReligion = Religion(
        id: "greatZimbabwe",
        name: L10n.Religions.GreatZimbabwe.name,
        tradition: L10n.Peoples.GreatZimbabweBuilders.religion,
        overview: L10n.Religions.GreatZimbabwe.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.GreatZimbabwe.evidenceNote,
        figures: [
            SacredFigure(id: "zimbabweBirds", name: L10n.Religions.GreatZimbabwe.figureZimbabweBirdsName, role: L10n.Religions.GreatZimbabwe.figureZimbabweBirdsRole, symbol: "bird"),
            SacredFigure(id: "ancestors", name: L10n.Religions.GreatZimbabwe.figureAncestorsName, role: L10n.Religions.GreatZimbabwe.figureAncestorsRole, symbol: "person.2")
        ],
        practices: [
            ReligiousPractice(id: "hill", symbol: "mountain.2", title: L10n.Religions.GreatZimbabwe.practiceHillTitle, detail: L10n.Religions.GreatZimbabwe.practiceHillDetail),
            ReligiousPractice(id: "mediums", symbol: "waveform", title: L10n.Religions.GreatZimbabwe.practiceMediumsTitle, detail: L10n.Religions.GreatZimbabwe.practiceMediumsDetail)
        ],
        afterlife: L10n.Religions.GreatZimbabwe.afterlife,
        established: [L10n.Religions.GreatZimbabwe.established1, L10n.Religions.GreatZimbabwe.established2],
        debated: [L10n.Religions.GreatZimbabwe.debated1, L10n.Religions.GreatZimbabwe.debated2],
        sacredPlaceIds: ["greatzimbabwe"],
        gallery: [
            ReligionImage(id: "enclosure", image: .asset(name: "place-greatzimbabwe"), caption: L10n.Religions.GreatZimbabwe.imageEnclosureCaption, credit: "Andrew Moore, CC BY-SA 2.0")
        ]
    )

    static let ethiopianOrthodoxReligion = Religion(
        id: "ethiopianOrthodox",
        name: L10n.Religions.EthiopianOrthodox.name,
        tradition: L10n.Peoples.Zagwe.religion,
        overview: L10n.Religions.EthiopianOrthodox.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.EthiopianOrthodox.evidenceNote,
        figures: [
            SacredFigure(id: "christ", name: L10n.Religions.EthiopianOrthodox.figureChristName, role: L10n.Religions.EthiopianOrthodox.figureChristRole, symbol: "cross"),
            SacredFigure(id: "mary", name: L10n.Religions.EthiopianOrthodox.figureMaryName, role: L10n.Religions.EthiopianOrthodox.figureMaryRole, symbol: "heart")
        ],
        practices: [
            ReligiousPractice(id: "timkat", symbol: "drop", title: L10n.Religions.EthiopianOrthodox.practiceTimkatTitle, detail: L10n.Religions.EthiopianOrthodox.practiceTimkatDetail),
            ReligiousPractice(id: "fasting", symbol: "fork.knife", title: L10n.Religions.EthiopianOrthodox.practiceFastingTitle, detail: L10n.Religions.EthiopianOrthodox.practiceFastingDetail)
        ],
        afterlife: L10n.Religions.EthiopianOrthodox.afterlife,
        established: [L10n.Religions.EthiopianOrthodox.established1, L10n.Religions.EthiopianOrthodox.established2],
        debated: [L10n.Religions.EthiopianOrthodox.debated1, L10n.Religions.EthiopianOrthodox.debated2],
        sacredPlaceIds: ["lalibela", "aksum"],
        gallery: [
            ReligionImage(id: "giyorgis", image: .asset(name: "place-lalibela"), caption: L10n.Religions.EthiopianOrthodox.imageGiyorgisCaption, credit: "Bernard Gagnon, CC BY-SA 3.0")
        ]
    )

    static let palmyreneReligion = Religion(
        id: "palmyrene",
        name: L10n.Religions.Palmyrene.name,
        tradition: L10n.Peoples.Palmyrenes.religion,
        overview: L10n.Religions.Palmyrene.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Palmyrene.evidenceNote,
        figures: [
            SacredFigure(id: "bel", name: L10n.Religions.Palmyrene.figureBelName, role: L10n.Religions.Palmyrene.figureBelRole, symbol: "sparkles"),
            SacredFigure(id: "allat", name: L10n.Religions.Palmyrene.figureAllatName, role: L10n.Religions.Palmyrene.figureAllatRole, symbol: "shield")
        ],
        practices: [
            ReligiousPractice(id: "banquets", symbol: "fork.knife", title: L10n.Religions.Palmyrene.practiceBanquetsTitle, detail: L10n.Religions.Palmyrene.practiceBanquetsDetail),
            ReligiousPractice(id: "tombs", symbol: "building", title: L10n.Religions.Palmyrene.practiceTombsTitle, detail: L10n.Religions.Palmyrene.practiceTombsDetail)
        ],
        afterlife: L10n.Religions.Palmyrene.afterlife,
        established: [L10n.Religions.Palmyrene.established1, L10n.Religions.Palmyrene.established2],
        debated: [L10n.Religions.Palmyrene.debated1, L10n.Religions.Palmyrene.debated2],
        sacredPlaceIds: ["palmyra"],
        gallery: [
            ReligionImage(id: "colonnade", image: .asset(name: "place-palmyra"), caption: L10n.Religions.Palmyrene.imageColonnadeCaption, credit: "Vyacheslav Argenberg, CC BY 4.0")
        ]
    )
}
