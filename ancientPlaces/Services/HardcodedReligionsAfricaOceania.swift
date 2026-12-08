//
//  HardcodedReligionsAfricaOceania.swift
//  ancientPlaces
//

import Foundation

/// More built-in religions (Africa and Oceania).
extension HardcodedPlaceService {
    static let africaOceaniaReligions: [Religion] = [
        kushiteReligion, punicReligion, aksumiteReligion, rapaNuiReligion
    ]

    static let kushiteReligion = Religion(
        id: "kushite",
        name: L10n.Religions.Kushite.name,
        tradition: L10n.Peoples.Kushites.religion,
        overview: L10n.Religions.Kushite.overview,
        evidence: .undecipheredScript,
        evidenceNote: L10n.Religions.Kushite.evidenceNote,
        figures: [
            SacredFigure(id: "amun", name: L10n.Religions.Kushite.figureAmunName, role: L10n.Religions.Kushite.figureAmunRole, symbol: "sun.max"),
            SacredFigure(id: "apedemak", name: L10n.Religions.Kushite.figureApedemakName, role: L10n.Religions.Kushite.figureApedemakRole, symbol: "pawprint")
        ],
        practices: [
            ReligiousPractice(id: "pyramids", symbol: "triangle", title: L10n.Religions.Kushite.practicePyramidsTitle, detail: L10n.Religions.Kushite.practicePyramidsDetail),
            ReligiousPractice(id: "lionTemples", symbol: "building.columns", title: L10n.Religions.Kushite.practiceLionTemplesTitle, detail: L10n.Religions.Kushite.practiceLionTemplesDetail)
        ],
        afterlife: L10n.Religions.Kushite.afterlife,
        established: [L10n.Religions.Kushite.established1, L10n.Religions.Kushite.established2],
        debated: [L10n.Religions.Kushite.debated1, L10n.Religions.Kushite.debated2],
        sacredPlaceIds: ["meroe"],
        gallery: [
            ReligionImage(id: "naqa", image: .asset(name: "religion-kushite-naqa"), caption: L10n.Religions.Kushite.imageNaqaCaption, credit: "nubianimage, CC BY 2.0")
        ]
    )

    static let punicReligion = Religion(
        id: "punic",
        name: L10n.Religions.Punic.name,
        tradition: L10n.Peoples.Carthaginians.religion,
        overview: L10n.Religions.Punic.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Punic.evidenceNote,
        figures: [
            SacredFigure(id: "baalHammon", name: L10n.Religions.Punic.figureBaalHammonName, role: L10n.Religions.Punic.figureBaalHammonRole, symbol: "crown"),
            SacredFigure(id: "tanit", name: L10n.Religions.Punic.figureTanitName, role: L10n.Religions.Punic.figureTanitRole, symbol: "triangle")
        ],
        practices: [
            ReligiousPractice(id: "tophet", symbol: "flame", title: L10n.Religions.Punic.practiceTophetTitle, detail: L10n.Religions.Punic.practiceTophetDetail),
            ReligiousPractice(id: "vows", symbol: "text.bubble", title: L10n.Religions.Punic.practiceVowsTitle, detail: L10n.Religions.Punic.practiceVowsDetail)
        ],
        afterlife: L10n.Religions.Punic.afterlife,
        established: [L10n.Religions.Punic.established1, L10n.Religions.Punic.established2],
        debated: [L10n.Religions.Punic.debated1, L10n.Religions.Punic.debated2],
        sacredPlaceIds: ["carthage"],
        gallery: [
            ReligionImage(id: "tophet", image: .asset(name: "religion-punic-tophet"), caption: L10n.Religions.Punic.imageTophetCaption, credit: "Dennis Jarvis, CC BY-SA 2.0")
        ]
    )

    static let aksumiteReligion = Religion(
        id: "aksumite",
        name: L10n.Religions.Aksumite.name,
        tradition: L10n.Peoples.Aksumites.religion,
        overview: L10n.Religions.Aksumite.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Aksumite.evidenceNote,
        figures: [
            SacredFigure(id: "mahrem", name: L10n.Religions.Aksumite.figureMahremName, role: L10n.Religions.Aksumite.figureMahremRole, symbol: "shield"),
            SacredFigure(id: "cross", name: L10n.Religions.Aksumite.figureCrossName, role: L10n.Religions.Aksumite.figureCrossRole, symbol: "cross")
        ],
        practices: [
            ReligiousPractice(id: "stelae", symbol: "building", title: L10n.Religions.Aksumite.practiceStelaeTitle, detail: L10n.Religions.Aksumite.practiceStelaeDetail),
            ReligiousPractice(id: "conversion", symbol: "text.bubble", title: L10n.Religions.Aksumite.practiceConversionTitle, detail: L10n.Religions.Aksumite.practiceConversionDetail)
        ],
        afterlife: L10n.Religions.Aksumite.afterlife,
        established: [L10n.Religions.Aksumite.established1, L10n.Religions.Aksumite.established2],
        debated: [L10n.Religions.Aksumite.debated1, L10n.Religions.Aksumite.debated2],
        sacredPlaceIds: ["aksum"],
        gallery: [
            ReligionImage(id: "ezanaStone", image: .asset(name: "religion-aksumite-ezana-stone"), caption: L10n.Religions.Aksumite.imageEzanaStoneCaption, credit: "A.Davey, CC BY 2.0")
        ]
    )

    static let rapaNuiReligion = Religion(
        id: "rapaNui",
        name: L10n.Religions.RapaNui.name,
        tradition: L10n.Peoples.RapaNui.religion,
        overview: L10n.Religions.RapaNui.overview,
        evidence: .undecipheredScript,
        evidenceNote: L10n.Religions.RapaNui.evidenceNote,
        figures: [
            SacredFigure(id: "makemake", name: L10n.Religions.RapaNui.figureMakemakeName, role: L10n.Religions.RapaNui.figureMakemakeRole, symbol: "bird"),
            SacredFigure(id: "moai", name: L10n.Religions.RapaNui.figureMoaiName, role: L10n.Religions.RapaNui.figureMoaiRole, symbol: "figure.stand")
        ],
        practices: [
            ReligiousPractice(id: "birdman", symbol: "trophy", title: L10n.Religions.RapaNui.practiceBirdmanTitle, detail: L10n.Religions.RapaNui.practiceBirdmanDetail),
            ReligiousPractice(id: "ahu", symbol: "square.3.layers.3d", title: L10n.Religions.RapaNui.practiceAhuTitle, detail: L10n.Religions.RapaNui.practiceAhuDetail)
        ],
        afterlife: L10n.Religions.RapaNui.afterlife,
        established: [L10n.Religions.RapaNui.established1, L10n.Religions.RapaNui.established2],
        debated: [L10n.Religions.RapaNui.debated1, L10n.Religions.RapaNui.debated2],
        sacredPlaceIds: ["rapanui"],
        gallery: [
            ReligionImage(id: "orongo", image: .asset(name: "religion-rapa-nui-orongo"), caption: L10n.Religions.RapaNui.imageOrongoCaption, credit: "Dennis Jarvis, CC BY-SA 2.0")
        ]
    )
}
