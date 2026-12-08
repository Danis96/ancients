//
//  HardcodedReligionsAmericas.swift
//  ancientPlaces
//

import Foundation

/// Built-in religions of peoples in North and South America.
extension HardcodedPlaceService {
    static let americasReligions: [Religion] = [
        olmecReligion, teotihuacanReligion, mayaReligion, mississippianReligion, puebloanReligion,
        caralReligion, chavinReligion, nascaReligion, tiwanakuReligion, incaReligion
    ]

    static let olmecReligion = Religion(
        id: "olmec",
        name: L10n.Religions.Olmec.name,
        tradition: L10n.Peoples.Olmecs.religion,
        overview: L10n.Religions.Olmec.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Olmec.evidenceNote,
        figures: [
            SacredFigure(id: "wereJaguar", name: L10n.Religions.Olmec.figureWereJaguarName, role: L10n.Religions.Olmec.figureWereJaguarRole, symbol: "cat"),
            SacredFigure(id: "maize", name: L10n.Religions.Olmec.figureMaizeName, role: L10n.Religions.Olmec.figureMaizeRole, symbol: "leaf"),
            SacredFigure(id: "featheredSerpent", name: L10n.Religions.Olmec.figureFeatheredSerpentName, role: L10n.Religions.Olmec.figureFeatheredSerpentRole, symbol: "wind")
        ],
        practices: [
            ReligiousPractice(id: "offerings", symbol: "shippingbox", title: L10n.Religions.Olmec.practiceOfferingsTitle, detail: L10n.Religions.Olmec.practiceOfferingsDetail),
            ReligiousPractice(id: "altars", symbol: "square.stack.3d.up", title: L10n.Religions.Olmec.practiceAltarsTitle, detail: L10n.Religions.Olmec.practiceAltarsDetail),
            ReligiousPractice(id: "ballgame", symbol: "circle.circle", title: L10n.Religions.Olmec.practiceBallgameTitle, detail: L10n.Religions.Olmec.practiceBallgameDetail)
        ],
        afterlife: L10n.Religions.Olmec.afterlife,
        established: [L10n.Religions.Olmec.established1, L10n.Religions.Olmec.established2, L10n.Religions.Olmec.established3],
        debated: [L10n.Religions.Olmec.debated1, L10n.Religions.Olmec.debated2, L10n.Religions.Olmec.debated3],
        sacredPlaceIds: ["laventa"],
        gallery: [
            ReligionImage(id: "lasLimas", image: .asset(name: "religion-olmec-las-limas"), caption: L10n.Religions.Olmec.imageLasLimasCaption, credit: "ProtoplasmaKid, CC BY-SA 4.0"),
            ReligionImage(id: "altar", image: .asset(name: "religion-olmec-altar"), caption: L10n.Religions.Olmec.imageAltarCaption, credit: "Ruben Charles, CC BY 2.0"),
            ReligionImage(id: "offering", image: .asset(name: "religion-olmec-offering"), caption: L10n.Religions.Olmec.imageOfferingCaption, credit: "Gary Todd, CC0")
        ]
    )

