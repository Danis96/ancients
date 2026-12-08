//
//  L10n+Places.swift
//  ancientPlaces
//

// Content for the built-in places. Hard-coded content is user-facing, so it is localized too.
// Backend content later will not go through here.

import Foundation

extension L10n {
    enum Places {
        enum Giza {
            static let name = LocalizedStringResource("places.giza.name", defaultValue: "Pyramids of Giza", comment: "Name of Pyramids of Giza")
            static let subtitle = LocalizedStringResource("places.giza.subtitle", defaultValue: "Great Pyramid and necropolis", comment: "Short description under the name of Pyramids of Giza")
            static let country = LocalizedStringResource("places.giza.country", defaultValue: "Egypt", comment: "Country where Pyramids of Giza is")
            static let summary = LocalizedStringResource("places.giza.summary", defaultValue: "The Giza complex on the west bank of the Nile, near Cairo, holds three main pyramids built for the pharaohs Khufu, Khafre and Menkaure, along with the Great Sphinx and many smaller tombs. The Great Pyramid of Khufu was the tallest human-made structure in the world for nearly 4,000 years.", comment: "Summary paragraph about Pyramids of Giza")
            static let imageCredit = LocalizedStringResource("places.giza.imageCredit", defaultValue: "Photo credit to be added", comment: "Photographer and license of the Pyramids of Giza photo (placeholder until the real photo is added)")
            static let factBuilderTitle = LocalizedStringResource("places.giza.fact.builder.title", defaultValue: "Builder", comment: "Fact label for Pyramids of Giza")
            static let factBuilderValue = LocalizedStringResource("places.giza.fact.builder.value", defaultValue: "Pharaoh Khufu (Great Pyramid)", comment: "Fact value for Pyramids of Giza")
            static let factHeightTitle = LocalizedStringResource("places.giza.fact.height.title", defaultValue: "Original height", comment: "Fact label for Pyramids of Giza")
            static let factHeightValue = LocalizedStringResource("places.giza.fact.height.value", defaultValue: "About 147 m", comment: "Fact value for Pyramids of Giza")
            static let factHeritageTitle = LocalizedStringResource("places.giza.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Pyramids of Giza")
            static let factHeritageValue = LocalizedStringResource("places.giza.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1979", comment: "Fact value for Pyramids of Giza")
        }
        enum Stonehenge {
            static let name = LocalizedStringResource("places.stonehenge.name", defaultValue: "Stonehenge", comment: "Name of Stonehenge")
            static let subtitle = LocalizedStringResource("places.stonehenge.subtitle", defaultValue: "Prehistoric stone circle", comment: "Short description under the name of Stonehenge")
            static let country = LocalizedStringResource("places.stonehenge.country", defaultValue: "England", comment: "Country where Stonehenge is")
            static let summary = LocalizedStringResource("places.stonehenge.summary", defaultValue: "Stonehenge is a ring of standing stones on Salisbury Plain in Wiltshire. Its main phases date from about 3000 to 1500 BCE. The large sarsen stones came from roughly 25 km away, while the smaller bluestones were brought from the Preseli Hills in Wales, about 240 km away. The monument is aligned with the midsummer sunrise and the midwinter sunset.", comment: "Summary paragraph about Stonehenge")
            static let imageCredit = LocalizedStringResource("places.stonehenge.imageCredit", defaultValue: "Photo credit to be added", comment: "Photographer and license of the Stonehenge photo (placeholder until the real photo is added)")
            static let factSarsensTitle = LocalizedStringResource("places.stonehenge.fact.sarsens.title", defaultValue: "Tallest stones", comment: "Fact label for Stonehenge")
            static let factSarsensValue = LocalizedStringResource("places.stonehenge.fact.sarsens.value", defaultValue: "Up to about 7 m", comment: "Fact value for Stonehenge")
            static let factBluestonesTitle = LocalizedStringResource("places.stonehenge.fact.bluestones.title", defaultValue: "Bluestone source", comment: "Fact label for Stonehenge")
            static let factBluestonesValue = LocalizedStringResource("places.stonehenge.fact.bluestones.value", defaultValue: "Preseli Hills, Wales", comment: "Fact value for Stonehenge")
            static let factHeritageTitle = LocalizedStringResource("places.stonehenge.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Stonehenge")
            static let factHeritageValue = LocalizedStringResource("places.stonehenge.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1986", comment: "Fact value for Stonehenge")
        }
        enum GobekliTepe {
            static let name = LocalizedStringResource("places.goboklitepe.name", defaultValue: "Göbekli Tepe", comment: "Name of Göbekli Tepe")
            static let subtitle = LocalizedStringResource("places.goboklitepe.subtitle", defaultValue: "Oldest known monumental site", comment: "Short description under the name of Göbekli Tepe")
            static let country = LocalizedStringResource("places.goboklitepe.country", defaultValue: "Türkiye", comment: "Country where Göbekli Tepe is")
            static let summary = LocalizedStringResource("places.goboklitepe.summary", defaultValue: "Göbekli Tepe is a hilltop site in southeastern Türkiye with circular enclosures of T-shaped limestone pillars, many carved with animals. Hunter-gatherers built it around 9500 BCE, before pottery, metal tools and farming. Its discovery changed ideas about when people first built large communal monuments.", comment: "Summary paragraph about Göbekli Tepe")
            static let imageCredit = LocalizedStringResource("places.goboklitepe.imageCredit", defaultValue: "Photo credit to be added", comment: "Photographer and license of the Göbekli Tepe photo (placeholder until the real photo is added)")
            static let factPillarsTitle = LocalizedStringResource("places.goboklitepe.fact.pillars.title", defaultValue: "Tallest pillars", comment: "Fact label for Göbekli Tepe")
            static let factPillarsValue = LocalizedStringResource("places.goboklitepe.fact.pillars.value", defaultValue: "Up to about 5.5 m", comment: "Fact value for Göbekli Tepe")
            static let factExcavationTitle = LocalizedStringResource("places.goboklitepe.fact.excavation.title", defaultValue: "Excavations", comment: "Fact label for Göbekli Tepe")
            static let factExcavationValue = LocalizedStringResource("places.goboklitepe.fact.excavation.value", defaultValue: "Ongoing since 1995", comment: "Fact value for Göbekli Tepe")
            static let factHeritageTitle = LocalizedStringResource("places.goboklitepe.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Göbekli Tepe")
            static let factHeritageValue = LocalizedStringResource("places.goboklitepe.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2018", comment: "Fact value for Göbekli Tepe")
            static let deepTimeNote = LocalizedStringResource("places.goboklitepe.deepTimeNote", defaultValue: "Built before farming, writing or the wheel.", comment: "One line in the 'In Deep Time' card of Göbekli Tepe")
        }
        enum Jericho {
            static let name = LocalizedStringResource("places.jericho.name", defaultValue: "Tower of Jericho", comment: "Name of Tower of Jericho")
            static let subtitle = LocalizedStringResource("places.jericho.subtitle", defaultValue: "Stone tower at Tell es-Sultan", comment: "Short description under the name of Tower of Jericho")
            static let country = LocalizedStringResource("places.jericho.country", defaultValue: "Palestine", comment: "Country where Tower of Jericho is")
            static let summary = LocalizedStringResource("places.jericho.summary", defaultValue: "Tell es-Sultan, beside a spring in the Jordan Valley, is one of the oldest continuously settled places in the world. Around 8000 BCE, people who did not yet make pottery built a stone wall and a round tower about 8.5 m tall, with a staircase inside. The tower is one of the oldest known monumental structures.", comment: "Summary paragraph about Tower of Jericho")
            static let imageCredit = LocalizedStringResource("places.jericho.imageCredit", defaultValue: "Photo: Deror_avi, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Tower of Jericho photo")
            static let factHeightTitle = LocalizedStringResource("places.jericho.fact.height.title", defaultValue: "Height", comment: "Fact label for Tower of Jericho")
            static let factHeightValue = LocalizedStringResource("places.jericho.fact.height.value", defaultValue: "About 8.5 m", comment: "Fact value for Tower of Jericho")
            static let factStairsTitle = LocalizedStringResource("places.jericho.fact.stairs.title", defaultValue: "Inside", comment: "Fact label for Tower of Jericho")
            static let factStairsValue = LocalizedStringResource("places.jericho.fact.stairs.value", defaultValue: "Staircase of 22 stone steps", comment: "Fact value for Tower of Jericho")
            static let factHeritageTitle = LocalizedStringResource("places.jericho.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Tower of Jericho")
            static let factHeritageValue = LocalizedStringResource("places.jericho.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2023", comment: "Fact value for Tower of Jericho")
            static let deepTimeNote = LocalizedStringResource("places.jericho.deepTimeNote", defaultValue: "One of the oldest known monumental structures.", comment: "One line in the 'In Deep Time' card of Tower of Jericho")
        }
        enum Ggantija {
            static let name = LocalizedStringResource("places.ggantija.name", defaultValue: "Ġgantija", comment: "Name of Ġgantija")
            static let subtitle = LocalizedStringResource("places.ggantija.subtitle", defaultValue: "Megalithic temples on Gozo", comment: "Short description under the name of Ġgantija")
            static let country = LocalizedStringResource("places.ggantija.country", defaultValue: "Malta", comment: "Country where Ġgantija is")
            static let summary = LocalizedStringResource("places.ggantija.summary", defaultValue: "Ġgantija is a pair of temples on the island of Gozo, built from about 3600 BCE. Their outer wall is made of huge limestone blocks, some weighing many tonnes. Local legend said giants built them, which gave the site its name.", comment: "Summary paragraph about Ġgantija")
            static let imageCredit = LocalizedStringResource("places.ggantija.imageCredit", defaultValue: "Photo: FritzPhotography, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Ġgantija photo")
            static let factTemplesTitle = LocalizedStringResource("places.ggantija.fact.temples.title", defaultValue: "Temples", comment: "Fact label for Ġgantija")
            static let factTemplesValue = LocalizedStringResource("places.ggantija.fact.temples.value", defaultValue: "Two, side by side", comment: "Fact value for Ġgantija")
            static let factWallTitle = LocalizedStringResource("places.ggantija.fact.wall.title", defaultValue: "Outer wall", comment: "Fact label for Ġgantija")
            static let factWallValue = LocalizedStringResource("places.ggantija.fact.wall.value", defaultValue: "Up to about 6 m high", comment: "Fact value for Ġgantija")
            static let factHeritageTitle = LocalizedStringResource("places.ggantija.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Ġgantija")
            static let factHeritageValue = LocalizedStringResource("places.ggantija.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1980", comment: "Fact value for Ġgantija")
            static let deepTimeNote = LocalizedStringResource("places.ggantija.deepTimeNote", defaultValue: "Older than Stonehenge and the pyramids of Giza.", comment: "One line in the 'In Deep Time' card of Ġgantija")
        }
        enum Newgrange {
            static let name = LocalizedStringResource("places.newgrange.name", defaultValue: "Newgrange", comment: "Name of Newgrange")
            static let subtitle = LocalizedStringResource("places.newgrange.subtitle", defaultValue: "Passage tomb in the Boyne Valley", comment: "Short description under the name of Newgrange")
            static let country = LocalizedStringResource("places.newgrange.country", defaultValue: "Ireland", comment: "Country where Newgrange is")
            static let summary = LocalizedStringResource("places.newgrange.summary", defaultValue: "Newgrange is a large circular mound with a stone passage and an inner chamber, built around 3200 BCE by farming communities. Its edge is ringed by 97 large kerbstones, many carved with spirals. At dawn around the winter solstice, sunlight enters through a roof box above the entrance and lights the chamber.", comment: "Summary paragraph about Newgrange")
            static let imageCredit = LocalizedStringResource("places.newgrange.imageCredit", defaultValue: "Photo: Tjp finn, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Newgrange photo")
            static let factMoundTitle = LocalizedStringResource("places.newgrange.fact.mound.title", defaultValue: "Mound diameter", comment: "Fact label for Newgrange")
            static let factMoundValue = LocalizedStringResource("places.newgrange.fact.mound.value", defaultValue: "About 85 m", comment: "Fact value for Newgrange")
            static let factPassageTitle = LocalizedStringResource("places.newgrange.fact.passage.title", defaultValue: "Passage length", comment: "Fact label for Newgrange")
            static let factPassageValue = LocalizedStringResource("places.newgrange.fact.passage.value", defaultValue: "About 19 m", comment: "Fact value for Newgrange")
            static let factHeritageTitle = LocalizedStringResource("places.newgrange.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Newgrange")
            static let factHeritageValue = LocalizedStringResource("places.newgrange.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1993", comment: "Fact value for Newgrange")
            static let deepTimeNote = LocalizedStringResource("places.newgrange.deepTimeNote", defaultValue: "Built to catch the winter solstice sunrise.", comment: "One line in the 'In Deep Time' card of Newgrange")
        }
        enum Djoser {
            static let name = LocalizedStringResource("places.djoser.name", defaultValue: "Pyramid of Djoser", comment: "Name of Pyramid of Djoser")
            static let subtitle = LocalizedStringResource("places.djoser.subtitle", defaultValue: "Step pyramid at Saqqara", comment: "Short description under the name of Pyramid of Djoser")
            static let country = LocalizedStringResource("places.djoser.country", defaultValue: "Egypt", comment: "Country where Pyramid of Djoser is")
            static let summary = LocalizedStringResource("places.djoser.summary", defaultValue: "The Step Pyramid at Saqqara was built around 2670 BCE for the pharaoh Djoser, and is credited to his official Imhotep. Six stacked layers rise above a burial shaft, inside a large walled complex. It is the earliest Egyptian pyramid and one of the oldest large buildings made of cut stone.", comment: "Summary paragraph about Pyramid of Djoser")
            static let imageCredit = LocalizedStringResource("places.djoser.imageCredit", defaultValue: "Photo: Olaf Tausch, CC BY 3.0, via Wikimedia Commons", comment: "Photographer and license of the Pyramid of Djoser photo")
            static let factArchitectTitle = LocalizedStringResource("places.djoser.fact.architect.title", defaultValue: "Architect", comment: "Fact label for Pyramid of Djoser")
            static let factArchitectValue = LocalizedStringResource("places.djoser.fact.architect.value", defaultValue: "Imhotep", comment: "Fact value for Pyramid of Djoser")
            static let factHeightTitle = LocalizedStringResource("places.djoser.fact.height.title", defaultValue: "Original height", comment: "Fact label for Pyramid of Djoser")
            static let factHeightValue = LocalizedStringResource("places.djoser.fact.height.value", defaultValue: "About 62 m", comment: "Fact value for Pyramid of Djoser")
            static let factHeritageTitle = LocalizedStringResource("places.djoser.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Pyramid of Djoser")
            static let factHeritageValue = LocalizedStringResource("places.djoser.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1979", comment: "Fact value for Pyramid of Djoser")
        }
        enum MohenjoDaro {
            static let name = LocalizedStringResource("places.mohenjodaro.name", defaultValue: "Mohenjo-daro", comment: "Name of Mohenjo-daro")
            static let subtitle = LocalizedStringResource("places.mohenjodaro.subtitle", defaultValue: "City of the Indus Valley", comment: "Short description under the name of Mohenjo-daro")
            static let country = LocalizedStringResource("places.mohenjodaro.country", defaultValue: "Pakistan", comment: "Country where Mohenjo-daro is")
            static let summary = LocalizedStringResource("places.mohenjodaro.summary", defaultValue: "Mohenjo-daro, beside the Indus River in Sindh, was one of the largest cities of the Indus Valley Civilisation around 2500 BCE. It was laid out in a grid of baked-brick streets, with wells, covered drains and a large public bath. The city was abandoned around 1900 BCE and rediscovered in the 1920s.", comment: "Summary paragraph about Mohenjo-daro")
            static let imageCredit = LocalizedStringResource("places.mohenjodaro.imageCredit", defaultValue: "Photo: Saqib Qayyum, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Mohenjo-daro photo")
            static let factLandmarkTitle = LocalizedStringResource("places.mohenjodaro.fact.landmark.title", defaultValue: "Landmark", comment: "Fact label for Mohenjo-daro")
            static let factLandmarkValue = LocalizedStringResource("places.mohenjodaro.fact.landmark.value", defaultValue: "The Great Bath", comment: "Fact value for Mohenjo-daro")
            static let factRediscoveredTitle = LocalizedStringResource("places.mohenjodaro.fact.rediscovered.title", defaultValue: "Rediscovered", comment: "Fact label for Mohenjo-daro")
            static let factRediscoveredValue = LocalizedStringResource("places.mohenjodaro.fact.rediscovered.value", defaultValue: "1922", comment: "Fact value for Mohenjo-daro")
            static let factHeritageTitle = LocalizedStringResource("places.mohenjodaro.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Mohenjo-daro")
            static let factHeritageValue = LocalizedStringResource("places.mohenjodaro.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1980", comment: "Fact value for Mohenjo-daro")
        }
        enum Ur {
            static let name = LocalizedStringResource("places.ur.name", defaultValue: "Ziggurat of Ur", comment: "Name of Ziggurat of Ur")
            static let subtitle = LocalizedStringResource("places.ur.subtitle", defaultValue: "Sumerian temple platform", comment: "Short description under the name of Ziggurat of Ur")
            static let country = LocalizedStringResource("places.ur.country", defaultValue: "Iraq", comment: "Country where Ziggurat of Ur is")
            static let summary = LocalizedStringResource("places.ur.summary", defaultValue: "The Ziggurat of Ur is a stepped mud-brick platform built around 2100 BCE by King Ur-Nammu in the Sumerian city of Ur. A temple to the moon god Nanna once stood on top. The lower levels survive, and their facade was partly restored in the 1980s.", comment: "Summary paragraph about Ziggurat of Ur")
            static let imageCredit = LocalizedStringResource("places.ur.imageCredit", defaultValue: "Photo: Tla2006, public domain, via Wikimedia Commons", comment: "Photographer and license of the Ziggurat of Ur photo")
            static let factBuilderTitle = LocalizedStringResource("places.ur.fact.builder.title", defaultValue: "Builder", comment: "Fact label for Ziggurat of Ur")
            static let factBuilderValue = LocalizedStringResource("places.ur.fact.builder.value", defaultValue: "King Ur-Nammu", comment: "Fact value for Ziggurat of Ur")
            static let factDedicationTitle = LocalizedStringResource("places.ur.fact.dedication.title", defaultValue: "Dedicated to", comment: "Fact label for Ziggurat of Ur")
            static let factDedicationValue = LocalizedStringResource("places.ur.fact.dedication.value", defaultValue: "Nanna, the moon god", comment: "Fact value for Ziggurat of Ur")
            static let factHeritageTitle = LocalizedStringResource("places.ur.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Ziggurat of Ur")
            static let factHeritageValue = LocalizedStringResource("places.ur.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2016", comment: "Fact value for Ziggurat of Ur")
        }
        enum Knossos {
            static let name = LocalizedStringResource("places.knossos.name", defaultValue: "Knossos", comment: "Name of Knossos")
            static let subtitle = LocalizedStringResource("places.knossos.subtitle", defaultValue: "Minoan palace on Crete", comment: "Short description under the name of Knossos")
            static let country = LocalizedStringResource("places.knossos.country", defaultValue: "Greece", comment: "Country where Knossos is")
            static let summary = LocalizedStringResource("places.knossos.summary", defaultValue: "Knossos, near Heraklion on Crete, was the largest centre of the Minoan civilisation. The first palace was built around 1900 BCE, around a central courtyard surrounded by halls, storerooms and painted rooms. Greek myth linked it to King Minos and the labyrinth of the Minotaur.", comment: "Summary paragraph about Knossos")
            static let imageCredit = LocalizedStringResource("places.knossos.imageCredit", defaultValue: "Photo: Mustang Joe, CC0, via Wikimedia Commons", comment: "Photographer and license of the Knossos photo")
            static let factCultureTitle = LocalizedStringResource("places.knossos.fact.culture.title", defaultValue: "Culture", comment: "Fact label for Knossos")
            static let factCultureValue = LocalizedStringResource("places.knossos.fact.culture.value", defaultValue: "Minoan", comment: "Fact value for Knossos")
            static let factExcavationTitle = LocalizedStringResource("places.knossos.fact.excavation.title", defaultValue: "Excavations", comment: "Fact label for Knossos")
            static let factExcavationValue = LocalizedStringResource("places.knossos.fact.excavation.value", defaultValue: "Arthur Evans, from 1900", comment: "Fact value for Knossos")
            static let factHeritageTitle = LocalizedStringResource("places.knossos.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Knossos")
            static let factHeritageValue = LocalizedStringResource("places.knossos.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2025", comment: "Fact value for Knossos")
        }
    }
}
