//
//  L10n+PeopleContentAmericas.swift
//  ancientPlaces
//

// Content for the built-in peoples of North and South America. Hard-coded content is user-facing, so it is localized too.
// Facts checked against Britannica, World History Encyclopedia, UNESCO and museum sources.
// Interpretations that scholars still debate are worded as such.

import Foundation

extension L10n.Peoples {
    enum Olmecs {
        static let name = LocalizedStringResource("peoples.olmecs.name", defaultValue: "Olmecs", comment: "Name of the people Olmecs")
        static let subtitle = LocalizedStringResource("peoples.olmecs.subtitle", defaultValue: "Early civilization of the Gulf Coast", comment: "Short description under the name of the people Olmecs")
        static let period = LocalizedStringResource("peoples.olmecs.period", defaultValue: "c. 1500–400 BCE", comment: "Approximate time span of the people Olmecs")
        static let region = LocalizedStringResource("peoples.olmecs.region", defaultValue: "Gulf Coast of Mexico", comment: "Region where the people Olmecs lived")
        static let summary = LocalizedStringResource("peoples.olmecs.summary", defaultValue: "The Olmecs lived in the hot, wet lowlands of today's Veracruz and Tabasco. They built the first large ceremonial centers in Mesoamerica, at San Lorenzo and later La Venta, and carved colossal heads of basalt brought from distant mountains. Many later Mesoamerican ideas, like the ballgame and jade offerings, appear first with them.", comment: "Summary paragraph about the people Olmecs")
        static let religion = LocalizedStringResource("peoples.olmecs.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Olmecs")
        static let religionSummary = LocalizedStringResource("peoples.olmecs.religionSummary", defaultValue: "The Olmecs left carvings but no texts we can read, so their beliefs are inferred. Their art mixes human and jaguar features, and buried offerings of jade and serpentine suggest rites tied to rulers, rain and fertility. Names like 'were-jaguar' are modern labels.", comment: "Paragraph about the religion of the people Olmecs")
        static let imageCaption = LocalizedStringResource("peoples.olmecs.imageCaption", defaultValue: "Colossal Head 1 from San Lorenzo, Museum of Anthropology of Xalapa", comment: "Caption under the photo of the people Olmecs: what the photo shows")
    }
    enum Teotihuacanos {
        static let name = LocalizedStringResource("peoples.teotihuacanos.name", defaultValue: "Teotihuacanos", comment: "Name of the people Teotihuacanos")
        static let subtitle = LocalizedStringResource("peoples.teotihuacanos.subtitle", defaultValue: "People of a great Mesoamerican city", comment: "Short description under the name of the people Teotihuacanos")
        static let period = LocalizedStringResource("peoples.teotihuacanos.period", defaultValue: "c. 100 BCE–550 CE", comment: "Approximate time span of the people Teotihuacanos")
        static let region = LocalizedStringResource("peoples.teotihuacanos.region", defaultValue: "Valley of Mexico", comment: "Region where the people Teotihuacanos lived")
        static let summary = LocalizedStringResource("peoples.teotihuacanos.summary", defaultValue: "We do not know what the people of Teotihuacan called themselves. At its height their city may have held 100,000 people living in stone apartment compounds, including neighborhoods of migrants from Oaxaca and the Maya region. Teotihuacan's influence reached as far as the Maya city of Tikal.", comment: "Summary paragraph about the people Teotihuacanos")
        static let religion = LocalizedStringResource("peoples.teotihuacanos.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Teotihuacanos")
        static let religionSummary = LocalizedStringResource("peoples.teotihuacanos.religionSummary", defaultValue: "Murals and carvings show gods that later peoples also worshipped, like a Storm God and the Feathered Serpent. Their names in Teotihuacan's own language are unknown. The city was laid out as a sacred landscape, with pyramids aligned to the sky and the mountains.", comment: "Paragraph about the religion of the people Teotihuacanos")
        static let imageCaption = LocalizedStringResource("peoples.teotihuacanos.imageCaption", defaultValue: "Stone mask from Teotihuacan, Musée du quai Branly, Paris", comment: "Caption under the photo of the people Teotihuacanos: what the photo shows")
    }
    enum Maya {
        static let name = LocalizedStringResource("peoples.maya.name", defaultValue: "Maya", comment: "Name of the people Maya")
        static let subtitle = LocalizedStringResource("peoples.maya.subtitle", defaultValue: "Civilization of kings and scribes", comment: "Short description under the name of the people Maya")
        static let period = LocalizedStringResource("peoples.maya.period", defaultValue: "c. 2000 BCE–1697 CE", comment: "Approximate time span of the people Maya")
        static let region = LocalizedStringResource("peoples.maya.region", defaultValue: "Yucatán, Guatemala and Belize", comment: "Region where the people Maya lived")
        static let summary = LocalizedStringResource("peoples.maya.summary", defaultValue: "The Maya built hundreds of cities in the forests and plains of southern Mexico and Central America. They developed the most complete writing system of the ancient Americas, a precise calendar and astronomy. Their cities declined at different times, but millions of Maya people live in the region today.", comment: "Summary paragraph about the people Maya")
        static let religion = LocalizedStringResource("peoples.maya.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Maya")
        static let religionSummary = LocalizedStringResource("peoples.maya.religionSummary", defaultValue: "The Maya worshipped many gods of rain, maize, sun and death, and their kings led rituals that linked people to the gods and ancestors. Readable inscriptions and books, like the Dresden Codex, record rites and calendars. At Chichén Itzá, the Feathered Serpent Kukulcán was especially important.", comment: "Paragraph about the religion of the people Maya")
        static let imageCaption = LocalizedStringResource("peoples.maya.imageCaption", defaultValue: "Murals in the Temple of the Murals, Bonampak (c. 790 CE)", comment: "Caption under the photo of the people Maya: what the photo shows")
    }
    enum Mississippians {
        static let name = LocalizedStringResource("peoples.mississippians.name", defaultValue: "Mississippians", comment: "Name of the people Mississippians")
        static let subtitle = LocalizedStringResource("peoples.mississippians.subtitle", defaultValue: "Mound-building farmers", comment: "Short description under the name of the people Mississippians")
        static let period = LocalizedStringResource("peoples.mississippians.period", defaultValue: "c. 800–1600 CE", comment: "Approximate time span of the people Mississippians")
        static let region = LocalizedStringResource("peoples.mississippians.region", defaultValue: "Mississippi Valley and the Southeast", comment: "Region where the people Mississippians lived")
        static let summary = LocalizedStringResource("peoples.mississippians.summary", defaultValue: "Mississippian peoples farmed maize along the rivers of the American Midwest and Southeast and built towns around earthen platform mounds. Cahokia was their largest center. Many Native nations of the Southeast and Midwest, such as the Muscogee and Osage, are among their descendants.", comment: "Summary paragraph about the people Mississippians")
        static let religion = LocalizedStringResource("peoples.mississippians.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Mississippians")
        static let religionSummary = LocalizedStringResource("peoples.mississippians.religionSummary", defaultValue: "No writing survives, but shared images on shell, copper and stone show winged 'Birdman' figures, serpents and sun symbols. Scholars compare them with the stories of descendant nations, though how closely they match is debated. Mound 72 at Cahokia shows that elaborate rituals surrounded death.", comment: "Paragraph about the religion of the people Mississippians")
        static let imageCaption = LocalizedStringResource("peoples.mississippians.imageCaption", defaultValue: "Kneeling figure effigy jar, Late Mississippian (1350–1550 CE)", comment: "Caption under the photo of the people Mississippians: what the photo shows")
    }
    enum AncestralPuebloans {
        static let name = LocalizedStringResource("peoples.ancestralPuebloans.name", defaultValue: "Ancestral Puebloans", comment: "Name of the people Ancestral Puebloans")
        static let subtitle = LocalizedStringResource("peoples.ancestralPuebloans.subtitle", defaultValue: "Builders of the Four Corners", comment: "Short description under the name of the people Ancestral Puebloans")
        static let period = LocalizedStringResource("peoples.ancestralPuebloans.period", defaultValue: "c. 1–1300 CE", comment: "Approximate time span of the people Ancestral Puebloans")
        static let region = LocalizedStringResource("peoples.ancestralPuebloans.region", defaultValue: "Four Corners, southwestern United States", comment: "Region where the people Ancestral Puebloans lived")
        static let summary = LocalizedStringResource("peoples.ancestralPuebloans.summary", defaultValue: "The Ancestral Puebloans farmed maize, beans and squash in the dry Four Corners region. They are known for multi-story great houses at Chaco Canyon and later cliff dwellings at Mesa Verde. Around 1300 CE they moved south and east, and today's Hopi, Zuni and Rio Grande Pueblos are their descendants.", comment: "Summary paragraph about the people Ancestral Puebloans")
        static let religion = LocalizedStringResource("peoples.ancestralPuebloans.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Ancestral Puebloans")
        static let religionSummary = LocalizedStringResource("peoples.ancestralPuebloans.religionSummary", defaultValue: "Round, partly underground rooms called kivas were used for gatherings and ceremonies, as they still are in Pueblo communities today. Turquoise offerings, cacao drinking and buildings aligned to the sun and moon suggest a rich ritual life. Living Pueblo peoples hold their own knowledge of these places.", comment: "Paragraph about the religion of the people Ancestral Puebloans")
        static let imageCaption = LocalizedStringResource("peoples.ancestralPuebloans.imageCaption", defaultValue: "Cliff Palace, Mesa Verde (c. 1200 CE)", comment: "Caption under the photo of the people Ancestral Puebloans: what the photo shows")
    }
    enum CaralPeople {
        static let name = LocalizedStringResource("peoples.caralPeople.name", defaultValue: "Caral-Supe people", comment: "Name of the people Caral-Supe people")
        static let subtitle = LocalizedStringResource("peoples.caralPeople.subtitle", defaultValue: "Earliest city builders of the Americas", comment: "Short description under the name of the people Caral-Supe people")
        static let period = LocalizedStringResource("peoples.caralPeople.period", defaultValue: "c. 3000–1800 BCE", comment: "Approximate time span of the people Caral-Supe people")
        static let region = LocalizedStringResource("peoples.caralPeople.region", defaultValue: "Supe Valley, coastal Peru", comment: "Region where the people Caral-Supe people lived")
        static let summary = LocalizedStringResource("peoples.caralPeople.summary", defaultValue: "The people of the Caral-Supe (or Norte Chico) civilization built more than 20 settlements with monumental architecture on Peru's north-central coast. They grew cotton, squash and beans and traded with fishing villages for anchovies and sardines. They had neither pottery nor writing, but may have used knotted cords to keep records.", comment: "Summary paragraph about the people Caral-Supe people")
        static let religion = LocalizedStringResource("peoples.caralPeople.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Caral-Supe people")
        static let religionSummary = LocalizedStringResource("peoples.caralPeople.religionSummary", defaultValue: "Without writing, their beliefs are known only from buildings and offerings. Sunken circular plazas and fire altars with ventilation channels suggest public ceremonies with burnt offerings. Flutes and horns of bone show that music had a place in ritual.", comment: "Paragraph about the religion of the people Caral-Supe people")
        static let imageCaption = LocalizedStringResource("peoples.caralPeople.imageCaption", defaultValue: "View over the Sacred City of Caral", comment: "Caption under the photo of the people Caral-Supe people: what the photo shows")
    }
    enum ChavinPeople {
        static let name = LocalizedStringResource("peoples.chavinPeople.name", defaultValue: "Chavín", comment: "Name of the people Chavín")
        static let subtitle = LocalizedStringResource("peoples.chavinPeople.subtitle", defaultValue: "Andean pilgrimage culture", comment: "Short description under the name of the people Chavín")
        static let period = LocalizedStringResource("peoples.chavinPeople.period", defaultValue: "c. 1200–500 BCE", comment: "Approximate time span of the people Chavín")
        static let region = LocalizedStringResource("peoples.chavinPeople.region", defaultValue: "Northern highlands of Peru", comment: "Region where the people Chavín lived")
        static let summary = LocalizedStringResource("peoples.chavinPeople.summary", defaultValue: "The Chavín culture takes its name from Chavín de Huántar, a temple center high in the Andes. Its art style, full of jaguars, eagles, serpents and caymans, spread across much of Peru. Many scholars see Chavín as a shared religious movement rather than an empire.", comment: "Summary paragraph about the people Chavín")
        static let religion = LocalizedStringResource("peoples.chavinPeople.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Chavín")
        static let religionSummary = LocalizedStringResource("peoples.chavinPeople.religionSummary", defaultValue: "Carved stones show fanged beings that mix human and animal features. The temple's dark galleries, water channels and conch-shell trumpets suggest rites designed to awe pilgrims. Images of the San Pedro cactus hint at the use of mind-altering plants.", comment: "Paragraph about the religion of the people Chavín")
        static let imageCaption = LocalizedStringResource("peoples.chavinPeople.imageCaption", defaultValue: "Tenon head of a feline, Museo Nacional Chavín", comment: "Caption under the photo of the people Chavín: what the photo shows")
    }
    enum Nasca {
        static let name = LocalizedStringResource("peoples.nasca.name", defaultValue: "Nasca", comment: "Name of the people Nasca")
        static let subtitle = LocalizedStringResource("peoples.nasca.subtitle", defaultValue: "Desert artists of southern Peru", comment: "Short description under the name of the people Nasca")
        static let period = LocalizedStringResource("peoples.nasca.period", defaultValue: "c. 100 BCE–700 CE", comment: "Approximate time span of the people Nasca")
        static let region = LocalizedStringResource("peoples.nasca.region", defaultValue: "South coast of Peru", comment: "Region where the people Nasca lived")
        static let summary = LocalizedStringResource("peoples.nasca.summary", defaultValue: "The Nasca lived in river valleys of one of the driest deserts on Earth. They made finely painted pottery and textiles, and drew the famous lines on the plains. Their ceremonial center was Cahuachi, a group of adobe mounds visited for gatherings and offerings.", comment: "Summary paragraph about the people Nasca")
        static let religion = LocalizedStringResource("peoples.nasca.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Nasca")
        static let religionSummary = LocalizedStringResource("peoples.nasca.religionSummary", defaultValue: "Nasca pottery shows mythical beings that combine human, cat, bird and orca features. Many researchers link the lines and figures to rituals for water and fertility. Without writing, the meaning of these images is inferred.", comment: "Paragraph about the religion of the people Nasca")
        static let imageCaption = LocalizedStringResource("peoples.nasca.imageCaption", defaultValue: "'Happy fisherman' vessel, Nasca culture, Walters Art Museum", comment: "Caption under the photo of the people Nasca: what the photo shows")
    }
    enum TiwanakuPeople {
        static let name = LocalizedStringResource("peoples.tiwanakuPeople.name", defaultValue: "Tiwanaku", comment: "Name of the people Tiwanaku")
        static let subtitle = LocalizedStringResource("peoples.tiwanakuPeople.subtitle", defaultValue: "Andean state of the high plateau", comment: "Short description under the name of the people Tiwanaku")
        static let period = LocalizedStringResource("peoples.tiwanakuPeople.period", defaultValue: "c. 500–1000 CE", comment: "Approximate time span of the people Tiwanaku")
        static let region = LocalizedStringResource("peoples.tiwanakuPeople.region", defaultValue: "Lake Titicaca basin, Bolivia and Peru", comment: "Region where the people Tiwanaku lived")
        static let summary = LocalizedStringResource("peoples.tiwanakuPeople.summary", defaultValue: "The Tiwanaku state grew on the high plateau around Lake Titicaca. Its farmers used raised fields to grow potatoes and other crops in the cold, and herded llamas and alpacas. Colonies and trade carried Tiwanaku goods to the coasts of Peru and Chile. The state declined around 1000 CE, possibly during a long drought.", comment: "Summary paragraph about the people Tiwanaku")
        static let religion = LocalizedStringResource("peoples.tiwanakuPeople.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Tiwanaku")
        static let religionSummary = LocalizedStringResource("peoples.tiwanakuPeople.religionSummary", defaultValue: "Large stone statues hold drinking cups and trays used for snuff, suggesting rituals with beer and mind-altering plants. A front-facing god holding two staffs, carved on the Gate of the Sun, was central. Centuries later the Inca told of their creator god rising from Lake Titicaca.", comment: "Paragraph about the religion of the people Tiwanaku")
        static let imageCaption = LocalizedStringResource("peoples.tiwanakuPeople.imageCaption", defaultValue: "Ponce Monolith, Kalasasaya, Tiwanaku", comment: "Caption under the photo of the people Tiwanaku: what the photo shows")
    }
    enum Inca {
        static let name = LocalizedStringResource("peoples.inca.name", defaultValue: "Inca", comment: "Name of the people Inca")
        static let subtitle = LocalizedStringResource("peoples.inca.subtitle", defaultValue: "Empire of the Andes", comment: "Short description under the name of the people Inca")
        static let period = LocalizedStringResource("peoples.inca.period", defaultValue: "c. 1400–1533 CE", comment: "Approximate time span of the people Inca")
        static let region = LocalizedStringResource("peoples.inca.region", defaultValue: "Andes, from Ecuador to Chile", comment: "Region where the people Inca lived")
        static let summary = LocalizedStringResource("peoples.inca.summary", defaultValue: "From their capital Cusco, the Inca built the largest empire of the ancient Americas in less than a century. They ruled millions of people through roads, storehouses and labor service, and kept records on knotted cords called khipu. The Spanish conquest began in 1532, and Quechua, their language, is still spoken by millions.", comment: "Summary paragraph about the people Inca")
        static let religion = LocalizedStringResource("peoples.inca.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Inca")
        static let religionSummary = LocalizedStringResource("peoples.inca.religionSummary", defaultValue: "The Inca ruler was seen as the son of the sun god Inti. People also honored Viracocha the creator, Pachamama the earth and countless sacred places called huacas, from springs to mountain peaks. Much of what we know was written down by Spanish and Andean writers after the conquest.", comment: "Paragraph about the religion of the people Inca")
        static let imageCaption = LocalizedStringResource("peoples.inca.imageCaption", defaultValue: "Khipu, Inca, Larco Museum, Lima", comment: "Caption under the photo of the people Inca: what the photo shows")
    }
}