    static let teotihuacanReligion = Religion(
        id: "teotihuacan",
        name: L10n.Religions.Teotihuacan.name,
        tradition: L10n.Peoples.Teotihuacanos.religion,
        overview: L10n.Religions.Teotihuacan.overview,
        evidence: .undecipheredScript,
        evidenceNote: L10n.Religions.Teotihuacan.evidenceNote,
        figures: [
            SacredFigure(id: "stormGod", name: L10n.Religions.Teotihuacan.figureStormGodName, role: L10n.Religions.Teotihuacan.figureStormGodRole, symbol: "cloud.bolt.rain"),
            SacredFigure(id: "featheredSerpent", name: L10n.Religions.Teotihuacan.figureFeatheredSerpentName, role: L10n.Religions.Teotihuacan.figureFeatheredSerpentRole, symbol: "wind"),
            SacredFigure(id: "greatGoddess", name: L10n.Religions.Teotihuacan.figureGreatGoddessName, role: L10n.Religions.Teotihuacan.figureGreatGoddessRole, symbol: "drop"),
            SacredFigure(id: "oldFireGod", name: L10n.Religions.Teotihuacan.figureOldFireGodName, role: L10n.Religions.Teotihuacan.figureOldFireGodRole, symbol: "flame")
        ],
        practices: [
            ReligiousPractice(id: "dedication", symbol: "square.stack.3d.up", title: L10n.Religions.Teotihuacan.practiceDedicationTitle, detail: L10n.Religions.Teotihuacan.practiceDedicationDetail),
            ReligiousPractice(id: "caves", symbol: "mountain.2", title: L10n.Religions.Teotihuacan.practiceCavesTitle, detail: L10n.Religions.Teotihuacan.practiceCavesDetail),
            ReligiousPractice(id: "incense", symbol: "smoke", title: L10n.Religions.Teotihuacan.practiceIncenseTitle, detail: L10n.Religions.Teotihuacan.practiceIncenseDetail)
        ],
        afterlife: L10n.Religions.Teotihuacan.afterlife,
        established: [L10n.Religions.Teotihuacan.established1, L10n.Religions.Teotihuacan.established2, L10n.Religions.Teotihuacan.established3],
        debated: [L10n.Religions.Teotihuacan.debated1, L10n.Religions.Teotihuacan.debated2, L10n.Religions.Teotihuacan.debated3],
        sacredPlaceIds: ["teotihuacan"],
        gallery: [
            ReligionImage(id: "featheredSerpent", image: .asset(name: "religion-teotihuacan-feathered-serpent"), caption: L10n.Religions.Teotihuacan.imageFeatheredSerpentCaption, credit: "Arian Zwegers, CC BY 2.0"),
            ReligionImage(id: "tepantitla", image: .asset(name: "religion-teotihuacan-tepantitla"), caption: L10n.Religions.Teotihuacan.imageTepantitlaCaption, credit: "Juan Carlos Fonseca Mata, CC BY-SA 4.0"),
            ReligionImage(id: "stormGod", image: .asset(name: "religion-teotihuacan-storm-god"), caption: L10n.Religions.Teotihuacan.imageStormGodCaption, credit: "Gary Todd, CC0")
        ]
    )

    static let mayaReligion = Religion(
        id: "maya",
        name: L10n.Religions.Maya.name,
        tradition: L10n.Peoples.Maya.religion,
        overview: L10n.Religions.Maya.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Maya.evidenceNote,
        figures: [
            SacredFigure(id: "chaak", name: L10n.Religions.Maya.figureChaakName, role: L10n.Religions.Maya.figureChaakRole, symbol: "cloud.rain"),
            SacredFigure(id: "itzamna", name: L10n.Religions.Maya.figureItzamnaName, role: L10n.Religions.Maya.figureItzamnaRole, symbol: "book"),
            SacredFigure(id: "maizeGod", name: L10n.Religions.Maya.figureMaizeGodName, role: L10n.Religions.Maya.figureMaizeGodRole, symbol: "leaf"),
            SacredFigure(id: "kukulcan", name: L10n.Religions.Maya.figureKukulcanName, role: L10n.Religions.Maya.figureKukulcanRole, symbol: "wind")
        ],
        practices: [
            ReligiousPractice(id: "bloodletting", symbol: "drop", title: L10n.Religions.Maya.practiceBloodlettingTitle, detail: L10n.Religions.Maya.practiceBloodlettingDetail),
            ReligiousPractice(id: "cenote", symbol: "water.waves", title: L10n.Religions.Maya.practiceCenoteTitle, detail: L10n.Religions.Maya.practiceCenoteDetail),
            ReligiousPractice(id: "calendar", symbol: "calendar", title: L10n.Religions.Maya.practiceCalendarTitle, detail: L10n.Religions.Maya.practiceCalendarDetail)
        ],
        afterlife: L10n.Religions.Maya.afterlife,
        established: [L10n.Religions.Maya.established1, L10n.Religions.Maya.established2, L10n.Religions.Maya.established3],
        debated: [L10n.Religions.Maya.debated1, L10n.Religions.Maya.debated2, L10n.Religions.Maya.debated3],
        sacredPlaceIds: ["chichenitza", "tikal", "palenque", "copan"],
        gallery: [
            ReligionImage(id: "dresdenCodex", image: .asset(name: "religion-maya-dresden-codex"), caption: L10n.Religions.Maya.imageDresdenCodexCaption, credit: "Unknown author, public domain"),
            ReligionImage(id: "cenote", image: .asset(name: "religion-maya-cenote"), caption: L10n.Religions.Maya.imageCenoteCaption, credit: "Altairisfar, public domain"),
            ReligionImage(id: "chacMool", image: .asset(name: "religion-maya-chac-mool"), caption: L10n.Religions.Maya.imageChacMoolCaption, credit: "Gary Todd, CC0")
        ]
    )

