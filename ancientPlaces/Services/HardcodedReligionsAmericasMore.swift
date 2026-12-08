//
//  HardcodedReligionsAmericasMore.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of the Americas and the North Atlantic (second batch).
extension HardcodedPlaceService {
    static let moreAmericasReligions: [Religion] = [
        zapotecReligion, chimuReligion, norseReligion, povertyPointReligion
    ]

    static let zapotecReligion = Religion(
        id: "zapotec",
        name: L10n.Religions.Zapotec.name,
        tradition: L10n.Peoples.Zapotecs.religion,
        overview: L10n.Religions.Zapotec.overview,
        evidence: .undecipheredScript,
        evidenceNote: L10n.Religions.Zapotec.evidenceNote,
        figures: [
            SacredFigure(id: "cocijo", name: L10n.Religions.Zapotec.figureCocijoName, role: L10n.Religions.Zapotec.figureCocijoRole, symbol: "cloud.bolt.rain"),
            SacredFigure(id: "pitaoCozobi", name: L10n.Religions.Zapotec.figurePitaoCozobiName, role: L10n.Religions.Zapotec.figurePitaoCozobiRole, symbol: "leaf")
        ],
        practices: [
            ReligiousPractice(id: "urns", symbol: "archivebox", title: L10n.Religions.Zapotec.practiceUrnsTitle, detail: L10n.Religions.Zapotec.practiceUrnsDetail),
            ReligiousPractice(id: "calendar", symbol: "calendar", title: L10n.Religions.Zapotec.practiceCalendarTitle, detail: L10n.Religions.Zapotec.practiceCalendarDetail)
        ],
        afterlife: L10n.Religions.Zapotec.afterlife,
        established: [L10n.Religions.Zapotec.established1, L10n.Religions.Zapotec.established2],
        debated: [L10n.Religions.Zapotec.debated1, L10n.Religions.Zapotec.debated2],
        sacredPlaceIds: ["montealban"],
        gallery: [
            ReligionImage(id: "plaza", image: .asset(name: "place-montealban"), caption: L10n.Religions.Zapotec.imagePlazaCaption, credit: "DavidConFran, CC BY-SA 3.0")
        ]
    )

    static let chimuReligion = Religion(
        id: "chimu",
        name: L10n.Religions.Chimu.name,
        tradition: L10n.Peoples.Chimu.religion,
        overview: L10n.Religions.Chimu.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Chimu.evidenceNote,
        figures: [
            SacredFigure(id: "si", name: L10n.Religions.Chimu.figureSiName, role: L10n.Religions.Chimu.figureSiRole, symbol: "moon"),
            SacredFigure(id: "ni", name: L10n.Religions.Chimu.figureNiName, role: L10n.Religions.Chimu.figureNiRole, symbol: "water.waves")
        ],
        practices: [
            ReligiousPractice(id: "spondylus", symbol: "sparkles", title: L10n.Religions.Chimu.practiceSpondylusTitle, detail: L10n.Religions.Chimu.practiceSpondylusDetail),
            ReligiousPractice(id: "sacrifice", symbol: "exclamationmark.triangle", title: L10n.Religions.Chimu.practiceSacrificeTitle, detail: L10n.Religions.Chimu.practiceSacrificeDetail)
        ],
        afterlife: L10n.Religions.Chimu.afterlife,
        established: [L10n.Religions.Chimu.established1, L10n.Religions.Chimu.established2],
        debated: [L10n.Religions.Chimu.debated1, L10n.Religions.Chimu.debated2],
        sacredPlaceIds: ["chanchan"],
        gallery: [
            ReligionImage(id: "walls", image: .asset(name: "place-chanchan"), caption: L10n.Religions.Chimu.imageWallsCaption, credit: "Håkan Svensson, CC BY-SA 3.0")
        ]
    )

    static let norseReligion = Religion(
        id: "norse",
        name: L10n.Religions.Norse.name,
        tradition: L10n.Peoples.Norse.religion,
        overview: L10n.Religions.Norse.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Norse.evidenceNote,
        figures: [
            SacredFigure(id: "odin", name: L10n.Religions.Norse.figureOdinName, role: L10n.Religions.Norse.figureOdinRole, symbol: "eye"),
            SacredFigure(id: "thor", name: L10n.Religions.Norse.figureThorName, role: L10n.Religions.Norse.figureThorRole, symbol: "bolt")
        ],
        practices: [
            ReligiousPractice(id: "blot", symbol: "flame", title: L10n.Religions.Norse.practiceBlotTitle, detail: L10n.Religions.Norse.practiceBlotDetail),
            ReligiousPractice(id: "ships", symbol: "sailboat", title: L10n.Religions.Norse.practiceShipsTitle, detail: L10n.Religions.Norse.practiceShipsDetail)
        ],
        afterlife: L10n.Religions.Norse.afterlife,
        established: [L10n.Religions.Norse.established1, L10n.Religions.Norse.established2],
        debated: [L10n.Religions.Norse.debated1, L10n.Religions.Norse.debated2],
        sacredPlaceIds: ["lanseauxmeadows"],
        gallery: [
            ReligionImage(id: "longhouse", image: .asset(name: "place-lanseauxmeadows"), caption: L10n.Religions.Norse.imageLonghouseCaption, credit: "D. Gordon E. Robertson, CC BY-SA 3.0")
        ]
    )

    static let povertyPointReligion = Religion(
        id: "povertyPoint",
        name: L10n.Religions.PovertyPoint.name,
        tradition: L10n.Peoples.PovertyPointPeople.religion,
        overview: L10n.Religions.PovertyPoint.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.PovertyPoint.evidenceNote,
        figures: [
            SacredFigure(id: "birds", name: L10n.Religions.PovertyPoint.figureBirdsName, role: L10n.Religions.PovertyPoint.figureBirdsRole, symbol: "bird"),
            SacredFigure(id: "plaza", name: L10n.Religions.PovertyPoint.figurePlazaName, role: L10n.Religions.PovertyPoint.figurePlazaRole, symbol: "circle.dashed")
        ],
        practices: [
            ReligiousPractice(id: "building", symbol: "person.3", title: L10n.Religions.PovertyPoint.practiceBuildingTitle, detail: L10n.Religions.PovertyPoint.practiceBuildingDetail),
            ReligiousPractice(id: "exchange", symbol: "shippingbox", title: L10n.Religions.PovertyPoint.practiceExchangeTitle, detail: L10n.Religions.PovertyPoint.practiceExchangeDetail)
        ],
        afterlife: L10n.Religions.PovertyPoint.afterlife,
        established: [L10n.Religions.PovertyPoint.established1, L10n.Religions.PovertyPoint.established2],
        debated: [L10n.Religions.PovertyPoint.debated1, L10n.Religions.PovertyPoint.debated2],
        sacredPlaceIds: ["povertypoint"],
        gallery: [
            ReligionImage(id: "ridge", image: .asset(name: "place-povertypoint"), caption: L10n.Religions.PovertyPoint.imageRidgeCaption, credit: "Bart Everson, CC BY 2.0")
        ]
    )
}
