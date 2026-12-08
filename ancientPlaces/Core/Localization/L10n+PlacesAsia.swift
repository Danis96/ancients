//
//  L10n+PlacesAsia.swift
//  ancientPlaces
//

// Content for the built-in places in Asia. Hard-coded content is user-facing, so it is localized too.
// Facts checked against UNESCO, Britannica and Wikipedia.

import Foundation

extension L10n.Places {
    enum Persepolis {
        static let name = LocalizedStringResource("places.persepolis.name", defaultValue: "Persepolis", comment: "Name of Persepolis")
        static let subtitle = LocalizedStringResource("places.persepolis.subtitle", defaultValue: "Ceremonial capital of the Persian Empire", comment: "Short description under the name of Persepolis")
        static let country = LocalizedStringResource("places.persepolis.country", defaultValue: "Iran", comment: "Country where Persepolis is")
        static let summary = LocalizedStringResource("places.persepolis.summary", defaultValue: "Darius the Great began Persepolis around 518 BCE as a ceremonial capital of the Achaemenid Empire. Its stone terrace held vast columned halls, and its carved stairways show delegations from across the empire bringing gifts to the king. Alexander the Great captured the city and burned it in 330 BCE.", comment: "Summary paragraph about Persepolis")
        static let imageCredit = LocalizedStringResource("places.persepolis.imageCredit", defaultValue: "Photo: Skot, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Persepolis photo")
        static let factApadanaTitle = LocalizedStringResource("places.persepolis.fact.apadana.title", defaultValue: "Apadana hall", comment: "Fact label for Persepolis")
        static let factApadanaValue = LocalizedStringResource("places.persepolis.fact.apadana.value", defaultValue: "72 columns, about 20 m tall", comment: "Fact value for Persepolis")
        static let factGateTitle = LocalizedStringResource("places.persepolis.fact.gate.title", defaultValue: "Gate of All Nations", comment: "Fact label for Persepolis")
        static let factGateValue = LocalizedStringResource("places.persepolis.fact.gate.value", defaultValue: "Built under Xerxes I", comment: "Fact value for Persepolis")
        static let factHeritageTitle = LocalizedStringResource("places.persepolis.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Persepolis")
        static let factHeritageValue = LocalizedStringResource("places.persepolis.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1979", comment: "Fact value for Persepolis")
    }
    enum Petra {
        static let name = LocalizedStringResource("places.petra.name", defaultValue: "Petra", comment: "Name of Petra")
        static let subtitle = LocalizedStringResource("places.petra.subtitle", defaultValue: "Rock-cut city of the Nabataeans", comment: "Short description under the name of Petra")
        static let country = LocalizedStringResource("places.petra.country", defaultValue: "Jordan", comment: "Country where Petra is")
        static let summary = LocalizedStringResource("places.petra.summary", defaultValue: "Petra was the capital of the Nabataeans, Arab traders who grew rich on the incense routes. They carved temples and tombs straight into its red sandstone cliffs, most famously the Treasury, and channelled scarce rain into cisterns. Rome annexed Petra in 106 CE, and after a major earthquake in 363 the city slowly declined.", comment: "Summary paragraph about Petra")
        static let imageCredit = LocalizedStringResource("places.petra.imageCredit", defaultValue: "Photo: Vyacheslav Argenberg, CC BY 4.0, via Wikimedia Commons", comment: "Photographer and license of the Petra photo")
        static let factSiqTitle = LocalizedStringResource("places.petra.fact.siq.title", defaultValue: "The Siq", comment: "Fact label for Petra")
        static let factSiqValue = LocalizedStringResource("places.petra.fact.siq.value", defaultValue: "A gorge about 1.2 km long leads in", comment: "Fact value for Petra")
        static let factRediscoveredTitle = LocalizedStringResource("places.petra.fact.rediscovered.title", defaultValue: "Shown to Europe", comment: "Fact label for Petra")
        static let factRediscoveredValue = LocalizedStringResource("places.petra.fact.rediscovered.value", defaultValue: "By Johann Ludwig Burckhardt in 1812", comment: "Fact value for Petra")
        static let factHeritageTitle = LocalizedStringResource("places.petra.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Petra")
        static let factHeritageValue = LocalizedStringResource("places.petra.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1985", comment: "Fact value for Petra")
    }
    enum Babylon {
        static let name = LocalizedStringResource("places.babylon.name", defaultValue: "Babylon", comment: "Name of Babylon")
        static let subtitle = LocalizedStringResource("places.babylon.subtitle", defaultValue: "City of Hammurabi and Nebuchadnezzar", comment: "Short description under the name of Babylon")
        static let country = LocalizedStringResource("places.babylon.country", defaultValue: "Iraq", comment: "Country where Babylon is")
        static let summary = LocalizedStringResource("places.babylon.summary", defaultValue: "Babylon on the Euphrates became a great power under Hammurabi in the 18th century BCE, and again under Nebuchadnezzar II in the 6th century BCE, when it was one of the largest cities in the world. Its blue-glazed Ishtar Gate and the ziggurat Etemenanki, likely the model for the Tower of Babel, date from this later time.", comment: "Summary paragraph about Babylon")
        static let imageCredit = LocalizedStringResource("places.babylon.imageCredit", defaultValue: "Photo: Osama Shukir Muhammed Amin, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Babylon photo")
        static let factIshtarTitle = LocalizedStringResource("places.babylon.fact.ishtar.title", defaultValue: "Ishtar Gate", comment: "Fact label for Babylon")
        static let factIshtarValue = LocalizedStringResource("places.babylon.fact.ishtar.value", defaultValue: "Rebuilt in the Pergamon Museum, Berlin", comment: "Fact value for Babylon")
        static let factCodeTitle = LocalizedStringResource("places.babylon.fact.code.title", defaultValue: "Code of Hammurabi", comment: "Fact label for Babylon")
        static let factCodeValue = LocalizedStringResource("places.babylon.fact.code.value", defaultValue: "Law code of about 1754 BCE", comment: "Fact value for Babylon")
        static let factHeritageTitle = LocalizedStringResource("places.babylon.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Babylon")
        static let factHeritageValue = LocalizedStringResource("places.babylon.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2019", comment: "Fact value for Babylon")
    }
    enum Catalhoyuk {
        static let name = LocalizedStringResource("places.catalhoyuk.name", defaultValue: "Çatalhöyük", comment: "Name of Çatalhöyük")
        static let subtitle = LocalizedStringResource("places.catalhoyuk.subtitle", defaultValue: "Neolithic town of mud-brick houses", comment: "Short description under the name of Çatalhöyük")
        static let country = LocalizedStringResource("places.catalhoyuk.country", defaultValue: "Turkey", comment: "Country where Çatalhöyük is")
        static let summary = LocalizedStringResource("places.catalhoyuk.summary", defaultValue: "Çatalhöyük on the Konya Plain was home to thousands of people from about 7100 to 5700 BCE. Its mud-brick houses were packed so tightly that there were no streets: people walked across the roofs and climbed in through openings using ladders. Inside, walls were painted and set with plastered bull horns, and the dead were buried under the floors.", comment: "Summary paragraph about Çatalhöyük")
        static let imageCredit = LocalizedStringResource("places.catalhoyuk.imageCredit", defaultValue: "Photo: Omar Hoftun, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Çatalhöyük photo")
        static let factStreetsTitle = LocalizedStringResource("places.catalhoyuk.fact.streets.title", defaultValue: "Streets", comment: "Fact label for Çatalhöyük")
        static let factStreetsValue = LocalizedStringResource("places.catalhoyuk.fact.streets.value", defaultValue: "None: people moved across the roofs", comment: "Fact value for Çatalhöyük")
        static let factPopulationTitle = LocalizedStringResource("places.catalhoyuk.fact.population.title", defaultValue: "Population", comment: "Fact label for Çatalhöyük")
        static let factPopulationValue = LocalizedStringResource("places.catalhoyuk.fact.population.value", defaultValue: "Perhaps 3,500–8,000 people", comment: "Fact value for Çatalhöyük")
        static let factHeritageTitle = LocalizedStringResource("places.catalhoyuk.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Çatalhöyük")
        static let factHeritageValue = LocalizedStringResource("places.catalhoyuk.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2012", comment: "Fact value for Çatalhöyük")
    }
    enum Hattusa {
        static let name = LocalizedStringResource("places.hattusa.name", defaultValue: "Hattusa", comment: "Name of Hattusa")
        static let subtitle = LocalizedStringResource("places.hattusa.subtitle", defaultValue: "Capital of the Hittite Empire", comment: "Short description under the name of Hattusa")
        static let country = LocalizedStringResource("places.hattusa.country", defaultValue: "Turkey", comment: "Country where Hattusa is")
        static let summary = LocalizedStringResource("places.hattusa.summary", defaultValue: "Hattusa was the capital of the Hittites, who ruled much of Anatolia and northern Syria in the Late Bronze Age. Its walls ran for more than 6 km, entered through gates guarded by carved lions and sphinxes. Clay tablets from its archives include the Hittite copy of the oldest known peace treaty, made with Egypt in 1259 BCE.", comment: "Summary paragraph about Hattusa")
        static let imageCredit = LocalizedStringResource("places.hattusa.imageCredit", defaultValue: "Photo: Bernard Gagnon, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Hattusa photo")
        static let factTabletsTitle = LocalizedStringResource("places.hattusa.fact.tablets.title", defaultValue: "Clay tablets", comment: "Fact label for Hattusa")
        static let factTabletsValue = LocalizedStringResource("places.hattusa.fact.tablets.value", defaultValue: "About 30,000 found", comment: "Fact value for Hattusa")
        static let factGateTitle = LocalizedStringResource("places.hattusa.fact.gate.title", defaultValue: "Lion Gate", comment: "Fact label for Hattusa")
        static let factGateValue = LocalizedStringResource("places.hattusa.fact.gate.value", defaultValue: "Guards the southwest entrance", comment: "Fact value for Hattusa")
        static let factHeritageTitle = LocalizedStringResource("places.hattusa.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Hattusa")
        static let factHeritageValue = LocalizedStringResource("places.hattusa.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1986", comment: "Fact value for Hattusa")
    }
    enum Ephesus {
        static let name = LocalizedStringResource("places.ephesus.name", defaultValue: "Ephesus", comment: "Name of Ephesus")
        static let subtitle = LocalizedStringResource("places.ephesus.subtitle", defaultValue: "Greek and Roman port city", comment: "Short description under the name of Ephesus")
        static let country = LocalizedStringResource("places.ephesus.country", defaultValue: "Turkey", comment: "Country where Ephesus is")
        static let summary = LocalizedStringResource("places.ephesus.summary", defaultValue: "Ephesus was founded by Ionian Greek settlers on the coast of Asia Minor and grew into one of the largest cities of the Roman Empire. Its Temple of Artemis was one of the Seven Wonders of the Ancient World, and the Library of Celsus, finished around 117 CE, once held some 12,000 scrolls. As the harbour silted up, the sea retreated and the city declined.", comment: "Summary paragraph about Ephesus")
        static let imageCredit = LocalizedStringResource("places.ephesus.imageCredit", defaultValue: "Photo: Bernard Gagnon, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Ephesus photo")
        static let factArtemisTitle = LocalizedStringResource("places.ephesus.fact.artemis.title", defaultValue: "Temple of Artemis", comment: "Fact label for Ephesus")
        static let factArtemisValue = LocalizedStringResource("places.ephesus.fact.artemis.value", defaultValue: "One of the Seven Wonders", comment: "Fact value for Ephesus")
        static let factTheatreTitle = LocalizedStringResource("places.ephesus.fact.theatre.title", defaultValue: "Great Theatre", comment: "Fact label for Ephesus")
        static let factTheatreValue = LocalizedStringResource("places.ephesus.fact.theatre.value", defaultValue: "Seats about 25,000", comment: "Fact value for Ephesus")
        static let factHeritageTitle = LocalizedStringResource("places.ephesus.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Ephesus")
        static let factHeritageValue = LocalizedStringResource("places.ephesus.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2015", comment: "Fact value for Ephesus")
    }
    enum Harappa {
        static let name = LocalizedStringResource("places.harappa.name", defaultValue: "Harappa", comment: "Name of Harappa")
        static let subtitle = LocalizedStringResource("places.harappa.subtitle", defaultValue: "The city that named the Indus civilization", comment: "Short description under the name of Harappa")
        static let country = LocalizedStringResource("places.harappa.country", defaultValue: "Pakistan", comment: "Country where Harappa is")
        static let summary = LocalizedStringResource("places.harappa.summary", defaultValue: "Harappa, on an old course of the Ravi River in Punjab, was one of the largest cities of the Indus civilization, home to perhaps 23,500 people between about 2600 and 1900 BCE. Its excavation in the 1920s revealed the civilization to the world, which is why it is also called Harappan. In the 1850s many of its bricks were carted off to build a railway.", comment: "Summary paragraph about Harappa")
        static let imageCredit = LocalizedStringResource("places.harappa.imageCredit", defaultValue: "Photo: Hassan Nasir, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Harappa photo")
        static let factPopulationTitle = LocalizedStringResource("places.harappa.fact.population.title", defaultValue: "Population", comment: "Fact label for Harappa")
        static let factPopulationValue = LocalizedStringResource("places.harappa.fact.population.value", defaultValue: "Perhaps 23,500 people", comment: "Fact value for Harappa")
        static let factSealsTitle = LocalizedStringResource("places.harappa.fact.seals.title", defaultValue: "Seals", comment: "Fact label for Harappa")
        static let factSealsValue = LocalizedStringResource("places.harappa.fact.seals.value", defaultValue: "Carved with a script still unread", comment: "Fact value for Harappa")
        static let factRailwayTitle = LocalizedStringResource("places.harappa.fact.railway.title", defaultValue: "Railway bricks", comment: "Fact label for Harappa")
        static let factRailwayValue = LocalizedStringResource("places.harappa.fact.railway.value", defaultValue: "Used as ballast for about 160 km of track", comment: "Fact value for Harappa")
    }
    enum TerracottaArmy {
        static let name = LocalizedStringResource("places.terracotta.name", defaultValue: "Terracotta Army", comment: "Name of Terracotta Army")
        static let subtitle = LocalizedStringResource("places.terracotta.subtitle", defaultValue: "Mausoleum of the First Qin Emperor", comment: "Short description under the name of Terracotta Army")
        static let country = LocalizedStringResource("places.terracotta.country", defaultValue: "China", comment: "Country where Terracotta Army is")
        static let summary = LocalizedStringResource("places.terracotta.summary", defaultValue: "Qin Shi Huang, who unified China in 221 BCE, began his tomb near Xi'an when he came to the throne in 246 BCE. Pits around it hold thousands of life-size clay soldiers, each face finished individually, along with horses and chariots. The emperor's burial mound itself has never been opened.", comment: "Summary paragraph about Terracotta Army")
        static let imageCredit = LocalizedStringResource("places.terracotta.imageCredit", defaultValue: "Photo: Gary Lee Todd, CC0, via Wikimedia Commons", comment: "Photographer and license of the Terracotta Army photo")
        static let factSoldiersTitle = LocalizedStringResource("places.terracotta.fact.soldiers.title", defaultValue: "Soldiers", comment: "Fact label for Terracotta Army")
        static let factSoldiersValue = LocalizedStringResource("places.terracotta.fact.soldiers.value", defaultValue: "About 8,000, by estimate", comment: "Fact value for Terracotta Army")
        static let factFoundTitle = LocalizedStringResource("places.terracotta.fact.found.title", defaultValue: "Found", comment: "Fact label for Terracotta Army")
        static let factFoundValue = LocalizedStringResource("places.terracotta.fact.found.value", defaultValue: "By farmers digging a well, 1974", comment: "Fact value for Terracotta Army")
        static let factHeritageTitle = LocalizedStringResource("places.terracotta.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Terracotta Army")
        static let factHeritageValue = LocalizedStringResource("places.terracotta.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Terracotta Army")
    }
    enum Yinxu {
        static let name = LocalizedStringResource("places.yinxu.name", defaultValue: "Yinxu", comment: "Name of Yinxu")
        static let subtitle = LocalizedStringResource("places.yinxu.subtitle", defaultValue: "Last capital of the Shang dynasty", comment: "Short description under the name of Yinxu")
        static let country = LocalizedStringResource("places.yinxu.country", defaultValue: "China", comment: "Country where Yinxu is")
        static let summary = LocalizedStringResource("places.yinxu.summary", defaultValue: "Yinxu, near Anyang in Henan, was the capital of the late Shang dynasty from about 1300 BCE until the Zhou conquest around 1046 BCE. Inscribed oracle bones found here hold the oldest known Chinese writing. The tomb of Lady Fu Hao, a queen and military commander, was found intact in 1976.", comment: "Summary paragraph about Yinxu")
        static let imageCredit = LocalizedStringResource("places.yinxu.imageCredit", defaultValue: "Photo: Gary Todd, CC0, via Wikimedia Commons", comment: "Photographer and license of the Yinxu photo")
        static let factOracleTitle = LocalizedStringResource("places.yinxu.fact.oracle.title", defaultValue: "Oracle bones", comment: "Fact label for Yinxu")
        static let factOracleValue = LocalizedStringResource("places.yinxu.fact.oracle.value", defaultValue: "Oldest known Chinese writing", comment: "Fact value for Yinxu")
        static let factFuhaoTitle = LocalizedStringResource("places.yinxu.fact.fuhao.title", defaultValue: "Tomb of Fu Hao", comment: "Fact label for Yinxu")
        static let factFuhaoValue = LocalizedStringResource("places.yinxu.fact.fuhao.value", defaultValue: "Found intact in 1976", comment: "Fact value for Yinxu")
        static let factHeritageTitle = LocalizedStringResource("places.yinxu.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Yinxu")
        static let factHeritageValue = LocalizedStringResource("places.yinxu.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2006", comment: "Fact value for Yinxu")
    }
    enum AngkorWat {
        static let name = LocalizedStringResource("places.angkorwat.name", defaultValue: "Angkor Wat", comment: "Name of Angkor Wat")
        static let subtitle = LocalizedStringResource("places.angkorwat.subtitle", defaultValue: "Temple of the Khmer Empire", comment: "Short description under the name of Angkor Wat")
        static let country = LocalizedStringResource("places.angkorwat.country", defaultValue: "Cambodia", comment: "Country where Angkor Wat is")
        static let summary = LocalizedStringResource("places.angkorwat.summary", defaultValue: "Angkor Wat was built in the first half of the 12th century by King Suryavarman II as a temple to Vishnu and, probably, his own funerary monument. Its five towers stand for the peaks of Mount Meru, home of the gods. It later became a Buddhist temple and has never been fully abandoned.", comment: "Summary paragraph about Angkor Wat")
        static let imageCredit = LocalizedStringResource("places.angkorwat.imageCredit", defaultValue: "Photo: Reinhard Onasch, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Angkor Wat photo")
        static let factAreaTitle = LocalizedStringResource("places.angkorwat.fact.area.title", defaultValue: "Area", comment: "Fact label for Angkor Wat")
        static let factAreaValue = LocalizedStringResource("places.angkorwat.fact.area.value", defaultValue: "About 162 hectares", comment: "Fact value for Angkor Wat")
        static let factMoatTitle = LocalizedStringResource("places.angkorwat.fact.moat.title", defaultValue: "Moat", comment: "Fact label for Angkor Wat")
        static let factMoatValue = LocalizedStringResource("places.angkorwat.fact.moat.value", defaultValue: "About 190 m wide", comment: "Fact value for Angkor Wat")
        static let factHeritageTitle = LocalizedStringResource("places.angkorwat.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Angkor Wat")
        static let factHeritageValue = LocalizedStringResource("places.angkorwat.fact.heritage.value", defaultValue: "Part of Angkor, UNESCO 1992", comment: "Fact value for Angkor Wat")
    }
    enum Borobudur {
        static let name = LocalizedStringResource("places.borobudur.name", defaultValue: "Borobudur", comment: "Name of Borobudur")
        static let subtitle = LocalizedStringResource("places.borobudur.subtitle", defaultValue: "The largest Buddhist monument in the world", comment: "Short description under the name of Borobudur")
        static let country = LocalizedStringResource("places.borobudur.country", defaultValue: "Indonesia", comment: "Country where Borobudur is")
        static let summary = LocalizedStringResource("places.borobudur.summary", defaultValue: "Borobudur in central Java was built around 780–830 CE under the Shailendra dynasty. Shaped like a stepped mountain, it leads pilgrims up through galleries of carved stories to 72 bell-shaped stupas on its top terraces. Covered by volcanic ash and jungle, it was surveyed again in 1814.", comment: "Summary paragraph about Borobudur")
        static let imageCredit = LocalizedStringResource("places.borobudur.imageCredit", defaultValue: "Photo: Jakub Hałun, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Borobudur photo")
        static let factReliefsTitle = LocalizedStringResource("places.borobudur.fact.reliefs.title", defaultValue: "Relief panels", comment: "Fact label for Borobudur")
        static let factReliefsValue = LocalizedStringResource("places.borobudur.fact.reliefs.value", defaultValue: "2,672", comment: "Fact value for Borobudur")
        static let factBuddhasTitle = LocalizedStringResource("places.borobudur.fact.buddhas.title", defaultValue: "Buddha statues", comment: "Fact label for Borobudur")
        static let factBuddhasValue = LocalizedStringResource("places.borobudur.fact.buddhas.value", defaultValue: "504", comment: "Fact value for Borobudur")
        static let factHeritageTitle = LocalizedStringResource("places.borobudur.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Borobudur")
        static let factHeritageValue = LocalizedStringResource("places.borobudur.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1991", comment: "Fact value for Borobudur")
    }
    enum Sanchi {
        static let name = LocalizedStringResource("places.sanchi.name", defaultValue: "Sanchi", comment: "Name of Sanchi")
        static let subtitle = LocalizedStringResource("places.sanchi.subtitle", defaultValue: "The Great Stupa", comment: "Short description under the name of Sanchi")
        static let country = LocalizedStringResource("places.sanchi.country", defaultValue: "India", comment: "Country where Sanchi is")
        static let summary = LocalizedStringResource("places.sanchi.summary", defaultValue: "The Great Stupa at Sanchi was first built by the Mauryan emperor Ashoka in the 3rd century BCE. In the following centuries it was doubled in size and given four stone gateways carved with scenes from the life of the Buddha. It is among the oldest stone structures in India.", comment: "Summary paragraph about Sanchi")
        static let imageCredit = LocalizedStringResource("places.sanchi.imageCredit", defaultValue: "Photo: Bernard Gagnon, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Sanchi photo")
        static let factGatewaysTitle = LocalizedStringResource("places.sanchi.fact.gateways.title", defaultValue: "Gateways", comment: "Fact label for Sanchi")
        static let factGatewaysValue = LocalizedStringResource("places.sanchi.fact.gateways.value", defaultValue: "Four, carved in the 1st century BCE", comment: "Fact value for Sanchi")
        static let factDomeTitle = LocalizedStringResource("places.sanchi.fact.dome.title", defaultValue: "Dome", comment: "Fact label for Sanchi")
        static let factDomeValue = LocalizedStringResource("places.sanchi.fact.dome.value", defaultValue: "About 36.6 m across", comment: "Fact value for Sanchi")
        static let factHeritageTitle = LocalizedStringResource("places.sanchi.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Sanchi")
        static let factHeritageValue = LocalizedStringResource("places.sanchi.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1989", comment: "Fact value for Sanchi")
    }
    enum Sigiriya {
        static let name = LocalizedStringResource("places.sigiriya.name", defaultValue: "Sigiriya", comment: "Name of Sigiriya")
        static let subtitle = LocalizedStringResource("places.sigiriya.subtitle", defaultValue: "Lion Rock palace fortress", comment: "Short description under the name of Sigiriya")
        static let country = LocalizedStringResource("places.sigiriya.country", defaultValue: "Sri Lanka", comment: "Country where Sigiriya is")
        static let summary = LocalizedStringResource("places.sigiriya.summary", defaultValue: "Sigiriya is a granite rock rising about 180 metres above the forest of central Sri Lanka. King Kashyapa I built his palace on its summit in the late 5th century CE, reached through a giant lion whose stone paws still guard the stairway. Painted women on a sheltered rock face and water gardens at its foot also survive.", comment: "Summary paragraph about Sigiriya")
        static let imageCredit = LocalizedStringResource("places.sigiriya.imageCredit", defaultValue: "Photo: Yourusernamewillbepublic2, CC0, via Wikimedia Commons", comment: "Photographer and license of the Sigiriya photo")
        static let factHeightTitle = LocalizedStringResource("places.sigiriya.fact.height.title", defaultValue: "Rock", comment: "Fact label for Sigiriya")
        static let factHeightValue = LocalizedStringResource("places.sigiriya.fact.height.value", defaultValue: "About 180 m high", comment: "Fact value for Sigiriya")
        static let factFrescoesTitle = LocalizedStringResource("places.sigiriya.fact.frescoes.title", defaultValue: "Frescoes", comment: "Fact label for Sigiriya")
        static let factFrescoesValue = LocalizedStringResource("places.sigiriya.fact.frescoes.value", defaultValue: "Painted women, 5th century CE", comment: "Fact value for Sigiriya")
        static let factHeritageTitle = LocalizedStringResource("places.sigiriya.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Sigiriya")
        static let factHeritageValue = LocalizedStringResource("places.sigiriya.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1982", comment: "Fact value for Sigiriya")
    }
}
