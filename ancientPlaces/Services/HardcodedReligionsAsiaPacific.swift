//
//  HardcodedReligionsAsiaPacific.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of Asia and the Pacific.
extension HardcodedPlaceService {
    static let asiaPacificReligions: [Religion] = [
        hinduismReligion, pohnpeianReligion, gunditjmaraReligion
    ]

    static let hinduismReligion = Religion(
        id: "hinduism",
        name: L10n.Religions.Hinduism.name,
        tradition: L10n.Religions.Hinduism.tradition,
        overview: L10n.Religions.Hinduism.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Hinduism.evidenceNote,
        figures: [
            SacredFigure(id: "shiva", name: L10n.Religions.Hinduism.figureShivaName, role: L10n.Religions.Hinduism.figureShivaRole, symbol: "sparkles"),
            SacredFigure(id: "linga", name: L10n.Religions.Hinduism.figureLingaName, role: L10n.Religions.Hinduism.figureLingaRole, symbol: "seal")
        ],
        practices: [
            ReligiousPractice(id: "puja", symbol: "flame", title: L10n.Religions.Hinduism.practicePujaTitle, detail: L10n.Religions.Hinduism.practicePujaDetail),
            ReligiousPractice(id: "temples", symbol: "building.columns", title: L10n.Religions.Hinduism.practiceTemplesTitle, detail: L10n.Religions.Hinduism.practiceTemplesDetail)
        ],
        afterlife: L10n.Religions.Hinduism.afterlife,
        established: [L10n.Religions.Hinduism.established1, L10n.Religions.Hinduism.established2],
        debated: [L10n.Religions.Hinduism.debated1, L10n.Religions.Hinduism.debated2],
        sacredPlaceIds: ["ellora", "myson"],
        gallery: [
            ReligionImage(id: "kailasa", image: .asset(name: "place-ellora"), caption: L10n.Religions.Hinduism.imageKailasaCaption, credit: "Shishirdasika, CC BY-SA 4.0")
        ]
    )

    static let pohnpeianReligion = Religion(
        id: "pohnpeian",
        name: L10n.Religions.Pohnpeian.name,
        tradition: L10n.Peoples.Saudeleur.religion,
        overview: L10n.Religions.Pohnpeian.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Pohnpeian.evidenceNote,
        figures: [
            SacredFigure(id: "nahnisohnSahpw", name: L10n.Religions.Pohnpeian.figureNahnisohnSahpwName, role: L10n.Religions.Pohnpeian.figureNahnisohnSahpwRole, symbol: "leaf"),
            SacredFigure(id: "nahnsapwe", name: L10n.Religions.Pohnpeian.figureNahnsapweName, role: L10n.Religions.Pohnpeian.figureNahnsapweRole, symbol: "cloud.bolt")
        ],
        practices: [
            ReligiousPractice(id: "eel", symbol: "fish", title: L10n.Religions.Pohnpeian.practiceEelTitle, detail: L10n.Religions.Pohnpeian.practiceEelDetail),
            ReligiousPractice(id: "tombs", symbol: "building", title: L10n.Religions.Pohnpeian.practiceTombsTitle, detail: L10n.Religions.Pohnpeian.practiceTombsDetail)
        ],
        afterlife: L10n.Religions.Pohnpeian.afterlife,
        established: [L10n.Religions.Pohnpeian.established1, L10n.Religions.Pohnpeian.established2],
        debated: [L10n.Religions.Pohnpeian.debated1, L10n.Religions.Pohnpeian.debated2],
        sacredPlaceIds: ["nanmadol"],
        gallery: [
            ReligionImage(id: "walls", image: .asset(name: "place-nanmadol"), caption: L10n.Religions.Pohnpeian.imageWallsCaption, credit: "Patrick Nunn, CC BY-SA 4.0")
        ]
    )

    static let gunditjmaraReligion = Religion(
        id: "gunditjmara",
        name: L10n.Religions.Gunditjmara.name,
        tradition: L10n.Peoples.Gunditjmara.religion,
        overview: L10n.Religions.Gunditjmara.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Gunditjmara.evidenceNote,
        figures: [
            SacredFigure(id: "budjBim", name: L10n.Religions.Gunditjmara.figureBudjBimName, role: L10n.Religions.Gunditjmara.figureBudjBimRole, symbol: "mountain.2"),
            SacredFigure(id: "kooyang", name: L10n.Religions.Gunditjmara.figureKooyangName, role: L10n.Religions.Gunditjmara.figureKooyangRole, symbol: "fish")
        ],
        practices: [
            ReligiousPractice(id: "country", symbol: "leaf", title: L10n.Religions.Gunditjmara.practiceCountryTitle, detail: L10n.Religions.Gunditjmara.practiceCountryDetail),
            ReligiousPractice(id: "gatherings", symbol: "person.3", title: L10n.Religions.Gunditjmara.practiceGatheringsTitle, detail: L10n.Religions.Gunditjmara.practiceGatheringsDetail)
        ],
        afterlife: L10n.Religions.Gunditjmara.afterlife,
        established: [L10n.Religions.Gunditjmara.established1, L10n.Religions.Gunditjmara.established2],
        debated: [L10n.Religions.Gunditjmara.debated1, L10n.Religions.Gunditjmara.debated2],
        sacredPlaceIds: ["budjbim"],
        gallery: [
            ReligionImage(id: "crater", image: .asset(name: "place-budjbim"), caption: L10n.Religions.Gunditjmara.imageCraterCaption, credit: "Dhx1, CC0")
        ]
    )
}
