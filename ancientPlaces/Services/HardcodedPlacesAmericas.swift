//
//  HardcodedPlacesAmericas.swift
//  ancientPlaces
//

import Foundation

/// Built-in sites in North and South America.
extension HardcodedPlaceService {
    static let americasPlaces: [Place] = [
        laventa, teotihuacan, chichenitza, cahokia, chaco,
        caral, chavin, nazca, tiwanaku, machupicchu,
        tikal, palenque, mesaverde, moundville, sacsayhuaman,
        ollantaytambo
    ]

    static let laventa = Place(
        id: "laventa",
        name: L10n.Places.LaVenta.name,
        subtitle: L10n.Places.LaVenta.subtitle,
        summary: L10n.Places.LaVenta.summary,
        latitude: 18.1047,
        longitude: -94.0406,
        country: L10n.Places.LaVenta.country,
        era: .formative,
        kind: .city,
        builtYear: -900,
        facts: [
            PlaceFact(id: "pyramid", icon: "triangle", title: L10n.Places.LaVenta.factPyramidTitle, value: L10n.Places.LaVenta.factPyramidValue),
            PlaceFact(id: "heads", icon: "person.crop.circle", title: L10n.Places.LaVenta.factHeadsTitle, value: L10n.Places.LaVenta.factHeadsValue),
            PlaceFact(id: "museum", icon: "building.columns", title: L10n.Places.LaVenta.factMuseumTitle, value: L10n.Places.LaVenta.factMuseumValue)
        ],
        image: .asset(name: "place-laventa"),
        imageCredit: L10n.Places.LaVenta.imageCredit,
        peopleIds: ["olmecs"],
        peakYears: -800 ... -500
    )

    static let teotihuacan = Place(
        id: "teotihuacan",
        name: L10n.Places.Teotihuacan.name,
        subtitle: L10n.Places.Teotihuacan.subtitle,
        summary: L10n.Places.Teotihuacan.summary,
        latitude: 19.6925,
        longitude: -98.8438,
        country: L10n.Places.Teotihuacan.country,
        era: .formative,
        kind: .city,
        builtYear: 200,
        facts: [
            PlaceFact(id: "height", icon: "ruler", title: L10n.Places.Teotihuacan.factHeightTitle, value: L10n.Places.Teotihuacan.factHeightValue),
            PlaceFact(id: "population", icon: "person.3.fill", title: L10n.Places.Teotihuacan.factPopulationTitle, value: L10n.Places.Teotihuacan.factPopulationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Teotihuacan.factHeritageTitle, value: L10n.Places.Teotihuacan.factHeritageValue)
        ],
        image: .asset(name: "place-teotihuacan"),
        imageCredit: L10n.Places.Teotihuacan.imageCredit,
        peopleIds: ["teotihuacanos"],
        peakYears: 350 ... 550
    )

    static let chichenitza = Place(
        id: "chichenitza",
        name: L10n.Places.ChichenItza.name,
        subtitle: L10n.Places.ChichenItza.subtitle,
        summary: L10n.Places.ChichenItza.summary,
        latitude: 20.6843,
        longitude: -88.5678,
        country: L10n.Places.ChichenItza.country,
        era: .postclassic,
        kind: .city,
        builtYear: 1000,
        facts: [
            PlaceFact(id: "steps", icon: "stairs", title: L10n.Places.ChichenItza.factStepsTitle, value: L10n.Places.ChichenItza.factStepsValue),
            PlaceFact(id: "equinox", icon: "sun.max", title: L10n.Places.ChichenItza.factEquinoxTitle, value: L10n.Places.ChichenItza.factEquinoxValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.ChichenItza.factHeritageTitle, value: L10n.Places.ChichenItza.factHeritageValue)
        ],
        image: .asset(name: "place-chichenitza"),
        imageCredit: L10n.Places.ChichenItza.imageCredit,
        peopleIds: ["maya"],
        peakYears: 1000 ... 1200
    )

