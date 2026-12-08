//
//  HardcodedReligionsAsia.swift
//  ancientPlaces
//

import Foundation

/// More built-in religions (Asia).
extension HardcodedPlaceService {
    static let asiaReligions: [Religion] = [
        persianReligion, nabataeanReligion, babylonianReligion, catalhoyukReligion, hittiteReligion, earlyChineseReligion, khmerReligion, buddhismReligion
    ]

    static let persianReligion = Religion(
        id: "persian",
        name: L10n.Religions.Persian.name,
        tradition: L10n.Peoples.Persians.religion,
        overview: L10n.Religions.Persian.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Persian.evidenceNote,
        figures: [
            SacredFigure(id: "ahuramazda", name: L10n.Religions.Persian.figureAhuramazdaName, role: L10n.Religions.Persian.figureAhuramazdaRole, symbol: "sun.max"),
            SacredFigure(id: "fire", name: L10n.Religions.Persian.figureFireName, role: L10n.Religions.Persian.figureFireRole, symbol: "flame")
        ],
        practices: [
            ReligiousPractice(id: "fireAltars", symbol: "flame", title: L10n.Religions.Persian.practiceFireAltarsTitle, detail: L10n.Religions.Persian.practiceFireAltarsDetail),
            ReligiousPractice(id: "offerings", symbol: "fork.knife", title: L10n.Religions.Persian.practiceOfferingsTitle, detail: L10n.Religions.Persian.practiceOfferingsDetail)
        ],
        afterlife: L10n.Religions.Persian.afterlife,
        established: [L10n.Religions.Persian.established1, L10n.Religions.Persian.established2],
        debated: [L10n.Religions.Persian.debated1, L10n.Religions.Persian.debated2],
        sacredPlaceIds: ["persepolis"],
        gallery: [
            ReligionImage(id: "faravahar", image: .asset(name: "religion-persian-faravahar"), caption: L10n.Religions.Persian.imageFaravaharCaption, credit: "Following Hadrian, CC BY-SA 2.0")
        ]
    )

    static let nabataeanReligion = Religion(
        id: "nabataean",
        name: L10n.Religions.Nabataean.name,
        tradition: L10n.Peoples.Nabataeans.religion,
        overview: L10n.Religions.Nabataean.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Nabataean.evidenceNote,
        figures: [
            SacredFigure(id: "dushara", name: L10n.Religions.Nabataean.figureDusharaName, role: L10n.Religions.Nabataean.figureDusharaRole, symbol: "mountain.2"),
            SacredFigure(id: "alUzza", name: L10n.Religions.Nabataean.figureAlUzzaName, role: L10n.Religions.Nabataean.figureAlUzzaRole, symbol: "star")
        ],
        practices: [
            ReligiousPractice(id: "highPlaces", symbol: "mountain.2", title: L10n.Religions.Nabataean.practiceHighPlacesTitle, detail: L10n.Religions.Nabataean.practiceHighPlacesDetail),
            ReligiousPractice(id: "banquets", symbol: "fork.knife", title: L10n.Religions.Nabataean.practiceBanquetsTitle, detail: L10n.Religions.Nabataean.practiceBanquetsDetail)
        ],
        afterlife: L10n.Religions.Nabataean.afterlife,
        established: [L10n.Religions.Nabataean.established1, L10n.Religions.Nabataean.established2],
        debated: [L10n.Religions.Nabataean.debated1, L10n.Religions.Nabataean.debated2],
        sacredPlaceIds: ["petra"],
        gallery: [
            ReligionImage(id: "monastery", image: .asset(name: "religion-nabataean-monastery"), caption: L10n.Religions.Nabataean.imageMonasteryCaption, credit: "Jorge Lascar, CC BY 2.0")
        ]
    )

    static let babylonianReligion = Religion(
        id: "babylonian",
        name: L10n.Religions.Babylonian.name,
        tradition: L10n.Peoples.Babylonians.religion,
        overview: L10n.Religions.Babylonian.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Babylonian.evidenceNote,
        figures: [
            SacredFigure(id: "marduk", name: L10n.Religions.Babylonian.figureMardukName, role: L10n.Religions.Babylonian.figureMardukRole, symbol: "crown"),
            SacredFigure(id: "ishtar", name: L10n.Religions.Babylonian.figureIshtarName, role: L10n.Religions.Babylonian.figureIshtarRole, symbol: "star")
        ],
        practices: [
            ReligiousPractice(id: "akitu", symbol: "calendar", title: L10n.Religions.Babylonian.practiceAkituTitle, detail: L10n.Religions.Babylonian.practiceAkituDetail),
            ReligiousPractice(id: "omens", symbol: "moon.stars", title: L10n.Religions.Babylonian.practiceOmensTitle, detail: L10n.Religions.Babylonian.practiceOmensDetail)
        ],
        afterlife: L10n.Religions.Babylonian.afterlife,
        established: [L10n.Religions.Babylonian.established1, L10n.Religions.Babylonian.established2],
        debated: [L10n.Religions.Babylonian.debated1, L10n.Religions.Babylonian.debated2],
        sacredPlaceIds: ["babylon"],
        gallery: [
            ReligionImage(id: "dragon", image: .asset(name: "religion-babylonian-dragon"), caption: L10n.Religions.Babylonian.imageDragonCaption, credit: "Polly Allen, CC BY-SA 2.0")
        ]
    )

