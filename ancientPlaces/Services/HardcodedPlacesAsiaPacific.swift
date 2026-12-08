//
//  HardcodedPlacesAsiaPacific.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in South, East and Southeast Asia, Micronesia and Australia.
extension HardcodedPlaceService {
    static let asiaPacificPlaces: [Place] = [
        bagan, ellora, mogao, seokguram, myson, nanmadol, budjbim
    ]

    static let bagan = Place(
        id: "bagan",
        name: L10n.Places.Bagan.name,
        subtitle: L10n.Places.Bagan.subtitle,
        summary: L10n.Places.Bagan.summary,
        latitude: 21.1717,
        longitude: 94.8585,
        country: L10n.Places.Bagan.country,
        era: .medieval,
        kind: .temple,
        // Capital of the Pagan kingdom 1044-1287 (Anawrahta). Building and pilgrimage went on after 1287.
        builtYear: 1044,
        facts: [
            PlaceFact(id: "king", icon: "crown", title: L10n.Places.Bagan.factKingTitle, value: L10n.Places.Bagan.factKingValue),
            PlaceFact(id: "temples", icon: "building.columns", title: L10n.Places.Bagan.factTemplesTitle, value: L10n.Places.Bagan.factTemplesValue),
            PlaceFact(id: "heritage", icon: "checkmark.seal", title: L10n.Places.Bagan.factHeritageTitle, value: L10n.Places.Bagan.factHeritageValue)
        ],
        image: .asset(name: "place-bagan"),
        imageCredit: L10n.Places.Bagan.imageCredit,
        peopleIds: ["pagan"],
        peakYears: 1044...1287
    )

    static let ellora = Place(
        id: "ellora",
        name: L10n.Places.Ellora.name,
        subtitle: L10n.Places.Ellora.subtitle,
        summary: L10n.Places.Ellora.summary,
        latitude: 20.0268,
        longitude: 75.1771,
        country: L10n.Places.Ellora.country,
        era: .medieval,
        kind: .temple,
        // Caves cut c. 600-1000 CE; Kailasa (Cave 16) 8th century.
        builtYear: 600,
        facts: [
            PlaceFact(id: "caves", icon: "mountain.2", title: L10n.Places.Ellora.factCavesTitle, value: L10n.Places.Ellora.factCavesValue),
            PlaceFact(id: "kailasa", icon: "hammer", title: L10n.Places.Ellora.factKailasaTitle, value: L10n.Places.Ellora.factKailasaValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Ellora.factHeritageTitle, value: L10n.Places.Ellora.factHeritageValue)
        ],
        image: .asset(name: "place-ellora"),
        imageCredit: L10n.Places.Ellora.imageCredit,
        peopleIds: ["rashtrakutas"]
    )

    static let mogao = Place(
        id: "mogao",
        name: L10n.Places.Mogao.name,
        subtitle: L10n.Places.Mogao.subtitle,
        summary: L10n.Places.Mogao.summary,
        latitude: 40.0425,
        longitude: 94.8044,
        country: L10n.Places.Mogao.country,
        era: .classicalAntiquity,
        kind: .temple,
        // First cave by tradition 366 CE; most painted caves are Tang (618-907).
        builtYear: 366,
        facts: [
            PlaceFact(id: "library", icon: "books.vertical", title: L10n.Places.Mogao.factLibraryTitle, value: L10n.Places.Mogao.factLibraryValue),
            PlaceFact(id: "sutra", icon: "scroll", title: L10n.Places.Mogao.factSutraTitle, value: L10n.Places.Mogao.factSutraValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Mogao.factHeritageTitle, value: L10n.Places.Mogao.factHeritageValue)
        ],
        image: .asset(name: "place-mogao"),
        imageCredit: L10n.Places.Mogao.imageCredit,
        peopleIds: ["tang"],
        peakYears: 618...907
    )