    static let cahokia = Place(
        id: "cahokia",
        name: L10n.Places.Cahokia.name,
        subtitle: L10n.Places.Cahokia.subtitle,
        summary: L10n.Places.Cahokia.summary,
        latitude: 38.6604,
        longitude: -90.0620,
        country: L10n.Places.Cahokia.country,
        era: .mississippian,
        kind: .city,
        builtYear: 1050,
        // Decline from 1250–1300, abandoned by 1350 (History.com; National Geographic).
        abandonedYear: 1350,
        facts: [
            PlaceFact(id: "height", icon: "ruler", title: L10n.Places.Cahokia.factHeightTitle, value: L10n.Places.Cahokia.factHeightValue),
            PlaceFact(id: "population", icon: "person.3.fill", title: L10n.Places.Cahokia.factPopulationTitle, value: L10n.Places.Cahokia.factPopulationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Cahokia.factHeritageTitle, value: L10n.Places.Cahokia.factHeritageValue)
        ],
        image: .asset(name: "place-cahokia"),
        imageCredit: L10n.Places.Cahokia.imageCredit,
        peopleIds: ["mississippians"],
        peakYears: 1100 ... 1200
    )

    static let chaco = Place(
        id: "chaco",
        name: L10n.Places.Chaco.name,
        subtitle: L10n.Places.Chaco.subtitle,
        summary: L10n.Places.Chaco.summary,
        latitude: 36.0607,
        longitude: -107.9617,
        country: L10n.Places.Chaco.country,
        era: .pueblo,
        kind: .city,
        builtYear: 850,
        // Great houses flourished 850–1250, then the canyon was left (Discover; History.com).
        abandonedYear: 1250,
        facts: [
            PlaceFact(id: "rooms", icon: "square.grid.3x3", title: L10n.Places.Chaco.factRoomsTitle, value: L10n.Places.Chaco.factRoomsValue),
            PlaceFact(id: "built", icon: "hammer", title: L10n.Places.Chaco.factBuiltTitle, value: L10n.Places.Chaco.factBuiltValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Chaco.factHeritageTitle, value: L10n.Places.Chaco.factHeritageValue)
        ],
        image: .asset(name: "place-chaco"),
        imageCredit: L10n.Places.Chaco.imageCredit,
        peopleIds: ["ancestralPuebloans"],
        peakYears: 1030 ... 1140,
        rediscoveredYear: 1849
    )

    static let caral = Place(
        id: "caral",
        name: L10n.Places.Caral.name,
        subtitle: L10n.Places.Caral.subtitle,
        summary: L10n.Places.Caral.summary,
        latitude: -10.8933,
        longitude: -77.5205,
        country: L10n.Places.Caral.country,
        era: .lateArchaic,
        kind: .city,
        builtYear: -2600,
        // Norte Chico sites abandoned c. 1800 BCE; cause debated, one study links it to repeated El Niño events.
        abandonedYear: -1800,
        facts: [
            PlaceFact(id: "pyramid", icon: "ruler", title: L10n.Places.Caral.factPyramidTitle, value: L10n.Places.Caral.factPyramidValue),
            PlaceFact(id: "excavation", icon: "hammer", title: L10n.Places.Caral.factExcavationTitle, value: L10n.Places.Caral.factExcavationValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Caral.factHeritageTitle, value: L10n.Places.Caral.factHeritageValue)
        ],
        image: .asset(name: "place-caral"),
        imageCredit: L10n.Places.Caral.imageCredit,
        deepTimeNote: L10n.Places.Caral.deepTimeNote,
        peopleIds: ["caralPeople"],
        peakYears: -2400 ... -2000,
        rediscoveredYear: 1994
    )