    static let catalhoyukReligion = Religion(
        id: "catalhoyuk",
        name: L10n.Religions.Catalhoyuk.name,
        tradition: L10n.Peoples.CatalhoyukPeople.religion,
        overview: L10n.Religions.Catalhoyuk.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Catalhoyuk.evidenceNote,
        figures: [
            SacredFigure(id: "bull", name: L10n.Religions.Catalhoyuk.figureBullName, role: L10n.Religions.Catalhoyuk.figureBullRole, symbol: "pawprint"),
            SacredFigure(id: "seatedWoman", name: L10n.Religions.Catalhoyuk.figureSeatedWomanName, role: L10n.Religions.Catalhoyuk.figureSeatedWomanRole, symbol: "figure.stand")
        ],
        practices: [
            ReligiousPractice(id: "burials", symbol: "bed.double", title: L10n.Religions.Catalhoyuk.practiceBurialsTitle, detail: L10n.Religions.Catalhoyuk.practiceBurialsDetail),
            ReligiousPractice(id: "skulls", symbol: "person.crop.circle", title: L10n.Religions.Catalhoyuk.practiceSkullsTitle, detail: L10n.Religions.Catalhoyuk.practiceSkullsDetail)
        ],
        afterlife: L10n.Religions.Catalhoyuk.afterlife,
        established: [L10n.Religions.Catalhoyuk.established1, L10n.Religions.Catalhoyuk.established2],
        debated: [L10n.Religions.Catalhoyuk.debated1, L10n.Religions.Catalhoyuk.debated2],
        sacredPlaceIds: ["catalhoyuk"],
        gallery: [
            ReligionImage(id: "seatedWoman", image: .asset(name: "religion-catalhoyuk-seated-woman"), caption: L10n.Religions.Catalhoyuk.imageSeatedWomanCaption, credit: "brewbooks, CC BY-SA 2.0")
        ]
    )

    static let hittiteReligion = Religion(
        id: "hittite",
        name: L10n.Religions.Hittite.name,
        tradition: L10n.Peoples.Hittites.religion,
        overview: L10n.Religions.Hittite.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Hittite.evidenceNote,
        figures: [
            SacredFigure(id: "stormGod", name: L10n.Religions.Hittite.figureStormGodName, role: L10n.Religions.Hittite.figureStormGodRole, symbol: "cloud.bolt.rain"),
            SacredFigure(id: "sunGoddess", name: L10n.Religions.Hittite.figureSunGoddessName, role: L10n.Religions.Hittite.figureSunGoddessRole, symbol: "sun.max")
        ],
        practices: [
            ReligiousPractice(id: "festivals", symbol: "calendar", title: L10n.Religions.Hittite.practiceFestivalsTitle, detail: L10n.Religions.Hittite.practiceFestivalsDetail),
            ReligiousPractice(id: "yazilikaya", symbol: "mountain.2", title: L10n.Religions.Hittite.practiceYazilikayaTitle, detail: L10n.Religions.Hittite.practiceYazilikayaDetail)
        ],
        afterlife: L10n.Religions.Hittite.afterlife,
        established: [L10n.Religions.Hittite.established1, L10n.Religions.Hittite.established2],
        debated: [L10n.Religions.Hittite.debated1, L10n.Religions.Hittite.debated2],
        sacredPlaceIds: ["hattusa"],
        gallery: [
            ReligionImage(id: "yazilikaya", image: .asset(name: "religion-hittite-yazilikaya"), caption: L10n.Religions.Hittite.imageYazilikayaCaption, credit: "Verity Cridland, CC BY 2.0")
        ]
    )