    static let mississippianReligion = Religion(
        id: "mississippian",
        name: L10n.Religions.Mississippian.name,
        tradition: L10n.Peoples.Mississippians.religion,
        overview: L10n.Religions.Mississippian.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Mississippian.evidenceNote,
        figures: [
            SacredFigure(id: "birdman", name: L10n.Religions.Mississippian.figureBirdmanName, role: L10n.Religions.Mississippian.figureBirdmanRole, symbol: "bird"),
            SacredFigure(id: "sun", name: L10n.Religions.Mississippian.figureSunName, role: L10n.Religions.Mississippian.figureSunRole, symbol: "sun.max"),
            SacredFigure(id: "underwater", name: L10n.Religions.Mississippian.figureUnderwaterName, role: L10n.Religions.Mississippian.figureUnderwaterRole, symbol: "water.waves")
        ],
        practices: [
            ReligiousPractice(id: "mounds", symbol: "triangle", title: L10n.Religions.Mississippian.practiceMoundsTitle, detail: L10n.Religions.Mississippian.practiceMoundsDetail),
            ReligiousPractice(id: "woodhenge", symbol: "sun.horizon", title: L10n.Religions.Mississippian.practiceWoodhengeTitle, detail: L10n.Religions.Mississippian.practiceWoodhengeDetail),
            ReligiousPractice(id: "chunkey", symbol: "circle.circle", title: L10n.Religions.Mississippian.practiceChunkeyTitle, detail: L10n.Religions.Mississippian.practiceChunkeyDetail)
        ],
        afterlife: L10n.Religions.Mississippian.afterlife,
        established: [L10n.Religions.Mississippian.established1, L10n.Religions.Mississippian.established2, L10n.Religions.Mississippian.established3],
        debated: [L10n.Religions.Mississippian.debated1, L10n.Religions.Mississippian.debated2, L10n.Religions.Mississippian.debated3],
        sacredPlaceIds: ["cahokia", "moundville"],
        gallery: [
            ReligionImage(id: "birdman", image: .asset(name: "religion-mississippian-birdman"), caption: L10n.Religions.Mississippian.imageBirdmanCaption, credit: "Paul Sableman, CC BY 2.0"),
            ReligionImage(id: "woodhenge", image: .asset(name: "religion-mississippian-woodhenge"), caption: L10n.Religions.Mississippian.imageWoodhengeCaption, credit: "QuartierLatin1968, CC BY-SA 3.0"),
            ReligionImage(id: "shell", image: .asset(name: "religion-mississippian-shell"), caption: L10n.Religions.Mississippian.imageShellCaption, credit: "Herb Roe, CC BY-SA 3.0")
        ]
    )

