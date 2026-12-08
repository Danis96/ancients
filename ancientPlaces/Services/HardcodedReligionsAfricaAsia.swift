//
//  HardcodedReligionsAfricaAsia.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of peoples in Africa and Asia.
extension HardcodedPlaceService {
    static let egyptianReligion = Religion(
        id: "egyptian",
        name: L10n.Religions.Egyptian.name,
        tradition: L10n.Peoples.Egyptians.religion,
        overview: L10n.Religions.Egyptian.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Egyptian.evidenceNote,
        figures: [
            SacredFigure(id: "ra", name: L10n.Religions.Egyptian.figureRaName, role: L10n.Religions.Egyptian.figureRaRole, symbol: "sun.max"),
            SacredFigure(id: "osiris", name: L10n.Religions.Egyptian.figureOsirisName, role: L10n.Religions.Egyptian.figureOsirisRole, symbol: "leaf"),
            SacredFigure(id: "isis", name: L10n.Religions.Egyptian.figureIsisName, role: L10n.Religions.Egyptian.figureIsisRole, symbol: "sparkles"),
            SacredFigure(id: "horus", name: L10n.Religions.Egyptian.figureHorusName, role: L10n.Religions.Egyptian.figureHorusRole, symbol: "bird"),
            SacredFigure(id: "anubis", name: L10n.Religions.Egyptian.figureAnubisName, role: L10n.Religions.Egyptian.figureAnubisRole, symbol: "moon.stars"),
            SacredFigure(id: "maat", name: L10n.Religions.Egyptian.figureMaatName, role: L10n.Religions.Egyptian.figureMaatRole, symbol: "scalemass")
        ],
        practices: [
            ReligiousPractice(id: "mummification", symbol: "bandage", title: L10n.Religions.Egyptian.practiceMummificationTitle, detail: L10n.Religions.Egyptian.practiceMummificationDetail),
            ReligiousPractice(id: "templeRites", symbol: "flame", title: L10n.Religions.Egyptian.practiceTempleRitesTitle, detail: L10n.Religions.Egyptian.practiceTempleRitesDetail),
            ReligiousPractice(id: "festivals", symbol: "figure.2", title: L10n.Religions.Egyptian.practiceFestivalsTitle, detail: L10n.Religions.Egyptian.practiceFestivalsDetail),
            ReligiousPractice(id: "amulets", symbol: "eye", title: L10n.Religions.Egyptian.practiceAmuletsTitle, detail: L10n.Religions.Egyptian.practiceAmuletsDetail)
        ],
        afterlife: L10n.Religions.Egyptian.afterlife,
        established: [L10n.Religions.Egyptian.established1, L10n.Religions.Egyptian.established2, L10n.Religions.Egyptian.established3],
        debated: [L10n.Religions.Egyptian.debated1, L10n.Religions.Egyptian.debated2, L10n.Religions.Egyptian.debated3],
        sacredPlaceIds: ["giza", "djoser", "karnak", "abusimbel"],
        gallery: [
            ReligionImage(id: "weighing", image: .asset(name: "religion-egyptian-weighing"), caption: L10n.Religions.Egyptian.imageWeighingCaption, credit: "Anonymous, public domain"),
            ReligionImage(id: "pyramidTexts", image: .asset(name: "religion-egyptian-pyramid-texts"), caption: L10n.Religions.Egyptian.imagePyramidTextsCaption, credit: "Aidan McRae Thomson, CC BY-SA 2.0"),
            ReligionImage(id: "osiris", image: .asset(name: "religion-egyptian-osiris"), caption: L10n.Religions.Egyptian.imageOsirisCaption, credit: "Anonymous, public domain")
        ]
    )