    static let seokguram = Place(
        id: "seokguram",
        name: L10n.Places.Seokguram.name,
        subtitle: L10n.Places.Seokguram.subtitle,
        summary: L10n.Places.Seokguram.summary,
        latitude: 35.7949,
        longitude: 129.3490,
        country: L10n.Places.Seokguram.country,
        era: .medieval,
        kind: .temple,
        // Begun 742 or 751 (sources differ), finished 774.
        builtYear: 751,
        facts: [
            PlaceFact(id: "buddha", icon: "figure.mind.and.body", title: L10n.Places.Seokguram.factBuddhaTitle, value: L10n.Places.Seokguram.factBuddhaValue),
            PlaceFact(id: "finished", icon: "calendar", title: L10n.Places.Seokguram.factFinishedTitle, value: L10n.Places.Seokguram.factFinishedValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Seokguram.factHeritageTitle, value: L10n.Places.Seokguram.factHeritageValue)
        ],
        image: .asset(name: "place-seokguram"),
        imageCredit: L10n.Places.Seokguram.imageCredit,
        peopleIds: ["silla"]
    )

    static let myson = Place(
        id: "myson",
        name: L10n.Places.MySon.name,
        subtitle: L10n.Places.MySon.subtitle,
        summary: L10n.Places.MySon.summary,
        latitude: 15.7640,
        longitude: 108.1240,
        country: L10n.Places.MySon.country,
        era: .classicalAntiquity,
        kind: .temple,
        // Used 4th-13th century; earliest building under King Bhadravarman (4th century).
        builtYear: 400,
        facts: [
            PlaceFact(id: "temples", icon: "building.columns", title: L10n.Places.MySon.factTemplesTitle, value: L10n.Places.MySon.factTemplesValue),
            PlaceFact(id: "war", icon: "exclamationmark.triangle", title: L10n.Places.MySon.factWarTitle, value: L10n.Places.MySon.factWarValue),
            PlaceFact(id: "heritage", icon: "checkmark.seal", title: L10n.Places.MySon.factHeritageTitle, value: L10n.Places.MySon.factHeritageValue)
        ],
        image: .asset(name: "place-myson"),
        imageCredit: L10n.Places.MySon.imageCredit,
        peopleIds: ["cham"]
    )

    static let nanmadol = Place(
        id: "nanmadol",
        name: L10n.Places.NanMadol.name,
        subtitle: L10n.Places.NanMadol.subtitle,
        summary: L10n.Places.NanMadol.summary,
        latitude: 6.8440,
        longitude: 158.3350,
        country: L10n.Places.NanMadol.country,
        era: .medieval,
        kind: .city,
        // Megalithic building from c. 1180-1200 (radiocarbon); Saudeleur rule ended c. 1628.
        builtYear: 1180,
        facts: [
            PlaceFact(id: "islets", icon: "water.waves", title: L10n.Places.NanMadol.factIsletsTitle, value: L10n.Places.NanMadol.factIsletsValue),
            PlaceFact(id: "stone", icon: "square.stack.3d.up", title: L10n.Places.NanMadol.factStoneTitle, value: L10n.Places.NanMadol.factStoneValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.NanMadol.factHeritageTitle, value: L10n.Places.NanMadol.factHeritageValue)
        ],
        image: .asset(name: "place-nanmadol"),
        imageCredit: L10n.Places.NanMadol.imageCredit,
        peopleIds: ["saudeleur"]
    )

    static let budjbim = Place(
        id: "budjbim",
        name: L10n.Places.BudjBim.name,
        subtitle: L10n.Places.BudjBim.subtitle,
        summary: L10n.Places.BudjBim.summary,
        latitude: -38.0833,
        longitude: 141.9333,
        country: L10n.Places.BudjBim.country,
        era: .aboriginalAustralia,
        kind: .monument,
        // UNESCO: fish traps about 6,600 years old.
        builtYear: -4600,
        facts: [
            PlaceFact(id: "age", icon: "hourglass", title: L10n.Places.BudjBim.factAgeTitle, value: L10n.Places.BudjBim.factAgeValue),
            PlaceFact(id: "eel", icon: "fish", title: L10n.Places.BudjBim.factEelTitle, value: L10n.Places.BudjBim.factEelValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.BudjBim.factHeritageTitle, value: L10n.Places.BudjBim.factHeritageValue)
        ],
        image: .asset(name: "place-budjbim"),
        imageCredit: L10n.Places.BudjBim.imageCredit,
        peopleIds: ["gunditjmara"]
    )
}
