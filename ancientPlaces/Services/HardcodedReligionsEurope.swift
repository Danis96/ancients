//
//  HardcodedReligionsEurope.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of peoples in Europe.
extension HardcodedPlaceService {
    static let neolithicBritonsReligion = Religion(
        id: "neolithicBritons",
        name: L10n.Religions.NeolithicBritons.name,
        tradition: L10n.Peoples.NeolithicBritons.religion,
        overview: L10n.Religions.NeolithicBritons.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.NeolithicBritons.evidenceNote,
        figures: [
            SacredFigure(id: "sun", name: L10n.Religions.NeolithicBritons.figureSunName, role: L10n.Religions.NeolithicBritons.figureSunRole, symbol: "sun.horizon"),
            SacredFigure(id: "dead", name: L10n.Religions.NeolithicBritons.figureDeadName, role: L10n.Religions.NeolithicBritons.figureDeadRole, symbol: "person.3"),
            SacredFigure(id: "bluestones", name: L10n.Religions.NeolithicBritons.figureBluestonesName, role: L10n.Religions.NeolithicBritons.figureBluestonesRole, symbol: "mountain.2")
        ],
        practices: [
            ReligiousPractice(id: "feasts", symbol: "fork.knife", title: L10n.Religions.NeolithicBritons.practiceFeastsTitle, detail: L10n.Religions.NeolithicBritons.practiceFeastsDetail),
            ReligiousPractice(id: "cremation", symbol: "flame", title: L10n.Religions.NeolithicBritons.practiceCremationTitle, detail: L10n.Religions.NeolithicBritons.practiceCremationDetail),
            ReligiousPractice(id: "building", symbol: "hammer", title: L10n.Religions.NeolithicBritons.practiceBuildingTitle, detail: L10n.Religions.NeolithicBritons.practiceBuildingDetail)
        ],
        afterlife: L10n.Religions.NeolithicBritons.afterlife,
        established: [L10n.Religions.NeolithicBritons.established1, L10n.Religions.NeolithicBritons.established2, L10n.Religions.NeolithicBritons.established3],
        debated: [L10n.Religions.NeolithicBritons.debated1, L10n.Religions.NeolithicBritons.debated2, L10n.Religions.NeolithicBritons.debated3],
        sacredPlaceIds: ["stonehenge", "skarabrae", "brodgar", "avebury"],
        gallery: [
            ReligionImage(id: "heelStone", image: .asset(name: "religion-neolithic-britons-heel-stone"), caption: L10n.Religions.NeolithicBritons.imageHeelStoneCaption, credit: "Andrew Dunn, CC BY-SA 2.0"),
            ReligionImage(id: "solstice", image: .asset(name: "religion-neolithic-britons-solstice"), caption: L10n.Religions.NeolithicBritons.imageSolsticeCaption, credit: "Taro Taylor, CC BY 2.0"),
            ReligionImage(id: "durrington", image: .asset(name: "religion-neolithic-britons-durrington"), caption: L10n.Religions.NeolithicBritons.imageDurringtonCaption, credit: "Ethan Doyle White, CC BY-SA 4.0")
        ]
    )

    static let maltaReligion = Religion(
        id: "malta",
        name: L10n.Religions.Malta.name,
        tradition: L10n.Peoples.MaltaTempleBuilders.religion,
        overview: L10n.Religions.Malta.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Malta.evidenceNote,
        figures: [
            SacredFigure(id: "figures", name: L10n.Religions.Malta.figureFiguresName, role: L10n.Religions.Malta.figureFiguresRole, symbol: "figure.stand"),
            SacredFigure(id: "sleepingLady", name: L10n.Religions.Malta.figureSleepingLadyName, role: L10n.Religions.Malta.figureSleepingLadyRole, symbol: "bed.double"),
            SacredFigure(id: "spirals", name: L10n.Religions.Malta.figureSpiralsName, role: L10n.Religions.Malta.figureSpiralsRole, symbol: "hurricane"),
            SacredFigure(id: "animals", name: L10n.Religions.Malta.figureAnimalsName, role: L10n.Religions.Malta.figureAnimalsRole, symbol: "pawprint")
        ],
        practices: [
            ReligiousPractice(id: "offerings", symbol: "flame", title: L10n.Religions.Malta.practiceOfferingsTitle, detail: L10n.Religions.Malta.practiceOfferingsDetail),
            ReligiousPractice(id: "libations", symbol: "drop", title: L10n.Religions.Malta.practiceLibationsTitle, detail: L10n.Religions.Malta.practiceLibationsDetail),
            ReligiousPractice(id: "hypogeum", symbol: "square.3.layers.3d", title: L10n.Religions.Malta.practiceHypogeumTitle, detail: L10n.Religions.Malta.practiceHypogeumDetail)
        ],
        afterlife: L10n.Religions.Malta.afterlife,
        established: [L10n.Religions.Malta.established1, L10n.Religions.Malta.established2, L10n.Religions.Malta.established3],
        debated: [L10n.Religions.Malta.debated1, L10n.Religions.Malta.debated2, L10n.Religions.Malta.debated3],
        sacredPlaceIds: ["ggantija", "hypogeum"],
        gallery: [
            ReligionImage(id: "sleepingLady", image: .asset(name: "religion-malta-sleeping-lady"), caption: L10n.Religions.Malta.imageSleepingLadyCaption, credit: "EnriqueTabone, CC BY-SA 4.0"),
            ReligionImage(id: "tarxien", image: .asset(name: "religion-malta-tarxien"), caption: L10n.Religions.Malta.imageTarxienCaption, credit: "Michael Gunther, CC BY-SA 4.0"),
            ReligionImage(id: "hypogeum", image: .asset(name: "religion-malta-hypogeum"), caption: L10n.Religions.Malta.imageHypogeumCaption, credit: "xiquinhosilva, CC BY 2.0")
        ]
    )