    static let gobekliTepeReligion = Religion(
        id: "gobekliTepe",
        name: L10n.Religions.GobekliTepe.name,
        tradition: L10n.Peoples.GobekliTepeBuilders.religion,
        overview: L10n.Religions.GobekliTepe.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.GobekliTepe.evidenceNote,
        figures: [
            SacredFigure(id: "pillars", name: L10n.Religions.GobekliTepe.figurePillarsName, role: L10n.Religions.GobekliTepe.figurePillarsRole, symbol: "figure.stand"),
            SacredFigure(id: "vulture", name: L10n.Religions.GobekliTepe.figureVultureName, role: L10n.Religions.GobekliTepe.figureVultureRole, symbol: "bird"),
            SacredFigure(id: "fox", name: L10n.Religions.GobekliTepe.figureFoxName, role: L10n.Religions.GobekliTepe.figureFoxRole, symbol: "pawprint"),
            SacredFigure(id: "snake", name: L10n.Religions.GobekliTepe.figureSnakeName, role: L10n.Religions.GobekliTepe.figureSnakeRole, symbol: "lizard")
        ],
        practices: [
            ReligiousPractice(id: "feasting", symbol: "fork.knife", title: L10n.Religions.GobekliTepe.practiceFeastingTitle, detail: L10n.Religions.GobekliTepe.practiceFeastingDetail),
            ReligiousPractice(id: "carving", symbol: "hammer", title: L10n.Religions.GobekliTepe.practiceCarvingTitle, detail: L10n.Religions.GobekliTepe.practiceCarvingDetail),
            ReligiousPractice(id: "skulls", symbol: "person.crop.circle", title: L10n.Religions.GobekliTepe.practiceSkullsTitle, detail: L10n.Religions.GobekliTepe.practiceSkullsDetail)
        ],
        afterlife: L10n.Religions.GobekliTepe.afterlife,
        established: [L10n.Religions.GobekliTepe.established1, L10n.Religions.GobekliTepe.established2, L10n.Religions.GobekliTepe.established3],
        debated: [L10n.Religions.GobekliTepe.debated1, L10n.Religions.GobekliTepe.debated2, L10n.Religions.GobekliTepe.debated3],
        sacredPlaceIds: ["goboklitepe"],
        gallery: [
            ReligionImage(id: "vulture", image: .asset(name: "religion-gobekli-tepe-vulture"), caption: L10n.Religions.GobekliTepe.imageVultureCaption, credit: "Sue Fleckney, CC BY-SA 2.0"),
            ReligionImage(id: "fox", image: .asset(name: "religion-gobekli-tepe-fox"), caption: L10n.Religions.GobekliTepe.imageFoxCaption, credit: "Guérin Nicolas, CC BY-SA 3.0"),
            ReligionImage(id: "enclosure", image: .asset(name: "religion-gobekli-tepe-enclosure"), caption: L10n.Religions.GobekliTepe.imageEnclosureCaption, credit: "Dosseman, CC BY-SA 4.0")
        ]
    )

    static let jerichoReligion = Religion(
        id: "jericho",
        name: L10n.Religions.Jericho.name,
        tradition: L10n.Peoples.JerichoVillagers.religion,
        overview: L10n.Religions.Jericho.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Jericho.evidenceNote,
        figures: [
            SacredFigure(id: "ancestors", name: L10n.Religions.Jericho.figureAncestorsName, role: L10n.Religions.Jericho.figureAncestorsRole, symbol: "person.2"),
            SacredFigure(id: "faces", name: L10n.Religions.Jericho.figureFacesName, role: L10n.Religions.Jericho.figureFacesRole, symbol: "theatermasks"),
            SacredFigure(id: "sun", name: L10n.Religions.Jericho.figureSunName, role: L10n.Religions.Jericho.figureSunRole, symbol: "sun.horizon")
        ],
        practices: [
            ReligiousPractice(id: "floorBurials", symbol: "house", title: L10n.Religions.Jericho.practiceFloorBurialsTitle, detail: L10n.Religions.Jericho.practiceFloorBurialsDetail),
            ReligiousPractice(id: "skulls", symbol: "theatermasks", title: L10n.Religions.Jericho.practiceSkullsTitle, detail: L10n.Religions.Jericho.practiceSkullsDetail),
            ReligiousPractice(id: "tower", symbol: "building.2", title: L10n.Religions.Jericho.practiceTowerTitle, detail: L10n.Religions.Jericho.practiceTowerDetail)
        ],
        afterlife: L10n.Religions.Jericho.afterlife,
        established: [L10n.Religions.Jericho.established1, L10n.Religions.Jericho.established2, L10n.Religions.Jericho.established3],
        debated: [L10n.Religions.Jericho.debated1, L10n.Religions.Jericho.debated2, L10n.Religions.Jericho.debated3],
        sacredPlaceIds: ["jericho"],
        gallery: [
            ReligionImage(id: "skull", image: .asset(name: "religion-jericho-skull"), caption: L10n.Religions.Jericho.imageSkullCaption, credit: "APK, CC BY 4.0"),
            ReligionImage(id: "tower", image: .asset(name: "religion-jericho-tower"), caption: L10n.Religions.Jericho.imageTowerCaption, credit: "Reinhard Dietrich, public domain"),
            ReligionImage(id: "ainGhazal", image: .asset(name: "religion-jericho-ain-ghazal"), caption: L10n.Religions.Jericho.imageAinGhazalCaption, credit: "ALFGRN, CC BY-SA 2.0")
        ]
    )