    static let chavin = Place(
        id: "chavin",
        name: L10n.Places.Chavin.name,
        subtitle: L10n.Places.Chavin.subtitle,
        summary: L10n.Places.Chavin.summary,
        latitude: -9.5928,
        longitude: -77.1775,
        country: L10n.Places.Chavin.country,
        era: .formative,
        kind: .temple,
        builtYear: -900,
        facts: [
            PlaceFact(id: "altitude", icon: "mountain.2", title: L10n.Places.Chavin.factAltitudeTitle, value: L10n.Places.Chavin.factAltitudeValue),
            PlaceFact(id: "lanzon", icon: "ruler", title: L10n.Places.Chavin.factLanzonTitle, value: L10n.Places.Chavin.factLanzonValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Chavin.factHeritageTitle, value: L10n.Places.Chavin.factHeritageValue)
        ],
        image: .asset(name: "place-chavin"),
        imageCredit: L10n.Places.Chavin.imageCredit,
        peopleIds: ["chavinPeople"],
        peakYears: -800 ... -500
    )

    static let nazca = Place(
        id: "nazca",
        name: L10n.Places.Nazca.name,
        subtitle: L10n.Places.Nazca.subtitle,
        summary: L10n.Places.Nazca.summary,
        latitude: -14.6922,
        longitude: -75.1489,
        country: L10n.Places.Nazca.country,
        era: .formative,
        kind: .geoglyph,
        builtYear: 100,
        facts: [
            PlaceFact(id: "hummingbird", icon: "bird", title: L10n.Places.Nazca.factHummingbirdTitle, value: L10n.Places.Nazca.factHummingbirdValue),
            PlaceFact(id: "area", icon: "map", title: L10n.Places.Nazca.factAreaTitle, value: L10n.Places.Nazca.factAreaValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Nazca.factHeritageTitle, value: L10n.Places.Nazca.factHeritageValue)
        ],
        image: .asset(name: "place-nazca"),
        imageCredit: L10n.Places.Nazca.imageCredit,
        peopleIds: ["nasca"],
        peakYears: 100 ... 500
    )

    static let tiwanaku = Place(
        id: "tiwanaku",
        name: L10n.Places.Tiwanaku.name,
        subtitle: L10n.Places.Tiwanaku.subtitle,
        summary: L10n.Places.Tiwanaku.summary,
        latitude: -16.5547,
        longitude: -68.6733,
        country: L10n.Places.Tiwanaku.country,
        era: .classic,
        kind: .city,
        builtYear: 500,
        // City-wide collapse c. 1010–1050 (Bayesian radiocarbon chronology, PMC10664893).
        abandonedYear: 1050,
        facts: [
            PlaceFact(id: "altitude", icon: "mountain.2", title: L10n.Places.Tiwanaku.factAltitudeTitle, value: L10n.Places.Tiwanaku.factAltitudeValue),
            PlaceFact(id: "gate", icon: "door.left.hand.open", title: L10n.Places.Tiwanaku.factGateTitle, value: L10n.Places.Tiwanaku.factGateValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Tiwanaku.factHeritageTitle, value: L10n.Places.Tiwanaku.factHeritageValue)
        ],
        image: .asset(name: "place-tiwanaku"),
        imageCredit: L10n.Places.Tiwanaku.imageCredit,
        peopleIds: ["tiwanakuPeople"],
        peakYears: 600 ... 1000
    )

    static let machupicchu = Place(
        id: "machupicchu",
        name: L10n.Places.MachuPicchu.name,
        subtitle: L10n.Places.MachuPicchu.subtitle,
        summary: L10n.Places.MachuPicchu.summary,
        latitude: -13.1631,
        longitude: -72.5450,
        country: L10n.Places.MachuPicchu.country,
        era: .inca,
        kind: .city,
        builtYear: 1450,
        // Abandoned by 1572, the fall of Vilcabamba (Britannica; World History Encyclopedia).
        abandonedYear: 1572,
        facts: [
            PlaceFact(id: "altitude", icon: "mountain.2", title: L10n.Places.MachuPicchu.factAltitudeTitle, value: L10n.Places.MachuPicchu.factAltitudeValue),
            PlaceFact(id: "builder", icon: "person.fill", title: L10n.Places.MachuPicchu.factBuilderTitle, value: L10n.Places.MachuPicchu.factBuilderValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.MachuPicchu.factHeritageTitle, value: L10n.Places.MachuPicchu.factHeritageValue)
        ],
        image: .asset(name: "place-machupicchu"),
        imageCredit: L10n.Places.MachuPicchu.imageCredit,
        peopleIds: ["inca"],
        peakYears: 1460 ... 1530,
        rediscoveredYear: 1911
    )