    static let puebloanReligion = Religion(
        id: "puebloan",
        name: L10n.Religions.Puebloan.name,
        tradition: L10n.Peoples.AncestralPuebloans.religion,
        overview: L10n.Religions.Puebloan.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Puebloan.evidenceNote,
        figures: [
            SacredFigure(id: "sun", name: L10n.Religions.Puebloan.figureSunName, role: L10n.Religions.Puebloan.figureSunRole, symbol: "sun.max"),
            SacredFigure(id: "kiva", name: L10n.Religions.Puebloan.figureKivaName, role: L10n.Religions.Puebloan.figureKivaRole, symbol: "circle.grid.cross"),
            SacredFigure(id: "directions", name: L10n.Religions.Puebloan.figureDirectionsName, role: L10n.Religions.Puebloan.figureDirectionsRole, symbol: "arrow.up.and.down.and.arrow.left.and.right")
        ],
        practices: [
            ReligiousPractice(id: "greatKiva", symbol: "person.3.fill", title: L10n.Religions.Puebloan.practiceGreatKivaTitle, detail: L10n.Religions.Puebloan.practiceGreatKivaDetail),
            ReligiousPractice(id: "turquoise", symbol: "sparkles", title: L10n.Religions.Puebloan.practiceTurquoiseTitle, detail: L10n.Religions.Puebloan.practiceTurquoiseDetail),
            ReligiousPractice(id: "cacao", symbol: "cup.and.saucer", title: L10n.Religions.Puebloan.practiceCacaoTitle, detail: L10n.Religions.Puebloan.practiceCacaoDetail)
        ],
        afterlife: L10n.Religions.Puebloan.afterlife,
        established: [L10n.Religions.Puebloan.established1, L10n.Religions.Puebloan.established2, L10n.Religions.Puebloan.established3],
        debated: [L10n.Religions.Puebloan.debated1, L10n.Religions.Puebloan.debated2, L10n.Religions.Puebloan.debated3],
        sacredPlaceIds: ["chaco", "mesaverde"],
        gallery: [
            ReligionImage(id: "greatKiva", image: .asset(name: "religion-puebloan-great-kiva"), caption: L10n.Religions.Puebloan.imageGreatKivaCaption, credit: "runt35, CC BY 3.0"),
            ReligionImage(id: "kiva", image: .asset(name: "religion-puebloan-kiva"), caption: L10n.Religions.Puebloan.imageKivaCaption, credit: "Greg Willis, CC BY-SA 2.0"),
            ReligionImage(id: "fajada", image: .asset(name: "religion-puebloan-fajada"), caption: L10n.Religions.Puebloan.imageFajadaCaption, credit: "Rationalobserver, CC BY-SA 4.0")
        ]
    )

    static let caralReligion = Religion(
        id: "caral",
        name: L10n.Religions.Caral.name,
        tradition: L10n.Peoples.CaralPeople.religion,
        overview: L10n.Religions.Caral.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Caral.evidenceNote,
        figures: [
            SacredFigure(id: "fire", name: L10n.Religions.Caral.figureFireName, role: L10n.Religions.Caral.figureFireRole, symbol: "flame"),
            SacredFigure(id: "music", name: L10n.Religions.Caral.figureMusicName, role: L10n.Religions.Caral.figureMusicRole, symbol: "music.note"),
            SacredFigure(id: "circle", name: L10n.Religions.Caral.figureCircleName, role: L10n.Religions.Caral.figureCircleRole, symbol: "circle.dashed")
        ],
        practices: [
            ReligiousPractice(id: "burntOfferings", symbol: "flame", title: L10n.Religions.Caral.practiceBurntOfferingsTitle, detail: L10n.Religions.Caral.practiceBurntOfferingsDetail),
            ReligiousPractice(id: "music", symbol: "music.note", title: L10n.Religions.Caral.practiceMusicTitle, detail: L10n.Religions.Caral.practiceMusicDetail),
            ReligiousPractice(id: "renewal", symbol: "hammer", title: L10n.Religions.Caral.practiceRenewalTitle, detail: L10n.Religions.Caral.practiceRenewalDetail)
        ],
        afterlife: L10n.Religions.Caral.afterlife,
        established: [L10n.Religions.Caral.established1, L10n.Religions.Caral.established2, L10n.Religions.Caral.established3],
        debated: [L10n.Religions.Caral.debated1, L10n.Religions.Caral.debated2, L10n.Religions.Caral.debated3],
        sacredPlaceIds: ["caral"],
        gallery: [
            ReligionImage(id: "amphitheater", image: .asset(name: "religion-caral-amphitheater"), caption: L10n.Religions.Caral.imageAmphitheaterCaption, credit: "Sheyla F. Crovetto, CC BY-SA 4.0"),
            ReligionImage(id: "fire", image: .asset(name: "religion-caral-fire"), caption: L10n.Religions.Caral.imageFireCaption, credit: "Sandro Ruiz, CC BY-SA 4.0"),
            ReligionImage(id: "flutes", image: .asset(name: "religion-caral-flutes"), caption: L10n.Religions.Caral.imageFlutesCaption, credit: "Markschreibber, CC0")
        ]
    )