    static let indusReligion = Religion(
        id: "indus",
        name: L10n.Religions.Indus.name,
        tradition: L10n.Peoples.IndusPeople.religion,
        overview: L10n.Religions.Indus.overview,
        evidence: .undecipheredScript,
        evidenceNote: L10n.Religions.Indus.evidenceNote,
        figures: [
            SacredFigure(id: "seatedFigure", name: L10n.Religions.Indus.figureSeatedFigureName, role: L10n.Religions.Indus.figureSeatedFigureRole, symbol: "figure.mind.and.body"),
            SacredFigure(id: "figurines", name: L10n.Religions.Indus.figureFigurinesName, role: L10n.Religions.Indus.figureFigurinesRole, symbol: "figure.stand"),
            SacredFigure(id: "unicorn", name: L10n.Religions.Indus.figureUnicornName, role: L10n.Religions.Indus.figureUnicornRole, symbol: "seal"),
            SacredFigure(id: "pipal", name: L10n.Religions.Indus.figurePipalName, role: L10n.Religions.Indus.figurePipalRole, symbol: "leaf")
        ],
        practices: [
            ReligiousPractice(id: "bathing", symbol: "drop", title: L10n.Religions.Indus.practiceBathingTitle, detail: L10n.Religions.Indus.practiceBathingDetail),
            ReligiousPractice(id: "seals", symbol: "seal", title: L10n.Religions.Indus.practiceSealsTitle, detail: L10n.Religions.Indus.practiceSealsDetail),
            ReligiousPractice(id: "fireAltars", symbol: "flame", title: L10n.Religions.Indus.practiceFireAltarsTitle, detail: L10n.Religions.Indus.practiceFireAltarsDetail)
        ],
        afterlife: L10n.Religions.Indus.afterlife,
        established: [L10n.Religions.Indus.established1, L10n.Religions.Indus.established2, L10n.Religions.Indus.established3],
        debated: [L10n.Religions.Indus.debated1, L10n.Religions.Indus.debated2, L10n.Religions.Indus.debated3],
        sacredPlaceIds: ["mohenjodaro", "harappa"],
        gallery: [
            ReligionImage(id: "pashupati", image: .asset(name: "religion-indus-pashupati"), caption: L10n.Religions.Indus.imagePashupatiCaption, credit: "Anonymous, public domain"),
            ReligionImage(id: "greatBath", image: .asset(name: "religion-indus-great-bath"), caption: L10n.Religions.Indus.imageGreatBathCaption, credit: "Aakashaliraza, CC BY-SA 4.0"),
            ReligionImage(id: "seals", image: .asset(name: "religion-indus-seals"), caption: L10n.Religions.Indus.imageSealsCaption, credit: "Gary Todd, CC0")
        ]
    )

    static let sumerianReligion = Religion(
        id: "sumerian",
        name: L10n.Religions.Sumerian.name,
        tradition: L10n.Peoples.Sumerians.religion,
        overview: L10n.Religions.Sumerian.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Sumerian.evidenceNote,
        figures: [
            SacredFigure(id: "an", name: L10n.Religions.Sumerian.figureAnName, role: L10n.Religions.Sumerian.figureAnRole, symbol: "sparkles"),
            SacredFigure(id: "enlil", name: L10n.Religions.Sumerian.figureEnlilName, role: L10n.Religions.Sumerian.figureEnlilRole, symbol: "wind"),
            SacredFigure(id: "enki", name: L10n.Religions.Sumerian.figureEnkiName, role: L10n.Religions.Sumerian.figureEnkiRole, symbol: "drop"),
            SacredFigure(id: "inanna", name: L10n.Religions.Sumerian.figureInannaName, role: L10n.Religions.Sumerian.figureInannaRole, symbol: "star"),
            SacredFigure(id: "nanna", name: L10n.Religions.Sumerian.figureNannaName, role: L10n.Religions.Sumerian.figureNannaRole, symbol: "moon"),
            SacredFigure(id: "utu", name: L10n.Religions.Sumerian.figureUtuName, role: L10n.Religions.Sumerian.figureUtuRole, symbol: "sun.max")
        ],
        practices: [
            ReligiousPractice(id: "feeding", symbol: "fork.knife", title: L10n.Religions.Sumerian.practiceFeedingTitle, detail: L10n.Religions.Sumerian.practiceFeedingDetail),
            ReligiousPractice(id: "votives", symbol: "hands.sparkles", title: L10n.Religions.Sumerian.practiceVotivesTitle, detail: L10n.Religions.Sumerian.practiceVotivesDetail),
            ReligiousPractice(id: "royalBurials", symbol: "crown", title: L10n.Religions.Sumerian.practiceRoyalBurialsTitle, detail: L10n.Religions.Sumerian.practiceRoyalBurialsDetail)
        ],
        afterlife: L10n.Religions.Sumerian.afterlife,
        established: [L10n.Religions.Sumerian.established1, L10n.Religions.Sumerian.established2, L10n.Religions.Sumerian.established3],
        debated: [L10n.Religions.Sumerian.debated1, L10n.Religions.Sumerian.debated2],
        sacredPlaceIds: ["ur"],
        gallery: [
            ReligionImage(id: "worshipper", image: .asset(name: "religion-sumerian-worshipper"), caption: L10n.Religions.Sumerian.imageWorshipperCaption, credit: "Osama Shukir Muhammed Amin, CC BY-SA 4.0"),
            ReligionImage(id: "ziggurat", image: .asset(name: "religion-sumerian-ziggurat"), caption: L10n.Religions.Sumerian.imageZigguratCaption, credit: "Alli Khalil, CC BY-SA 4.0"),
            ReligionImage(id: "enheduanna", image: .asset(name: "religion-sumerian-enheduanna"), caption: L10n.Religions.Sumerian.imageEnheduannaCaption, credit: "Mefman00, CC0")
        ]
    )
}