    static let tikal = Place(
        id: "tikal",
        name: L10n.Places.Tikal.name,
        subtitle: L10n.Places.Tikal.subtitle,
        summary: L10n.Places.Tikal.summary,
        latitude: 17.2220,
        longitude: -89.6237,
        country: L10n.Places.Tikal.country,
        era: .formative,
        kind: .city,
        builtYear: -400,
        // Largely abandoned by the end of the 10th century CE (UNESCO; Britannica).
        abandonedYear: 950,
        facts: [
            PlaceFact(id: "temple", icon: "ruler", title: L10n.Places.Tikal.factTempleTitle, value: L10n.Places.Tikal.factTempleValue),
            PlaceFact(id: "dynasty", icon: "crown", title: L10n.Places.Tikal.factDynastyTitle, value: L10n.Places.Tikal.factDynastyValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Tikal.factHeritageTitle, value: L10n.Places.Tikal.factHeritageValue)
        ],
        image: .asset(name: "place-tikal"),
        imageCredit: L10n.Places.Tikal.imageCredit,
        peopleIds: ["maya"],
        peakYears: 200 ... 850,
        rediscoveredYear: 1848
    )

    static let palenque = Place(
        id: "palenque",
        name: L10n.Places.Palenque.name,
        subtitle: L10n.Places.Palenque.subtitle,
        summary: L10n.Places.Palenque.summary,
        latitude: 17.4838,
        longitude: -92.0463,
        country: L10n.Places.Palenque.country,
        era: .formative,
        kind: .city,
        builtYear: -200,
        // Last dated monument 799 CE; abandoned soon after (UNESCO; Wikipedia).
        abandonedYear: 800,
        facts: [
            PlaceFact(id: "pakal", icon: "person.fill", title: L10n.Places.Palenque.factPakalTitle, value: L10n.Places.Palenque.factPakalValue),
            PlaceFact(id: "tomb", icon: "hammer", title: L10n.Places.Palenque.factTombTitle, value: L10n.Places.Palenque.factTombValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Palenque.factHeritageTitle, value: L10n.Places.Palenque.factHeritageValue)
        ],
        image: .asset(name: "place-palenque"),
        imageCredit: L10n.Places.Palenque.imageCredit,
        peopleIds: ["maya"],
        peakYears: 615 ... 799
    )

    static let mesaverde = Place(
        id: "mesaverde",
        name: L10n.Places.MesaVerde.name,
        subtitle: L10n.Places.MesaVerde.subtitle,
        summary: L10n.Places.MesaVerde.summary,
        latitude: 37.1677,
        longitude: -108.4735,
        country: L10n.Places.MesaVerde.country,
        era: .pueblo,
        kind: .city,
        builtYear: 1190,
        // Mesa Verde was depopulated by c. 1300 CE (National Park Service).
        abandonedYear: 1300,
        facts: [
            PlaceFact(id: "rooms", icon: "square.grid.2x2", title: L10n.Places.MesaVerde.factRoomsTitle, value: L10n.Places.MesaVerde.factRoomsValue),
            PlaceFact(id: "found", icon: "hammer", title: L10n.Places.MesaVerde.factFoundTitle, value: L10n.Places.MesaVerde.factFoundValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.MesaVerde.factHeritageTitle, value: L10n.Places.MesaVerde.factHeritageValue)
        ],
        image: .asset(name: "place-mesaverde"),
        imageCredit: L10n.Places.MesaVerde.imageCredit,
        peopleIds: ["ancestralPuebloans"],
        rediscoveredYear: 1888
    )