    static let chavinReligion = Religion(
        id: "chavin",
        name: L10n.Religions.Chavin.name,
        tradition: L10n.Peoples.ChavinPeople.religion,
        overview: L10n.Religions.Chavin.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Chavin.evidenceNote,
        figures: [
            SacredFigure(id: "lanzon", name: L10n.Religions.Chavin.figureLanzonName, role: L10n.Religions.Chavin.figureLanzonRole, symbol: "triangle"),
            SacredFigure(id: "staffGod", name: L10n.Religions.Chavin.figureStaffGodName, role: L10n.Religions.Chavin.figureStaffGodRole, symbol: "figure.stand"),
            SacredFigure(id: "cayman", name: L10n.Religions.Chavin.figureCaymanName, role: L10n.Religions.Chavin.figureCaymanRole, symbol: "fish")
        ],
        practices: [
            ReligiousPractice(id: "pilgrimage", symbol: "figure.walk", title: L10n.Religions.Chavin.practicePilgrimageTitle, detail: L10n.Religions.Chavin.practicePilgrimageDetail),
            ReligiousPractice(id: "trumpets", symbol: "speaker.wave.2", title: L10n.Religions.Chavin.practiceTrumpetsTitle, detail: L10n.Religions.Chavin.practiceTrumpetsDetail),
            ReligiousPractice(id: "cactus", symbol: "leaf", title: L10n.Religions.Chavin.practiceCactusTitle, detail: L10n.Religions.Chavin.practiceCactusDetail)
        ],
        afterlife: L10n.Religions.Chavin.afterlife,
        established: [L10n.Religions.Chavin.established1, L10n.Religions.Chavin.established2, L10n.Religions.Chavin.established3],
        debated: [L10n.Religions.Chavin.debated1, L10n.Religions.Chavin.debated2, L10n.Religions.Chavin.debated3],
        sacredPlaceIds: ["chavin"],
        gallery: [
            ReligionImage(id: "lanzon", image: .asset(name: "religion-chavin-lanzon"), caption: L10n.Religions.Chavin.imageLanzonCaption, credit: "Reto Luescher, CC BY 2.5"),
            ReligionImage(id: "tello", image: .asset(name: "religion-chavin-tello"), caption: L10n.Religions.Chavin.imageTelloCaption, credit: "Renata Maria Cristina, CC BY-SA 4.0"),
            ReligionImage(id: "raimondi", image: .asset(name: "religion-chavin-raimondi"), caption: L10n.Religions.Chavin.imageRaimondiCaption, credit: "Ariadnayteseo, CC BY-SA 3.0")
        ]
    )