    static let earlyChineseReligion = Religion(
        id: "earlyChinese",
        name: L10n.Religions.EarlyChinese.name,
        tradition: L10n.Religions.EarlyChinese.tradition,
        overview: L10n.Religions.EarlyChinese.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.EarlyChinese.evidenceNote,
        figures: [
            SacredFigure(id: "di", name: L10n.Religions.EarlyChinese.figureDiName, role: L10n.Religions.EarlyChinese.figureDiRole, symbol: "cloud"),
            SacredFigure(id: "ancestors", name: L10n.Religions.EarlyChinese.figureAncestorsName, role: L10n.Religions.EarlyChinese.figureAncestorsRole, symbol: "person.3")
        ],
        practices: [
            ReligiousPractice(id: "oracleBones", symbol: "flame", title: L10n.Religions.EarlyChinese.practiceOracleBonesTitle, detail: L10n.Religions.EarlyChinese.practiceOracleBonesDetail),
            ReligiousPractice(id: "bronzes", symbol: "fork.knife", title: L10n.Religions.EarlyChinese.practiceBronzesTitle, detail: L10n.Religions.EarlyChinese.practiceBronzesDetail)
        ],
        afterlife: L10n.Religions.EarlyChinese.afterlife,
        established: [L10n.Religions.EarlyChinese.established1, L10n.Religions.EarlyChinese.established2],
        debated: [L10n.Religions.EarlyChinese.debated1, L10n.Religions.EarlyChinese.debated2],
        sacredPlaceIds: ["yinxu", "terracotta"],
        gallery: [
            ReligionImage(id: "oracleBone", image: .asset(name: "religion-early-chinese-oracle-bone"), caption: L10n.Religions.EarlyChinese.imageOracleBoneCaption, credit: "Gary Lee Todd, CC0")
        ]
    )

    static let khmerReligion = Religion(
        id: "khmer",
        name: L10n.Religions.Khmer.name,
        tradition: L10n.Peoples.Khmer.religion,
        overview: L10n.Religions.Khmer.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Khmer.evidenceNote,
        figures: [
            SacredFigure(id: "vishnu", name: L10n.Religions.Khmer.figureVishnuName, role: L10n.Religions.Khmer.figureVishnuRole, symbol: "sun.max"),
            SacredFigure(id: "shiva", name: L10n.Religions.Khmer.figureShivaName, role: L10n.Religions.Khmer.figureShivaRole, symbol: "flame")
        ],
        practices: [
            ReligiousPractice(id: "templeMountain", symbol: "triangle", title: L10n.Religions.Khmer.practiceTempleMountainTitle, detail: L10n.Religions.Khmer.practiceTempleMountainDetail),
            ReligiousPractice(id: "apsaras", symbol: "sparkles", title: L10n.Religions.Khmer.practiceApsarasTitle, detail: L10n.Religions.Khmer.practiceApsarasDetail)
        ],
        afterlife: L10n.Religions.Khmer.afterlife,
        established: [L10n.Religions.Khmer.established1, L10n.Religions.Khmer.established2],
        debated: [L10n.Religions.Khmer.debated1, L10n.Religions.Khmer.debated2],
        sacredPlaceIds: ["angkorwat"],
        gallery: [
            ReligionImage(id: "apsaras", image: .asset(name: "religion-khmer-apsaras"), caption: L10n.Religions.Khmer.imageApsarasCaption, credit: "Découverte Indochine, CC BY 2.0")
        ]
    )

    static let buddhismReligion = Religion(
        id: "buddhism",
        name: L10n.Religions.Buddhism.name,
        tradition: L10n.Religions.Buddhism.tradition,
        overview: L10n.Religions.Buddhism.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Buddhism.evidenceNote,
        figures: [
            SacredFigure(id: "buddha", name: L10n.Religions.Buddhism.figureBuddhaName, role: L10n.Religions.Buddhism.figureBuddhaRole, symbol: "sun.max"),
            SacredFigure(id: "wheel", name: L10n.Religions.Buddhism.figureWheelName, role: L10n.Religions.Buddhism.figureWheelRole, symbol: "circle.circle")
        ],
        practices: [
            ReligiousPractice(id: "circling", symbol: "arrow.clockwise", title: L10n.Religions.Buddhism.practiceCirclingTitle, detail: L10n.Religions.Buddhism.practiceCirclingDetail),
            ReligiousPractice(id: "meditation", symbol: "figure.mind.and.body", title: L10n.Religions.Buddhism.practiceMeditationTitle, detail: L10n.Religions.Buddhism.practiceMeditationDetail)
        ],
        afterlife: L10n.Religions.Buddhism.afterlife,
        established: [L10n.Religions.Buddhism.established1, L10n.Religions.Buddhism.established2],
        debated: [L10n.Religions.Buddhism.debated1, L10n.Religions.Buddhism.debated2],
        sacredPlaceIds: ["sanchi", "borobudur", "bagan", "mogao", "seokguram"],
        gallery: [
            ReligionImage(id: "sanchiGateway", image: .asset(name: "religion-buddhism-sanchi-gateway"), caption: L10n.Religions.Buddhism.imageSanchiGatewayCaption, credit: "Nagarjun, CC BY 2.0")
        ]
    )
}
