//
//  L10n+PlacesAmericas.swift
//  ancientPlaces
//

// Content for the built-in places in North and South America. Hard-coded content is user-facing, so it is localized too.
// Facts checked against UNESCO, Britannica, national park and museum sources.

import Foundation

extension L10n.Places {
    enum LaVenta {
        static let name = LocalizedStringResource("places.laventa.name", defaultValue: "La Venta", comment: "Name of La Venta")
        static let subtitle = LocalizedStringResource("places.laventa.subtitle", defaultValue: "Olmec ceremonial center", comment: "Short description under the name of La Venta")
        static let country = LocalizedStringResource("places.laventa.country", defaultValue: "Mexico", comment: "Country where La Venta is")
        static let summary = LocalizedStringResource("places.laventa.summary", defaultValue: "La Venta, on an island in the swamps of Tabasco, was the leading Olmec center from about 900 to 400 BCE. Its clay Great Pyramid is one of the oldest pyramids in Mesoamerica. Colossal stone heads, altars and buried offerings of jade and serpentine were found around its plazas.", comment: "Summary paragraph about La Venta")
        static let imageCredit = LocalizedStringResource("places.laventa.imageCredit", defaultValue: "Photo: Mario E. Fuente Cid, CC BY 4.0, via Wikimedia Commons", comment: "Photographer and license of the La Venta photo")
        static let factPyramidTitle = LocalizedStringResource("places.laventa.fact.pyramid.title", defaultValue: "Great Pyramid", comment: "Fact label for La Venta")
        static let factPyramidValue = LocalizedStringResource("places.laventa.fact.pyramid.value", defaultValue: "About 30 m of packed clay", comment: "Fact value for La Venta")
        static let factHeadsTitle = LocalizedStringResource("places.laventa.fact.heads.title", defaultValue: "Colossal heads", comment: "Fact label for La Venta")
        static let factHeadsValue = LocalizedStringResource("places.laventa.fact.heads.value", defaultValue: "Four found at the site", comment: "Fact value for La Venta")
        static let factMuseumTitle = LocalizedStringResource("places.laventa.fact.museum.title", defaultValue: "Monuments today", comment: "Fact label for La Venta")
        static let factMuseumValue = LocalizedStringResource("places.laventa.fact.museum.value", defaultValue: "Parque-Museo La Venta, Villahermosa", comment: "Fact value for La Venta")
    }
    enum Teotihuacan {
        static let name = LocalizedStringResource("places.teotihuacan.name", defaultValue: "Teotihuacan", comment: "Name of Teotihuacan")
        static let subtitle = LocalizedStringResource("places.teotihuacan.subtitle", defaultValue: "Pyramid of the Sun and the Avenue of the Dead", comment: "Short description under the name of Teotihuacan")
        static let country = LocalizedStringResource("places.teotihuacan.country", defaultValue: "Mexico", comment: "Country where Teotihuacan is")
        static let summary = LocalizedStringResource("places.teotihuacan.summary", defaultValue: "Teotihuacan, northeast of today's Mexico City, was one of the largest cities in the world in the first centuries CE. The Pyramid of the Sun was finished around 200 CE along the Avenue of the Dead. Centuries after the city fell, the Aztecs gave it its name, often translated as 'the place where the gods were created'.", comment: "Summary paragraph about Teotihuacan")
        static let imageCredit = LocalizedStringResource("places.teotihuacan.imageCredit", defaultValue: "Photo: Daniel Case, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Teotihuacan photo")
        static let factHeightTitle = LocalizedStringResource("places.teotihuacan.fact.height.title", defaultValue: "Pyramid of the Sun", comment: "Fact label for Teotihuacan")
        static let factHeightValue = LocalizedStringResource("places.teotihuacan.fact.height.value", defaultValue: "About 65 m tall", comment: "Fact value for Teotihuacan")
        static let factPopulationTitle = LocalizedStringResource("places.teotihuacan.fact.population.title", defaultValue: "Peak population", comment: "Fact label for Teotihuacan")
        static let factPopulationValue = LocalizedStringResource("places.teotihuacan.fact.population.value", defaultValue: "Perhaps 100,000 people", comment: "Fact value for Teotihuacan")
        static let factHeritageTitle = LocalizedStringResource("places.teotihuacan.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Teotihuacan")
        static let factHeritageValue = LocalizedStringResource("places.teotihuacan.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Teotihuacan")
    }
    enum ChichenItza {
        static let name = LocalizedStringResource("places.chichenitza.name", defaultValue: "Chichén Itzá", comment: "Name of Chichén Itzá")
        static let subtitle = LocalizedStringResource("places.chichenitza.subtitle", defaultValue: "Maya city in Yucatán", comment: "Short description under the name of Chichén Itzá")
        static let country = LocalizedStringResource("places.chichenitza.country", defaultValue: "Mexico", comment: "Country where Chichén Itzá is")
        static let summary = LocalizedStringResource("places.chichenitza.summary", defaultValue: "Chichén Itzá was one of the great Maya cities of the northern Yucatán Peninsula, at its height between about 900 and 1200 CE. Its stepped pyramid, El Castillo, was a temple to Kukulcán, the Feathered Serpent. The city also has the largest ball court in Mesoamerica and a sacred sinkhole, the Sacred Cenote.", comment: "Summary paragraph about Chichén Itzá")
        static let imageCredit = LocalizedStringResource("places.chichenitza.imageCredit", defaultValue: "Photo: Diego Delso, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Chichén Itzá photo")
        static let factStepsTitle = LocalizedStringResource("places.chichenitza.fact.steps.title", defaultValue: "El Castillo", comment: "Fact label for Chichén Itzá")
        static let factStepsValue = LocalizedStringResource("places.chichenitza.fact.steps.value", defaultValue: "91 steps on each side, 365 in all", comment: "Fact value for Chichén Itzá")
        static let factEquinoxTitle = LocalizedStringResource("places.chichenitza.fact.equinox.title", defaultValue: "At the equinoxes", comment: "Fact label for Chichén Itzá")
        static let factEquinoxValue = LocalizedStringResource("places.chichenitza.fact.equinox.value", defaultValue: "A serpent of light and shadow on the stairs", comment: "Fact value for Chichén Itzá")
        static let factHeritageTitle = LocalizedStringResource("places.chichenitza.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Chichén Itzá")
        static let factHeritageValue = LocalizedStringResource("places.chichenitza.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1988", comment: "Fact value for Chichén Itzá")
    }
    enum Cahokia {
        static let name = LocalizedStringResource("places.cahokia.name", defaultValue: "Cahokia", comment: "Name of Cahokia")
        static let subtitle = LocalizedStringResource("places.cahokia.subtitle", defaultValue: "Monks Mound and the Mississippian city", comment: "Short description under the name of Cahokia")
        static let country = LocalizedStringResource("places.cahokia.country", defaultValue: "United States", comment: "Country where Cahokia is")
        static let summary = LocalizedStringResource("places.cahokia.summary", defaultValue: "Cahokia, near today's St. Louis, was the largest city north of Mexico before Europeans arrived. Around 1050 CE it grew quickly into a planned town with plazas and more than 100 earthen mounds. Monks Mound, built in stages of carried earth, is the largest prehistoric earthwork in the Americas.", comment: "Summary paragraph about Cahokia")
        static let imageCredit = LocalizedStringResource("places.cahokia.imageCredit", defaultValue: "Photo: Skubasteve834, CC BY 4.0, via Wikimedia Commons", comment: "Photographer and license of the Cahokia photo")
        static let factHeightTitle = LocalizedStringResource("places.cahokia.fact.height.title", defaultValue: "Monks Mound", comment: "Fact label for Cahokia")
        static let factHeightValue = LocalizedStringResource("places.cahokia.fact.height.value", defaultValue: "About 30 m tall", comment: "Fact value for Cahokia")
        static let factPopulationTitle = LocalizedStringResource("places.cahokia.fact.population.title", defaultValue: "Peak population", comment: "Fact label for Cahokia")
        static let factPopulationValue = LocalizedStringResource("places.cahokia.fact.population.value", defaultValue: "Perhaps 10,000–20,000 people", comment: "Fact value for Cahokia")
        static let factHeritageTitle = LocalizedStringResource("places.cahokia.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Cahokia")
        static let factHeritageValue = LocalizedStringResource("places.cahokia.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1982", comment: "Fact value for Cahokia")
    }
    enum Chaco {
        static let name = LocalizedStringResource("places.chaco.name", defaultValue: "Chaco Canyon", comment: "Name of Chaco Canyon")
        static let subtitle = LocalizedStringResource("places.chaco.subtitle", defaultValue: "Pueblo Bonito great house", comment: "Short description under the name of Chaco Canyon")
        static let country = LocalizedStringResource("places.chaco.country", defaultValue: "United States", comment: "Country where Chaco Canyon is")
        static let summary = LocalizedStringResource("places.chaco.summary", defaultValue: "Between about 850 and 1150 CE, Ancestral Puebloans built great houses of stone in Chaco Canyon, New Mexico. Pueblo Bonito, the largest, rose up to four or five stories and had hundreds of rooms and dozens of round kivas. Straight roads linked Chaco to settlements across the region.", comment: "Summary paragraph about Chaco Canyon")
        static let imageCredit = LocalizedStringResource("places.chaco.imageCredit", defaultValue: "Photo: JacobCarr06, CC BY 4.0, via Wikimedia Commons", comment: "Photographer and license of the Chaco Canyon photo")
        static let factRoomsTitle = LocalizedStringResource("places.chaco.fact.rooms.title", defaultValue: "Pueblo Bonito", comment: "Fact label for Chaco Canyon")
        static let factRoomsValue = LocalizedStringResource("places.chaco.fact.rooms.value", defaultValue: "Hundreds of rooms, up to 4–5 stories", comment: "Fact value for Chaco Canyon")
        static let factBuiltTitle = LocalizedStringResource("places.chaco.fact.built.title", defaultValue: "Building period", comment: "Fact label for Chaco Canyon")
        static let factBuiltValue = LocalizedStringResource("places.chaco.fact.built.value", defaultValue: "About 850–1150 CE", comment: "Fact value for Chaco Canyon")
        static let factHeritageTitle = LocalizedStringResource("places.chaco.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Chaco Canyon")
        static let factHeritageValue = LocalizedStringResource("places.chaco.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Chaco Canyon")
    }
    enum Caral {
        static let name = LocalizedStringResource("places.caral.name", defaultValue: "Caral", comment: "Name of Caral")
        static let subtitle = LocalizedStringResource("places.caral.subtitle", defaultValue: "Sacred City of Caral-Supe", comment: "Short description under the name of Caral")
        static let country = LocalizedStringResource("places.caral.country", defaultValue: "Peru", comment: "Country where Caral is")
        static let summary = LocalizedStringResource("places.caral.summary", defaultValue: "Caral, in the Supe Valley north of Lima, is one of the oldest cities in the Americas. Around 2600 BCE its people built stepped platform pyramids, sunken circular plazas and homes, without pottery or writing. They lived on cotton farming and on fish traded from the coast.", comment: "Summary paragraph about Caral")
        static let imageCredit = LocalizedStringResource("places.caral.imageCredit", defaultValue: "Photo: Johnattan Rupire, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Caral photo")
        static let factPyramidTitle = LocalizedStringResource("places.caral.fact.pyramid.title", defaultValue: "Pirámide Mayor", comment: "Fact label for Caral")
        static let factPyramidValue = LocalizedStringResource("places.caral.fact.pyramid.value", defaultValue: "About 28 m tall", comment: "Fact value for Caral")
        static let factExcavationTitle = LocalizedStringResource("places.caral.fact.excavation.title", defaultValue: "Excavations", comment: "Fact label for Caral")
        static let factExcavationValue = LocalizedStringResource("places.caral.fact.excavation.value", defaultValue: "Led by Ruth Shady since 1994", comment: "Fact value for Caral")
        static let factHeritageTitle = LocalizedStringResource("places.caral.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Caral")
        static let factHeritageValue = LocalizedStringResource("places.caral.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2009", comment: "Fact value for Caral")
        static let deepTimeNote = LocalizedStringResource("places.caral.deepTimeNote", defaultValue: "Built around the same time as the Great Pyramid of Giza.", comment: "One line in the 'In Deep Time' card of Caral")
    }
    enum Chavin {
        static let name = LocalizedStringResource("places.chavin.name", defaultValue: "Chavín de Huántar", comment: "Name of Chavín de Huántar")
        static let subtitle = LocalizedStringResource("places.chavin.subtitle", defaultValue: "Temple in the Andes", comment: "Short description under the name of Chavín de Huántar")
        static let country = LocalizedStringResource("places.chavin.country", defaultValue: "Peru", comment: "Country where Chavín de Huántar is")
        static let summary = LocalizedStringResource("places.chavin.summary", defaultValue: "Chavín de Huántar lies at about 3,150 m in the Andes of north-central Peru. Its Old Temple, built around 900 BCE, hides a maze of dark stone galleries. At their center stands the Lanzón, a carved granite image of a fanged deity. Pilgrims came here from far away.", comment: "Summary paragraph about Chavín de Huántar")
        static let imageCredit = LocalizedStringResource("places.chavin.imageCredit", defaultValue: "Photo: Inti Runa Viajero, CC BY 2.0, via Wikimedia Commons", comment: "Photographer and license of the Chavín de Huántar photo")
        static let factAltitudeTitle = LocalizedStringResource("places.chavin.fact.altitude.title", defaultValue: "Altitude", comment: "Fact label for Chavín de Huántar")
        static let factAltitudeValue = LocalizedStringResource("places.chavin.fact.altitude.value", defaultValue: "About 3,150 m", comment: "Fact value for Chavín de Huántar")
        static let factLanzonTitle = LocalizedStringResource("places.chavin.fact.lanzon.title", defaultValue: "The Lanzón", comment: "Fact label for Chavín de Huántar")
        static let factLanzonValue = LocalizedStringResource("places.chavin.fact.lanzon.value", defaultValue: "Over 4.5 m of carved granite", comment: "Fact value for Chavín de Huántar")
        static let factHeritageTitle = LocalizedStringResource("places.chavin.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Chavín de Huántar")
        static let factHeritageValue = LocalizedStringResource("places.chavin.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1985", comment: "Fact value for Chavín de Huántar")
    }
    enum Nazca {
        static let name = LocalizedStringResource("places.nazca.name", defaultValue: "Nazca Lines", comment: "Name of Nazca Lines")
        static let subtitle = LocalizedStringResource("places.nazca.subtitle", defaultValue: "Giant drawings in the desert", comment: "Short description under the name of Nazca Lines")
        static let country = LocalizedStringResource("places.nazca.country", defaultValue: "Peru", comment: "Country where Nazca Lines is")
        static let summary = LocalizedStringResource("places.nazca.summary", defaultValue: "On the dry plains of southern Peru, the Nasca people drew huge lines, shapes and figures by moving dark surface stones to show the pale ground beneath. Most were made between about 100 BCE and 600 CE. Some, like the hummingbird and the monkey, are best seen from the air.", comment: "Summary paragraph about Nazca Lines")
        static let imageCredit = LocalizedStringResource("places.nazca.imageCredit", defaultValue: "Photo: Unukorno, CC BY 3.0, via Wikimedia Commons", comment: "Photographer and license of the Nazca Lines photo")
        static let factHummingbirdTitle = LocalizedStringResource("places.nazca.fact.hummingbird.title", defaultValue: "Hummingbird", comment: "Fact label for Nazca Lines")
        static let factHummingbirdValue = LocalizedStringResource("places.nazca.fact.hummingbird.value", defaultValue: "About 95 m long", comment: "Fact value for Nazca Lines")
        static let factAreaTitle = LocalizedStringResource("places.nazca.fact.area.title", defaultValue: "Area", comment: "Fact label for Nazca Lines")
        static let factAreaValue = LocalizedStringResource("places.nazca.fact.area.value", defaultValue: "About 450 km² of desert", comment: "Fact value for Nazca Lines")
        static let factHeritageTitle = LocalizedStringResource("places.nazca.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Nazca Lines")
        static let factHeritageValue = LocalizedStringResource("places.nazca.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1994", comment: "Fact value for Nazca Lines")
    }
    enum Tiwanaku {
        static let name = LocalizedStringResource("places.tiwanaku.name", defaultValue: "Tiwanaku", comment: "Name of Tiwanaku")
        static let subtitle = LocalizedStringResource("places.tiwanaku.subtitle", defaultValue: "Capital near Lake Titicaca", comment: "Short description under the name of Tiwanaku")
        static let country = LocalizedStringResource("places.tiwanaku.country", defaultValue: "Bolivia", comment: "Country where Tiwanaku is")
        static let summary = LocalizedStringResource("places.tiwanaku.summary", defaultValue: "Tiwanaku, near the southern shore of Lake Titicaca, was the capital of a powerful Andean state from about 500 to 1000 CE. Its center holds the Akapana platform mound, the Kalasasaya enclosure, a sunken temple and the Gate of the Sun. It stands at about 3,850 m above sea level.", comment: "Summary paragraph about Tiwanaku")
        static let imageCredit = LocalizedStringResource("places.tiwanaku.imageCredit", defaultValue: "Photo: P. Hughes, CC BY 4.0, via Wikimedia Commons", comment: "Photographer and license of the Tiwanaku photo")
        static let factAltitudeTitle = LocalizedStringResource("places.tiwanaku.fact.altitude.title", defaultValue: "Altitude", comment: "Fact label for Tiwanaku")
        static let factAltitudeValue = LocalizedStringResource("places.tiwanaku.fact.altitude.value", defaultValue: "About 3,850 m", comment: "Fact value for Tiwanaku")
        static let factGateTitle = LocalizedStringResource("places.tiwanaku.fact.gate.title", defaultValue: "Gate of the Sun", comment: "Fact label for Tiwanaku")
        static let factGateValue = LocalizedStringResource("places.tiwanaku.fact.gate.value", defaultValue: "About 3 m tall, cut from one block", comment: "Fact value for Tiwanaku")
        static let factHeritageTitle = LocalizedStringResource("places.tiwanaku.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Tiwanaku")
        static let factHeritageValue = LocalizedStringResource("places.tiwanaku.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2000", comment: "Fact value for Tiwanaku")
    }
    enum MachuPicchu {
        static let name = LocalizedStringResource("places.machupicchu.name", defaultValue: "Machu Picchu", comment: "Name of Machu Picchu")
        static let subtitle = LocalizedStringResource("places.machupicchu.subtitle", defaultValue: "Inca royal estate", comment: "Short description under the name of Machu Picchu")
        static let country = LocalizedStringResource("places.machupicchu.country", defaultValue: "Peru", comment: "Country where Machu Picchu is")
        static let summary = LocalizedStringResource("places.machupicchu.summary", defaultValue: "Machu Picchu sits on a ridge above the Urubamba River. It was built around 1450 CE, most likely as a royal estate for the Inca ruler Pachacuti. Its temples, terraces and houses of fitted stone were left a century later and became world-famous after Hiram Bingham's visit in 1911.", comment: "Summary paragraph about Machu Picchu")
        static let imageCredit = LocalizedStringResource("places.machupicchu.imageCredit", defaultValue: "Photo: Diego Delso, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Machu Picchu photo")
        static let factAltitudeTitle = LocalizedStringResource("places.machupicchu.fact.altitude.title", defaultValue: "Altitude", comment: "Fact label for Machu Picchu")
        static let factAltitudeValue = LocalizedStringResource("places.machupicchu.fact.altitude.value", defaultValue: "About 2,430 m", comment: "Fact value for Machu Picchu")
        static let factBuilderTitle = LocalizedStringResource("places.machupicchu.fact.builder.title", defaultValue: "Built for", comment: "Fact label for Machu Picchu")
        static let factBuilderValue = LocalizedStringResource("places.machupicchu.fact.builder.value", defaultValue: "Inca ruler Pachacuti (likely)", comment: "Fact value for Machu Picchu")
        static let factHeritageTitle = LocalizedStringResource("places.machupicchu.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Machu Picchu")
        static let factHeritageValue = LocalizedStringResource("places.machupicchu.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1983", comment: "Fact value for Machu Picchu")
    }
    enum Tikal {
        static let name = LocalizedStringResource("places.tikal.name", defaultValue: "Tikal", comment: "Name of Tikal")
        static let subtitle = LocalizedStringResource("places.tikal.subtitle", defaultValue: "Great Maya city in the Guatemalan rainforest", comment: "Short description under the name of Tikal")
        static let country = LocalizedStringResource("places.tikal.country", defaultValue: "Guatemala", comment: "Country where Tikal is")
        static let summary = LocalizedStringResource("places.tikal.summary", defaultValue: "Tikal, in the Petén rainforest of northern Guatemala, was one of the most powerful Maya cities. Settled by about 1000 BCE, it began raising monumental buildings around 400 BCE and in the Classic period was home to tens of thousands of people. Temple I was built as the tomb of King Jasaw Chan K'awiil around 734 CE. The city was abandoned by the end of the 10th century.", comment: "Summary paragraph about Tikal")
        static let imageCredit = LocalizedStringResource("places.tikal.imageCredit", defaultValue: "Photo: Mundo Maya, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Tikal photo")
        static let factTempleTitle = LocalizedStringResource("places.tikal.fact.temple.title", defaultValue: "Temple IV", comment: "Fact label for Tikal")
        static let factTempleValue = LocalizedStringResource("places.tikal.fact.temple.value", defaultValue: "About 65 m tall", comment: "Fact value for Tikal")
        static let factDynastyTitle = LocalizedStringResource("places.tikal.fact.dynasty.title", defaultValue: "Dynasty", comment: "Fact label for Tikal")
        static let factDynastyValue = LocalizedStringResource("places.tikal.fact.dynasty.value", defaultValue: "At least 33 known rulers", comment: "Fact value for Tikal")
        static let factHeritageTitle = LocalizedStringResource("places.tikal.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Tikal")
        static let factHeritageValue = LocalizedStringResource("places.tikal.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1979", comment: "Fact value for Tikal")
    }
    enum Palenque {
        static let name = LocalizedStringResource("places.palenque.name", defaultValue: "Palenque", comment: "Name of Palenque")
        static let subtitle = LocalizedStringResource("places.palenque.subtitle", defaultValue: "Maya city and the tomb of King Pakal", comment: "Short description under the name of Palenque")
        static let country = LocalizedStringResource("places.palenque.country", defaultValue: "Mexico", comment: "Country where Palenque is")
        static let summary = LocalizedStringResource("places.palenque.summary", defaultValue: "Palenque, in the foothills of Chiapas, was a Maya city that reached its height in the 7th century CE under K'inich Janaab Pakal. His Temple of the Inscriptions holds one of the longest Maya texts and, deep inside, his tomb, found in 1952 with a carved sarcophagus lid and a jade mask. The city declined after 800 CE and the forest closed over it.", comment: "Summary paragraph about Palenque")
        static let imageCredit = LocalizedStringResource("places.palenque.imageCredit", defaultValue: "Photo: Bernard DUPONT, CC BY-SA 2.0, via Wikimedia Commons", comment: "Photographer and license of the Palenque photo")
        static let factPakalTitle = LocalizedStringResource("places.palenque.fact.pakal.title", defaultValue: "King Pakal", comment: "Fact label for Palenque")
        static let factPakalValue = LocalizedStringResource("places.palenque.fact.pakal.value", defaultValue: "Ruled 615–683 CE", comment: "Fact value for Palenque")
        static let factTombTitle = LocalizedStringResource("places.palenque.fact.tomb.title", defaultValue: "Tomb found", comment: "Fact label for Palenque")
        static let factTombValue = LocalizedStringResource("places.palenque.fact.tomb.value", defaultValue: "1952, by Alberto Ruz Lhuillier", comment: "Fact value for Palenque")
        static let factHeritageTitle = LocalizedStringResource("places.palenque.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Palenque")
        static let factHeritageValue = LocalizedStringResource("places.palenque.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Palenque")
    }
    enum MesaVerde {
        static let name = LocalizedStringResource("places.mesaverde.name", defaultValue: "Cliff Palace, Mesa Verde", comment: "Name of Cliff Palace, Mesa Verde")
        static let subtitle = LocalizedStringResource("places.mesaverde.subtitle", defaultValue: "Largest cliff dwelling in North America", comment: "Short description under the name of Cliff Palace, Mesa Verde")
        static let country = LocalizedStringResource("places.mesaverde.country", defaultValue: "United States", comment: "Country where Cliff Palace, Mesa Verde is")
        static let summary = LocalizedStringResource("places.mesaverde.summary", defaultValue: "Cliff Palace sits in a sandstone alcove in Mesa Verde, Colorado. Ancestral Puebloans built it between about 1190 and 1260 CE, with around 150 rooms and 23 kivas for perhaps 100 people. By about 1300 the whole region had been left, probably after long droughts and conflict, and its people moved south to the Rio Grande and Arizona, where their descendants still live.", comment: "Summary paragraph about Cliff Palace, Mesa Verde")
        static let imageCredit = LocalizedStringResource("places.mesaverde.imageCredit", defaultValue: "Photo: Tobi 87, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Cliff Palace, Mesa Verde photo")
        static let factRoomsTitle = LocalizedStringResource("places.mesaverde.fact.rooms.title", defaultValue: "Rooms", comment: "Fact label for Cliff Palace, Mesa Verde")
        static let factRoomsValue = LocalizedStringResource("places.mesaverde.fact.rooms.value", defaultValue: "About 150, with 23 kivas", comment: "Fact value for Cliff Palace, Mesa Verde")
        static let factFoundTitle = LocalizedStringResource("places.mesaverde.fact.found.title", defaultValue: "Rediscovered", comment: "Fact label for Cliff Palace, Mesa Verde")
        static let factFoundValue = LocalizedStringResource("places.mesaverde.fact.found.value", defaultValue: "1888, by ranchers Richard Wetherill and Charlie Mason", comment: "Fact value for Cliff Palace, Mesa Verde")
        static let factHeritageTitle = LocalizedStringResource("places.mesaverde.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Cliff Palace, Mesa Verde")
        static let factHeritageValue = LocalizedStringResource("places.mesaverde.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1978", comment: "Fact value for Cliff Palace, Mesa Verde")
    }
    enum Moundville {
        static let name = LocalizedStringResource("places.moundville.name", defaultValue: "Moundville", comment: "Name of Moundville")
        static let subtitle = LocalizedStringResource("places.moundville.subtitle", defaultValue: "Mississippian town of 29 earthen mounds", comment: "Short description under the name of Moundville")
        static let country = LocalizedStringResource("places.moundville.country", defaultValue: "United States", comment: "Country where Moundville is")
        static let summary = LocalizedStringResource("places.moundville.summary", defaultValue: "Moundville, on the Black Warrior River in Alabama, was one of the largest towns of the Mississippian world. Between about 1120 and 1450 CE its people raised 29 platform mounds around a great plaza, the tallest about 17 m high, and ringed the town with a wooden palisade. Most people moved out after 1300, but it remained a religious centre and burial ground for the elite.", comment: "Summary paragraph about Moundville")
        static let imageCredit = LocalizedStringResource("places.moundville.imageCredit", defaultValue: "Photo: Altairisfar (Jeffrey Reed), CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Moundville photo")
        static let factMoundsTitle = LocalizedStringResource("places.moundville.fact.mounds.title", defaultValue: "Mounds", comment: "Fact label for Moundville")
        static let factMoundsValue = LocalizedStringResource("places.moundville.fact.mounds.value", defaultValue: "29 around a central plaza", comment: "Fact value for Moundville")
        static let factMoundBTitle = LocalizedStringResource("places.moundville.fact.moundB.title", defaultValue: "Mound B", comment: "Fact label for Moundville")
        static let factMoundBValue = LocalizedStringResource("places.moundville.fact.moundB.value", defaultValue: "About 17 m tall", comment: "Fact value for Moundville")
        static let factLandmarkTitle = LocalizedStringResource("places.moundville.fact.landmark.title", defaultValue: "Protected", comment: "Fact label for Moundville")
        static let factLandmarkValue = LocalizedStringResource("places.moundville.fact.landmark.value", defaultValue: "US National Historic Landmark since 1964", comment: "Fact value for Moundville")
    }
    enum Sacsayhuaman {
        static let name = LocalizedStringResource("places.sacsayhuaman.name", defaultValue: "Sacsayhuamán", comment: "Name of Sacsayhuamán")
        static let subtitle = LocalizedStringResource("places.sacsayhuaman.subtitle", defaultValue: "Inca walls above Cusco", comment: "Short description under the name of Sacsayhuamán")
        static let country = LocalizedStringResource("places.sacsayhuaman.country", defaultValue: "Peru", comment: "Country where Sacsayhuamán is")
        static let summary = LocalizedStringResource("places.sacsayhuaman.summary", defaultValue: "Sacsayhuamán stands on a hill above Cusco, the Inca capital. Begun under the emperor Pachacuti in the 15th century, its three zigzag terraces are built of huge limestone blocks, some over 100 tonnes, cut to fit so tightly that no mortar was needed. In 1536 it was fought over during Manco Inca's siege of Cusco, and afterwards the Spanish took many of its stones to build their city.", comment: "Summary paragraph about Sacsayhuamán")
        static let imageCredit = LocalizedStringResource("places.sacsayhuaman.imageCredit", defaultValue: "Photo: Diego Delso, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Sacsayhuamán photo")
        static let factBuilderTitle = LocalizedStringResource("places.sacsayhuaman.fact.builder.title", defaultValue: "Begun by", comment: "Fact label for Sacsayhuamán")
        static let factBuilderValue = LocalizedStringResource("places.sacsayhuaman.fact.builder.value", defaultValue: "Pachacuti, 15th century", comment: "Fact value for Sacsayhuamán")
        static let factBattleTitle = LocalizedStringResource("places.sacsayhuaman.fact.battle.title", defaultValue: "Battle", comment: "Fact label for Sacsayhuamán")
        static let factBattleValue = LocalizedStringResource("places.sacsayhuaman.fact.battle.value", defaultValue: "Siege of Cusco, 1536", comment: "Fact value for Sacsayhuamán")
        static let factHeritageTitle = LocalizedStringResource("places.sacsayhuaman.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Sacsayhuamán")
        static let factHeritageValue = LocalizedStringResource("places.sacsayhuaman.fact.heritage.value", defaultValue: "Part of the City of Cuzco, UNESCO 1983", comment: "Fact value for Sacsayhuamán")
    }
    enum Ollantaytambo {
        static let name = LocalizedStringResource("places.ollantaytambo.name", defaultValue: "Ollantaytambo", comment: "Name of Ollantaytambo")
        static let subtitle = LocalizedStringResource("places.ollantaytambo.subtitle", defaultValue: "Inca town and fortress in the Sacred Valley", comment: "Short description under the name of Ollantaytambo")
        static let country = LocalizedStringResource("places.ollantaytambo.country", defaultValue: "Peru", comment: "Country where Ollantaytambo is")
        static let summary = LocalizedStringResource("places.ollantaytambo.summary", defaultValue: "Ollantaytambo, in the Sacred Valley of the Urubamba, was rebuilt by Pachacuti in the 15th century as a royal estate. Steep farming terraces climb to a temple hill with six huge pink granite blocks, and the town below still follows its Inca street plan. In 1537 Manco Inca defeated a Spanish force here before retreating to Vilcabamba.", comment: "Summary paragraph about Ollantaytambo")
        static let imageCredit = LocalizedStringResource("places.ollantaytambo.imageCredit", defaultValue: "Photo: FLASHPACKER TRAVELGUIDE, CC BY-SA 2.0, via Wikimedia Commons", comment: "Photographer and license of the Ollantaytambo photo")
        static let factGridTitle = LocalizedStringResource("places.ollantaytambo.fact.grid.title", defaultValue: "Town plan", comment: "Fact label for Ollantaytambo")
        static let factGridValue = LocalizedStringResource("places.ollantaytambo.fact.grid.value", defaultValue: "Inca street grid, still lived in", comment: "Fact value for Ollantaytambo")
        static let factMonolithsTitle = LocalizedStringResource("places.ollantaytambo.fact.monoliths.title", defaultValue: "Six Monoliths", comment: "Fact label for Ollantaytambo")
        static let factMonolithsValue = LocalizedStringResource("places.ollantaytambo.fact.monoliths.value", defaultValue: "Pink granite brought across the valley", comment: "Fact value for Ollantaytambo")
        static let factBattleTitle = LocalizedStringResource("places.ollantaytambo.fact.battle.title", defaultValue: "Battle", comment: "Fact label for Ollantaytambo")
        static let factBattleValue = LocalizedStringResource("places.ollantaytambo.fact.battle.value", defaultValue: "Manco Inca's victory, 1537", comment: "Fact value for Ollantaytambo")
    }
}