    static let nascaReligion = Religion(
        id: "nasca",
        name: L10n.Religions.Nasca.name,
        tradition: L10n.Peoples.Nasca.religion,
        overview: L10n.Religions.Nasca.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Nasca.evidenceNote,
        figures: [
            SacredFigure(id: "mythicalBeing", name: L10n.Religions.Nasca.figureMythicalBeingName, role: L10n.Religions.Nasca.figureMythicalBeingRole, symbol: "sparkles"),
            SacredFigure(id: "orca", name: L10n.Religions.Nasca.figureOrcaName, role: L10n.Religions.Nasca.figureOrcaRole, symbol: "fish"),
            SacredFigure(id: "hummingbird", name: L10n.Religions.Nasca.figureHummingbirdName, role: L10n.Religions.Nasca.figureHummingbirdRole, symbol: "bird")
        ],
        practices: [
            ReligiousPractice(id: "walking", symbol: "figure.walk", title: L10n.Religions.Nasca.practiceWalkingTitle, detail: L10n.Religions.Nasca.practiceWalkingDetail),
            ReligiousPractice(id: "cahuachi", symbol: "building.columns", title: L10n.Religions.Nasca.practiceCahuachiTitle, detail: L10n.Religions.Nasca.practiceCahuachiDetail),
            ReligiousPractice(id: "trophyHeads", symbol: "person.crop.circle", title: L10n.Religions.Nasca.practiceTrophyHeadsTitle, detail: L10n.Religions.Nasca.practiceTrophyHeadsDetail)
        ],
        afterlife: L10n.Religions.Nasca.afterlife,
        established: [L10n.Religions.Nasca.established1, L10n.Religions.Nasca.established2, L10n.Religions.Nasca.established3],
        debated: [L10n.Religions.Nasca.debated1, L10n.Religions.Nasca.debated2, L10n.Religions.Nasca.debated3],
        sacredPlaceIds: ["nazca"],
        gallery: [
            ReligionImage(id: "monkey", image: .asset(name: "religion-nasca-monkey"), caption: L10n.Religions.Nasca.imageMonkeyCaption, credit: "Diego Delso, CC BY-SA 4.0"),
            ReligionImage(id: "cahuachi", image: .asset(name: "religion-nasca-cahuachi"), caption: L10n.Religions.Nasca.imageCahuachiCaption, credit: "Ed88, CC BY-SA 3.0"),
            ReligionImage(id: "puquios", image: .asset(name: "religion-nasca-puquios"), caption: L10n.Religions.Nasca.imagePuquiosCaption, credit: "Diego Delso, CC BY-SA 4.0")
        ]
    )

    static let tiwanakuReligion = Religion(
        id: "tiwanaku",
        name: L10n.Religions.Tiwanaku.name,
        tradition: L10n.Peoples.TiwanakuPeople.religion,
        overview: L10n.Religions.Tiwanaku.overview,
        evidence: .archaeology,
        evidenceNote: L10n.Religions.Tiwanaku.evidenceNote,
        figures: [
            SacredFigure(id: "staffGod", name: L10n.Religions.Tiwanaku.figureStaffGodName, role: L10n.Religions.Tiwanaku.figureStaffGodRole, symbol: "figure.stand"),
            SacredFigure(id: "monoliths", name: L10n.Religions.Tiwanaku.figureMonolithsName, role: L10n.Religions.Tiwanaku.figureMonolithsRole, symbol: "person.fill"),
            SacredFigure(id: "lake", name: L10n.Religions.Tiwanaku.figureLakeName, role: L10n.Religions.Tiwanaku.figureLakeRole, symbol: "water.waves")
        ],
        practices: [
            ReligiousPractice(id: "drinking", symbol: "cup.and.saucer", title: L10n.Religions.Tiwanaku.practiceDrinkingTitle, detail: L10n.Religions.Tiwanaku.practiceDrinkingDetail),
            ReligiousPractice(id: "snuff", symbol: "leaf", title: L10n.Religions.Tiwanaku.practiceSnuffTitle, detail: L10n.Religions.Tiwanaku.practiceSnuffDetail),
            ReligiousPractice(id: "offerings", symbol: "flame", title: L10n.Religions.Tiwanaku.practiceOfferingsTitle, detail: L10n.Religions.Tiwanaku.practiceOfferingsDetail)
        ],
        afterlife: L10n.Religions.Tiwanaku.afterlife,
        established: [L10n.Religions.Tiwanaku.established1, L10n.Religions.Tiwanaku.established2, L10n.Religions.Tiwanaku.established3],
        debated: [L10n.Religions.Tiwanaku.debated1, L10n.Religions.Tiwanaku.debated2, L10n.Religions.Tiwanaku.debated3],
        sacredPlaceIds: ["tiwanaku"],
        gallery: [
            ReligionImage(id: "gate", image: .asset(name: "religion-tiwanaku-gate"), caption: L10n.Religions.Tiwanaku.imageGateCaption, credit: "Pavel Špindler, CC BY 3.0"),
            ReligionImage(id: "heads", image: .asset(name: "religion-tiwanaku-heads"), caption: L10n.Religions.Tiwanaku.imageHeadsCaption, credit: "P. Hughes, CC BY 4.0"),
            ReligionImage(id: "akapana", image: .asset(name: "religion-tiwanaku-akapana"), caption: L10n.Religions.Tiwanaku.imageAkapanaCaption, credit: "Fallbeth, CC BY-SA 4.0")
        ]
    )