    static let moundville = Place(
        id: "moundville",
        name: L10n.Places.Moundville.name,
        subtitle: L10n.Places.Moundville.subtitle,
        summary: L10n.Places.Moundville.summary,
        latitude: 33.0050,
        longitude: -87.6304,
        country: L10n.Places.Moundville.country,
        era: .mississippian,
        kind: .city,
        builtYear: 1120,
        // Used mainly as a ceremonial centre after 1300 and abandoned c. 1450 CE (University of Alabama Museums).
        abandonedYear: 1450,
        facts: [
            PlaceFact(id: "mounds", icon: "circle.dashed", title: L10n.Places.Moundville.factMoundsTitle, value: L10n.Places.Moundville.factMoundsValue),
            PlaceFact(id: "moundB", icon: "ruler", title: L10n.Places.Moundville.factMoundBTitle, value: L10n.Places.Moundville.factMoundBValue),
            PlaceFact(id: "landmark", icon: "building.columns", title: L10n.Places.Moundville.factLandmarkTitle, value: L10n.Places.Moundville.factLandmarkValue)
        ],
        image: .asset(name: "place-moundville"),
        imageCredit: L10n.Places.Moundville.imageCredit,
        peopleIds: ["mississippians"],
        peakYears: 1200 ... 1300
    )

    static let sacsayhuaman = Place(
        id: "sacsayhuaman",
        name: L10n.Places.Sacsayhuaman.name,
        subtitle: L10n.Places.Sacsayhuaman.subtitle,
        summary: L10n.Places.Sacsayhuaman.summary,
        latitude: -13.5094,
        longitude: -71.9817,
        country: L10n.Places.Sacsayhuaman.country,
        era: .inca,
        kind: .monument,
        builtYear: 1440,
        facts: [
            PlaceFact(id: "builder", icon: "person.fill", title: L10n.Places.Sacsayhuaman.factBuilderTitle, value: L10n.Places.Sacsayhuaman.factBuilderValue),
            PlaceFact(id: "battle", icon: "shield", title: L10n.Places.Sacsayhuaman.factBattleTitle, value: L10n.Places.Sacsayhuaman.factBattleValue),
            PlaceFact(id: "heritage", icon: "building.columns", title: L10n.Places.Sacsayhuaman.factHeritageTitle, value: L10n.Places.Sacsayhuaman.factHeritageValue)
        ],
        image: .asset(name: "place-sacsayhuaman"),
        imageCredit: L10n.Places.Sacsayhuaman.imageCredit,
        peopleIds: ["inca"]
    )

    static let ollantaytambo = Place(
        id: "ollantaytambo",
        name: L10n.Places.Ollantaytambo.name,
        subtitle: L10n.Places.Ollantaytambo.subtitle,
        summary: L10n.Places.Ollantaytambo.summary,
        latitude: -13.2588,
        longitude: -72.2634,
        country: L10n.Places.Ollantaytambo.country,
        era: .inca,
        kind: .city,
        builtYear: 1440,
        facts: [
            PlaceFact(id: "grid", icon: "square.grid.3x3", title: L10n.Places.Ollantaytambo.factGridTitle, value: L10n.Places.Ollantaytambo.factGridValue),
            PlaceFact(id: "monoliths", icon: "rectangle.portrait", title: L10n.Places.Ollantaytambo.factMonolithsTitle, value: L10n.Places.Ollantaytambo.factMonolithsValue),
            PlaceFact(id: "battle", icon: "shield", title: L10n.Places.Ollantaytambo.factBattleTitle, value: L10n.Places.Ollantaytambo.factBattleValue)
        ],
        image: .asset(name: "place-ollantaytambo"),
        imageCredit: L10n.Places.Ollantaytambo.imageCredit,
        peopleIds: ["inca"]
    )
}