    static let boyneReligion = Religion(
        id: "boyne",
        name: L10n.Religions.Boyne.name,
        tradition: L10n.Peoples.BoyneFarmers.religion,
        overview: L10n.Religions.Boyne.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Boyne.evidenceNote,
        figures: [
            SacredFigure(id: "sun", name: L10n.Religions.Boyne.figureSunName, role: L10n.Religions.Boyne.figureSunRole, symbol: "sun.horizon"),
            SacredFigure(id: "spiral", name: L10n.Religions.Boyne.figureSpiralName, role: L10n.Religions.Boyne.figureSpiralRole, symbol: "hurricane"),
            SacredFigure(id: "dead", name: L10n.Religions.Boyne.figureDeadName, role: L10n.Religions.Boyne.figureDeadRole, symbol: "person.3")
        ],
        practices: [
            ReligiousPractice(id: "solstice", symbol: "sun.horizon", title: L10n.Religions.Boyne.practiceSolsticeTitle, detail: L10n.Religions.Boyne.practiceSolsticeDetail),
            ReligiousPractice(id: "art", symbol: "scribble", title: L10n.Religions.Boyne.practiceArtTitle, detail: L10n.Religions.Boyne.practiceArtDetail),
            ReligiousPractice(id: "basins", symbol: "tray", title: L10n.Religions.Boyne.practiceBasinsTitle, detail: L10n.Religions.Boyne.practiceBasinsDetail)
        ],
        afterlife: L10n.Religions.Boyne.afterlife,
        established: [L10n.Religions.Boyne.established1, L10n.Religions.Boyne.established2, L10n.Religions.Boyne.established3],
        debated: [L10n.Religions.Boyne.debated1, L10n.Religions.Boyne.debated2, L10n.Religions.Boyne.debated3],
        sacredPlaceIds: ["newgrange"],
        gallery: [
            ReligionImage(id: "entranceStone", image: .asset(name: "religion-boyne-entrance-stone"), caption: L10n.Religions.Boyne.imageEntranceStoneCaption, credit: "bastique, CC BY-SA 2.0"),
            ReligionImage(id: "knowthKerb", image: .asset(name: "religion-boyne-knowth-kerb"), caption: L10n.Religions.Boyne.imageKnowthKerbCaption, credit: "Rob Hurson, CC BY-SA 4.0"),
            ReligionImage(id: "knowthArt", image: .asset(name: "religion-boyne-knowth-art"), caption: L10n.Religions.Boyne.imageKnowthArtCaption, credit: "Brholden, public domain")
        ]
    )

    static let minoanReligion = Religion(
        id: "minoan",
        name: L10n.Religions.Minoan.name,
        tradition: L10n.Peoples.Minoans.religion,
        overview: L10n.Religions.Minoan.overview,
        evidence: .undecipheredScript,
        evidenceNote: L10n.Religions.Minoan.evidenceNote,
        figures: [
            SacredFigure(id: "snakeFigurines", name: L10n.Religions.Minoan.figureSnakeFigurinesName, role: L10n.Religions.Minoan.figureSnakeFigurinesRole, symbol: "lizard"),
            SacredFigure(id: "bull", name: L10n.Religions.Minoan.figureBullName, role: L10n.Religions.Minoan.figureBullRole, symbol: "figure.gymnastics"),
            SacredFigure(id: "doubleAxe", name: L10n.Religions.Minoan.figureDoubleAxeName, role: L10n.Religions.Minoan.figureDoubleAxeRole, symbol: "hammer"),
            SacredFigure(id: "horns", name: L10n.Religions.Minoan.figureHornsName, role: L10n.Religions.Minoan.figureHornsRole, symbol: "moon")
        ],
        practices: [
            ReligiousPractice(id: "peakSanctuaries", symbol: "mountain.2", title: L10n.Religions.Minoan.practicePeakSanctuariesTitle, detail: L10n.Religions.Minoan.practicePeakSanctuariesDetail),
            ReligiousPractice(id: "bullLeaping", symbol: "figure.gymnastics", title: L10n.Religions.Minoan.practiceBullLeapingTitle, detail: L10n.Religions.Minoan.practiceBullLeapingDetail),
            ReligiousPractice(id: "libations", symbol: "drop", title: L10n.Religions.Minoan.practiceLibationsTitle, detail: L10n.Religions.Minoan.practiceLibationsDetail)
        ],
        afterlife: L10n.Religions.Minoan.afterlife,
        established: [L10n.Religions.Minoan.established1, L10n.Religions.Minoan.established2, L10n.Religions.Minoan.established3],
        debated: [L10n.Religions.Minoan.debated1, L10n.Religions.Minoan.debated2, L10n.Religions.Minoan.debated3],
        sacredPlaceIds: ["knossos", "phaistos", "akrotiri"],
        gallery: [
            ReligionImage(id: "snakeFigurine", image: .asset(name: "religion-minoan-snake-goddess"), caption: L10n.Religions.Minoan.imageSnakeFigurineCaption, credit: "Chris 73, CC BY-SA 3.0"),
            ReligionImage(id: "bullLeaping", image: .asset(name: "religion-minoan-bull-leaping"), caption: L10n.Religions.Minoan.imageBullLeapingCaption, credit: "Jebulon, CC0"),
            ReligionImage(id: "sarcophagus", image: .asset(name: "religion-minoan-sarcophagus"), caption: L10n.Religions.Minoan.imageSarcophagusCaption, credit: "Jebulon, CC0")
        ]
    )
}