    static let incaReligion = Religion(
        id: "inca",
        name: L10n.Religions.Inca.name,
        tradition: L10n.Peoples.Inca.religion,
        overview: L10n.Religions.Inca.overview,
        evidence: .texts,
        evidenceNote: L10n.Religions.Inca.evidenceNote,
        figures: [
            SacredFigure(id: "inti", name: L10n.Religions.Inca.figureIntiName, role: L10n.Religions.Inca.figureIntiRole, symbol: "sun.max"),
            SacredFigure(id: "viracocha", name: L10n.Religions.Inca.figureViracochaName, role: L10n.Religions.Inca.figureViracochaRole, symbol: "sparkles"),
            SacredFigure(id: "pachamama", name: L10n.Religions.Inca.figurePachamamaName, role: L10n.Religions.Inca.figurePachamamaRole, symbol: "leaf"),
            SacredFigure(id: "mamaQuilla", name: L10n.Religions.Inca.figureMamaQuillaName, role: L10n.Religions.Inca.figureMamaQuillaRole, symbol: "moon")
        ],
        practices: [
            ReligiousPractice(id: "intiRaymi", symbol: "sun.horizon", title: L10n.Religions.Inca.practiceIntiRaymiTitle, detail: L10n.Religions.Inca.practiceIntiRaymiDetail),
            ReligiousPractice(id: "huacas", symbol: "mountain.2", title: L10n.Religions.Inca.practiceHuacasTitle, detail: L10n.Religions.Inca.practiceHuacasDetail),
            ReligiousPractice(id: "capacocha", symbol: "snowflake", title: L10n.Religions.Inca.practiceCapacochaTitle, detail: L10n.Religions.Inca.practiceCapacochaDetail)
        ],
        afterlife: L10n.Religions.Inca.afterlife,
        established: [L10n.Religions.Inca.established1, L10n.Religions.Inca.established2, L10n.Religions.Inca.established3],
        debated: [L10n.Religions.Inca.debated1, L10n.Religions.Inca.debated2, L10n.Religions.Inca.debated3],
        sacredPlaceIds: ["machupicchu", "sacsayhuaman", "ollantaytambo"],
        gallery: [
            ReligionImage(id: "intihuatana", image: .asset(name: "religion-inca-intihuatana"), caption: L10n.Religions.Inca.imageIntihuatanaCaption, credit: "Alesegura, CC BY-SA 4.0"),
            ReligionImage(id: "coricancha", image: .asset(name: "religion-inca-coricancha"), caption: L10n.Religions.Inca.imageCoricanchaCaption, credit: "Diego Delso, CC BY-SA 4.0"),
            ReligionImage(id: "templeSun", image: .asset(name: "religion-inca-temple-sun"), caption: L10n.Religions.Inca.imageTempleSunCaption, credit: "Gedankenstuecke, CC BY-SA 4.0")
        ]
    )
}
