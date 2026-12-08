//
//  L10n+PlacesEurope.swift
//  ancientPlaces
//

// Content for the built-in places in Europe. Hard-coded content is user-facing, so it is localized too.
// Facts checked against UNESCO, Britannica and Wikipedia.

import Foundation

extension L10n.Places {
    enum Mycenae {
        static let name = LocalizedStringResource("places.mycenae.name", defaultValue: "Mycenae", comment: "Name of Mycenae")
        static let subtitle = LocalizedStringResource("places.mycenae.subtitle", defaultValue: "Bronze Age citadel and the Lion Gate", comment: "Short description under the name of Mycenae")
        static let country = LocalizedStringResource("places.mycenae.country", defaultValue: "Greece", comment: "Country where Mycenae is")
        static let summary = LocalizedStringResource("places.mycenae.summary", defaultValue: "Mycenae, in the northeastern Peloponnese, was the leading centre of Greek civilization in the Late Bronze Age, from about 1600 to 1100 BCE. Its citadel is ringed by walls of huge blocks that later Greeks called Cyclopean, believing only giants could have moved them. Heinrich Schliemann's excavations in 1876 revealed royal shaft graves full of gold.", comment: "Summary paragraph about Mycenae")
        static let imageCredit = LocalizedStringResource("places.mycenae.imageCredit", defaultValue: "Photo: Zde, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Mycenae photo")
        static let factLionGateTitle = LocalizedStringResource("places.mycenae.fact.lionGate.title", defaultValue: "Lion Gate", comment: "Fact label for Mycenae")
        static let factLionGateValue = LocalizedStringResource("places.mycenae.fact.lionGate.value", defaultValue: "Built about 1250 BCE", comment: "Fact value for Mycenae")
        static let factMaskTitle = LocalizedStringResource("places.mycenae.fact.mask.title", defaultValue: "Mask of Agamemnon", comment: "Fact label for Mycenae")
        static let factMaskValue = LocalizedStringResource("places.mycenae.fact.mask.value", defaultValue: "Gold mask from Grave Circle A, c. 1550 BCE", comment: "Fact value for Mycenae")
        static let factHeritageTitle = LocalizedStringResource("places.mycenae.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Mycenae")
        static let factHeritageValue = LocalizedStringResource("places.mycenae.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1999", comment: "Fact value for Mycenae")
    }
    enum Acropolis {
        static let name = LocalizedStringResource("places.acropolis.name", defaultValue: "Acropolis of Athens", comment: "Name of Acropolis of Athens")
        static let subtitle = LocalizedStringResource("places.acropolis.subtitle", defaultValue: "The Parthenon and the temples of Athena", comment: "Short description under the name of Acropolis of Athens")
        static let country = LocalizedStringResource("places.acropolis.country", defaultValue: "Greece", comment: "Country where Acropolis of Athens is")
        static let summary = LocalizedStringResource("places.acropolis.summary", defaultValue: "The Acropolis is a rocky hill above Athens crowned with temples to the city's patron goddess, Athena. After the Persians sacked it in 480 BCE, Pericles launched a building programme that produced the Parthenon, the Erechtheion and the Propylaea gateway. The Parthenon itself was built between 447 and 432 BCE.", comment: "Summary paragraph about Acropolis of Athens")
        static let imageCredit = LocalizedStringResource("places.acropolis.imageCredit", defaultValue: "Photo: A.Savin, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Acropolis of Athens photo")
        static let factParthenonTitle = LocalizedStringResource("places.acropolis.fact.parthenon.title", defaultValue: "Parthenon", comment: "Fact label for Acropolis of Athens")
        static let factParthenonValue = LocalizedStringResource("places.acropolis.fact.parthenon.value", defaultValue: "Built 447–432 BCE", comment: "Fact value for Acropolis of Athens")
        static let factColumnsTitle = LocalizedStringResource("places.acropolis.fact.columns.title", defaultValue: "Outer columns", comment: "Fact label for Acropolis of Athens")
        static let factColumnsValue = LocalizedStringResource("places.acropolis.fact.columns.value", defaultValue: "46, each about 10.4 m tall", comment: "Fact value for Acropolis of Athens")
        static let factHeritageTitle = LocalizedStringResource("places.acropolis.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Acropolis of Athens")
        static let factHeritageValue = LocalizedStringResource("places.acropolis.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Acropolis of Athens")
    }
    enum Delphi {
        static let name = LocalizedStringResource("places.delphi.name", defaultValue: "Delphi", comment: "Name of Delphi")
        static let subtitle = LocalizedStringResource("places.delphi.subtitle", defaultValue: "Sanctuary of Apollo and its oracle", comment: "Short description under the name of Delphi")
        static let country = LocalizedStringResource("places.delphi.country", defaultValue: "Greece", comment: "Country where Delphi is")
        static let summary = LocalizedStringResource("places.delphi.summary", defaultValue: "Delphi, on the slopes of Mount Parnassus, was home to the most famous oracle of the Greek world. A priestess called the Pythia gave Apollo's answers to cities and rulers who came to ask about wars, colonies and laws. Greeks thought of Delphi as the centre of the world, marked by a stone called the omphalos, the navel.", comment: "Summary paragraph about Delphi")
        static let imageCredit = LocalizedStringResource("places.delphi.imageCredit", defaultValue: "Photo: Bernard Gagnon, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Delphi photo")
        static let factOracleTitle = LocalizedStringResource("places.delphi.fact.oracle.title", defaultValue: "Oracle", comment: "Fact label for Delphi")
        static let factOracleValue = LocalizedStringResource("places.delphi.fact.oracle.value", defaultValue: "Consulted for more than 1,000 years", comment: "Fact value for Delphi")
        static let factGamesTitle = LocalizedStringResource("places.delphi.fact.games.title", defaultValue: "Pythian Games", comment: "Fact label for Delphi")
        static let factGamesValue = LocalizedStringResource("places.delphi.fact.games.value", defaultValue: "Held every four years in honour of Apollo", comment: "Fact value for Delphi")
        static let factHeritageTitle = LocalizedStringResource("places.delphi.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Delphi")
        static let factHeritageValue = LocalizedStringResource("places.delphi.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Delphi")
    }
    enum Olympia {
        static let name = LocalizedStringResource("places.olympia.name", defaultValue: "Olympia", comment: "Name of Olympia")
        static let subtitle = LocalizedStringResource("places.olympia.subtitle", defaultValue: "Sanctuary of Zeus, home of the Olympic Games", comment: "Short description under the name of Olympia")
        static let country = LocalizedStringResource("places.olympia.country", defaultValue: "Greece", comment: "Country where Olympia is")
        static let summary = LocalizedStringResource("places.olympia.summary", defaultValue: "Olympia, in a wooded valley of the western Peloponnese, was a sanctuary of Zeus where the Olympic Games were held every four years, by tradition from 776 BCE. The Temple of Zeus held a gold-and-ivory statue of the god by Phidias, one of the Seven Wonders of the Ancient World. The ancient Games ended in the late 4th century CE.", comment: "Summary paragraph about Olympia")
        static let imageCredit = LocalizedStringResource("places.olympia.imageCredit", defaultValue: "Photo: Carole Raddato, CC BY-SA 2.0, via Wikimedia Commons", comment: "Photographer and license of the Olympia photo")
        static let factGamesTitle = LocalizedStringResource("places.olympia.fact.games.title", defaultValue: "First Games", comment: "Fact label for Olympia")
        static let factGamesValue = LocalizedStringResource("places.olympia.fact.games.value", defaultValue: "776 BCE, by tradition", comment: "Fact value for Olympia")
        static let factStatueTitle = LocalizedStringResource("places.olympia.fact.statue.title", defaultValue: "Statue of Zeus", comment: "Fact label for Olympia")
        static let factStatueValue = LocalizedStringResource("places.olympia.fact.statue.value", defaultValue: "One of the Seven Wonders", comment: "Fact value for Olympia")
        static let factHeritageTitle = LocalizedStringResource("places.olympia.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Olympia")
        static let factHeritageValue = LocalizedStringResource("places.olympia.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1989", comment: "Fact value for Olympia")
    }
    enum Pompeii {
        static let name = LocalizedStringResource("places.pompeii.name", defaultValue: "Pompeii", comment: "Name of Pompeii")
        static let subtitle = LocalizedStringResource("places.pompeii.subtitle", defaultValue: "Roman town buried by Vesuvius", comment: "Short description under the name of Pompeii")
        static let country = LocalizedStringResource("places.pompeii.country", defaultValue: "Italy", comment: "Country where Pompeii is")
        static let summary = LocalizedStringResource("places.pompeii.summary", defaultValue: "Pompeii was a prosperous Roman town near the Bay of Naples when Mount Vesuvius erupted in 79 CE and buried it under metres of ash and pumice. The ash preserved streets, houses, shops, wall paintings and even the shapes of victims, giving an unmatched picture of daily Roman life. Excavations began in 1748 and continue today.", comment: "Summary paragraph about Pompeii")
        static let imageCredit = LocalizedStringResource("places.pompeii.imageCredit", defaultValue: "Photo: Commonists, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Pompeii photo")
        static let factEruptionTitle = LocalizedStringResource("places.pompeii.fact.eruption.title", defaultValue: "Eruption", comment: "Fact label for Pompeii")
        static let factEruptionValue = LocalizedStringResource("places.pompeii.fact.eruption.value", defaultValue: "79 CE", comment: "Fact value for Pompeii")
        static let factPopulationTitle = LocalizedStringResource("places.pompeii.fact.population.title", defaultValue: "Population", comment: "Fact label for Pompeii")
        static let factPopulationValue = LocalizedStringResource("places.pompeii.fact.population.value", defaultValue: "Perhaps 10,000–12,000 people", comment: "Fact value for Pompeii")
        static let factHeritageTitle = LocalizedStringResource("places.pompeii.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Pompeii")
        static let factHeritageValue = LocalizedStringResource("places.pompeii.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1997", comment: "Fact value for Pompeii")
    }
    enum Colosseum {
        static let name = LocalizedStringResource("places.colosseum.name", defaultValue: "Colosseum", comment: "Name of Colosseum")
        static let subtitle = LocalizedStringResource("places.colosseum.subtitle", defaultValue: "The Flavian Amphitheatre in Rome", comment: "Short description under the name of Colosseum")
        static let country = LocalizedStringResource("places.colosseum.country", defaultValue: "Italy", comment: "Country where Colosseum is")
        static let summary = LocalizedStringResource("places.colosseum.summary", defaultValue: "The Colosseum, begun by the emperor Vespasian around 72 CE and opened by his son Titus in 80 CE, is the largest amphitheatre ever built. Crowds watched gladiator fights, animal hunts and public executions here. Earthquakes and stone robbing later took much of the building, but its shell still dominates the centre of Rome.", comment: "Summary paragraph about Colosseum")
        static let imageCredit = LocalizedStringResource("places.colosseum.imageCredit", defaultValue: "Photo: Nicholas Hartmann, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Colosseum photo")
        static let factSpectatorsTitle = LocalizedStringResource("places.colosseum.fact.spectators.title", defaultValue: "Spectators", comment: "Fact label for Colosseum")
        static let factSpectatorsValue = LocalizedStringResource("places.colosseum.fact.spectators.value", defaultValue: "About 50,000", comment: "Fact value for Colosseum")
        static let factSizeTitle = LocalizedStringResource("places.colosseum.fact.size.title", defaultValue: "Size", comment: "Fact label for Colosseum")
        static let factSizeValue = LocalizedStringResource("places.colosseum.fact.size.value", defaultValue: "189 × 156 m", comment: "Fact value for Colosseum")
        static let factHeritageTitle = LocalizedStringResource("places.colosseum.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Colosseum")
        static let factHeritageValue = LocalizedStringResource("places.colosseum.fact.heritage.value", defaultValue: "Historic Centre of Rome, UNESCO 1980", comment: "Fact value for Colosseum")
    }
    enum PontDuGard {
        static let name = LocalizedStringResource("places.pontdugard.name", defaultValue: "Pont du Gard", comment: "Name of Pont du Gard")
        static let subtitle = LocalizedStringResource("places.pontdugard.subtitle", defaultValue: "Roman aqueduct bridge", comment: "Short description under the name of Pont du Gard")
        static let country = LocalizedStringResource("places.pontdugard.country", defaultValue: "France", comment: "Country where Pont du Gard is")
        static let summary = LocalizedStringResource("places.pontdugard.summary", defaultValue: "The Pont du Gard carried the Roman aqueduct of Nîmes across the Gardon River. Built around the middle of the 1st century CE from stone blocks laid without mortar, its three tiers of arches rise about 48 metres. The aqueduct brought water about 50 km to the city while dropping only about 12 metres along the way.", comment: "Summary paragraph about Pont du Gard")
        static let imageCredit = LocalizedStringResource("places.pontdugard.imageCredit", defaultValue: "Photo: Wolfgang Moroder, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Pont du Gard photo")
        static let factHeightTitle = LocalizedStringResource("places.pontdugard.fact.height.title", defaultValue: "Height", comment: "Fact label for Pont du Gard")
        static let factHeightValue = LocalizedStringResource("places.pontdugard.fact.height.value", defaultValue: "About 48 m", comment: "Fact value for Pont du Gard")
        static let factLengthTitle = LocalizedStringResource("places.pontdugard.fact.length.title", defaultValue: "Aqueduct", comment: "Fact label for Pont du Gard")
        static let factLengthValue = LocalizedStringResource("places.pontdugard.fact.length.value", defaultValue: "About 50 km long", comment: "Fact value for Pont du Gard")
        static let factHeritageTitle = LocalizedStringResource("places.pontdugard.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Pont du Gard")
        static let factHeritageValue = LocalizedStringResource("places.pontdugard.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1985", comment: "Fact value for Pont du Gard")
    }
    enum Carnac {
        static let name = LocalizedStringResource("places.carnac.name", defaultValue: "Carnac Stones", comment: "Name of Carnac Stones")
        static let subtitle = LocalizedStringResource("places.carnac.subtitle", defaultValue: "Thousands of standing stones in rows", comment: "Short description under the name of Carnac Stones")
        static let country = LocalizedStringResource("places.carnac.country", defaultValue: "France", comment: "Country where Carnac Stones is")
        static let summary = LocalizedStringResource("places.carnac.summary", defaultValue: "Around Carnac in Brittany, more than 3,000 standing stones stretch in long parallel rows across the countryside, the largest such group in the world. They were raised by Neolithic people, probably around 3300 BCE, though some may be as old as 4500 BCE. Why they were set in lines is still a mystery.", comment: "Summary paragraph about Carnac Stones")
        static let imageCredit = LocalizedStringResource("places.carnac.imageCredit", defaultValue: "Photo: Myrabella, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Carnac Stones photo")
        static let factStonesTitle = LocalizedStringResource("places.carnac.fact.stones.title", defaultValue: "Standing stones", comment: "Fact label for Carnac Stones")
        static let factStonesValue = LocalizedStringResource("places.carnac.fact.stones.value", defaultValue: "More than 3,000", comment: "Fact value for Carnac Stones")
        static let factMenecTitle = LocalizedStringResource("places.carnac.fact.menec.title", defaultValue: "Ménec alignments", comment: "Fact label for Carnac Stones")
        static let factMenecValue = LocalizedStringResource("places.carnac.fact.menec.value", defaultValue: "About 1,100 stones in 11 rows", comment: "Fact value for Carnac Stones")
        static let factLengthTitle = LocalizedStringResource("places.carnac.fact.length.title", defaultValue: "Ménec rows", comment: "Fact label for Carnac Stones")
        static let factLengthValue = LocalizedStringResource("places.carnac.fact.length.value", defaultValue: "About 1 km long", comment: "Fact value for Carnac Stones")
    }
    enum SkaraBrae {
        static let name = LocalizedStringResource("places.skarabrae.name", defaultValue: "Skara Brae", comment: "Name of Skara Brae")
        static let subtitle = LocalizedStringResource("places.skarabrae.subtitle", defaultValue: "Stone Age village in Orkney", comment: "Short description under the name of Skara Brae")
        static let country = LocalizedStringResource("places.skarabrae.country", defaultValue: "United Kingdom", comment: "Country where Skara Brae is")
        static let summary = LocalizedStringResource("places.skarabrae.summary", defaultValue: "Skara Brae is a cluster of stone houses on the Bay of Skaill in Orkney, lived in from about 3180 to 2500 BCE. Stone beds, dressers and hearths survive in place, making it the best-preserved Neolithic village in northern Europe. A great storm in 1850 stripped away the sand dunes that had covered it.", comment: "Summary paragraph about Skara Brae")
        static let imageCredit = LocalizedStringResource("places.skarabrae.imageCredit", defaultValue: "Photo: Colin Park, CC BY-SA 2.0, via Wikimedia Commons", comment: "Photographer and license of the Skara Brae photo")
        static let factHousesTitle = LocalizedStringResource("places.skarabrae.fact.houses.title", defaultValue: "Houses", comment: "Fact label for Skara Brae")
        static let factHousesValue = LocalizedStringResource("places.skarabrae.fact.houses.value", defaultValue: "Eight, linked by covered passages", comment: "Fact value for Skara Brae")
        static let factAgeTitle = LocalizedStringResource("places.skarabrae.fact.age.title", defaultValue: "Age", comment: "Fact label for Skara Brae")
        static let factAgeValue = LocalizedStringResource("places.skarabrae.fact.age.value", defaultValue: "Older than the Great Pyramid of Giza", comment: "Fact value for Skara Brae")
        static let factHeritageTitle = LocalizedStringResource("places.skarabrae.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Skara Brae")
        static let factHeritageValue = LocalizedStringResource("places.skarabrae.fact.heritage.value", defaultValue: "Heart of Neolithic Orkney, UNESCO 1999", comment: "Fact value for Skara Brae")
    }
    enum Brodgar {
        static let name = LocalizedStringResource("places.brodgar.name", defaultValue: "Ring of Brodgar", comment: "Name of Ring of Brodgar")
        static let subtitle = LocalizedStringResource("places.brodgar.subtitle", defaultValue: "Great stone circle of Orkney", comment: "Short description under the name of Ring of Brodgar")
        static let country = LocalizedStringResource("places.brodgar.country", defaultValue: "United Kingdom", comment: "Country where Ring of Brodgar is")
        static let summary = LocalizedStringResource("places.brodgar.summary", defaultValue: "The Ring of Brodgar stands on a narrow strip of land between two lochs in Orkney. Raised between about 2500 and 2000 BCE, it is a near-perfect circle 104 metres across, among the largest in Britain. Of perhaps 60 original stones, 27 still stand, inside a ditch cut into solid rock.", comment: "Summary paragraph about Ring of Brodgar")
        static let imageCredit = LocalizedStringResource("places.brodgar.imageCredit", defaultValue: "Photo: Ymblanter, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Ring of Brodgar photo")
        static let factDiameterTitle = LocalizedStringResource("places.brodgar.fact.diameter.title", defaultValue: "Diameter", comment: "Fact label for Ring of Brodgar")
        static let factDiameterValue = LocalizedStringResource("places.brodgar.fact.diameter.value", defaultValue: "104 m", comment: "Fact value for Ring of Brodgar")
        static let factStonesTitle = LocalizedStringResource("places.brodgar.fact.stones.title", defaultValue: "Stones standing", comment: "Fact label for Ring of Brodgar")
        static let factStonesValue = LocalizedStringResource("places.brodgar.fact.stones.value", defaultValue: "27 of about 60", comment: "Fact value for Ring of Brodgar")
        static let factHeritageTitle = LocalizedStringResource("places.brodgar.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Ring of Brodgar")
        static let factHeritageValue = LocalizedStringResource("places.brodgar.fact.heritage.value", defaultValue: "Heart of Neolithic Orkney, UNESCO 1999", comment: "Fact value for Ring of Brodgar")
    }
    enum LepenskiVir {
        static let name = LocalizedStringResource("places.lepenskivir.name", defaultValue: "Lepenski Vir", comment: "Name of Lepenski Vir")
        static let subtitle = LocalizedStringResource("places.lepenskivir.subtitle", defaultValue: "Stone Age village on the Danube", comment: "Short description under the name of Lepenski Vir")
        static let country = LocalizedStringResource("places.lepenskivir.country", defaultValue: "Serbia", comment: "Country where Lepenski Vir is")
        static let summary = LocalizedStringResource("places.lepenskivir.summary", defaultValue: "Lepenski Vir, in the Iron Gates gorge of the Danube, was home to hunter-fishers for thousands of years. Its later houses were built on a striking trapezoid plan with hard lime-plaster floors, and many held river boulders carved with fish-like faces, among the oldest monumental sculpture in Europe. When a dam was built in the 1970s, the site was moved uphill to save it from the rising river.", comment: "Summary paragraph about Lepenski Vir")
        static let imageCredit = LocalizedStringResource("places.lepenskivir.imageCredit", defaultValue: "Photo: Morray, CC BY 3.0, via Wikimedia Commons", comment: "Photographer and license of the Lepenski Vir photo")
        static let factSculpturesTitle = LocalizedStringResource("places.lepenskivir.fact.sculptures.title", defaultValue: "Sculptures", comment: "Fact label for Lepenski Vir")
        static let factSculpturesValue = LocalizedStringResource("places.lepenskivir.fact.sculptures.value", defaultValue: "Boulders carved with fish-like faces", comment: "Fact value for Lepenski Vir")
        static let factHousesTitle = LocalizedStringResource("places.lepenskivir.fact.houses.title", defaultValue: "Houses", comment: "Fact label for Lepenski Vir")
        static let factHousesValue = LocalizedStringResource("places.lepenskivir.fact.houses.value", defaultValue: "Trapezoid plans with lime-plaster floors", comment: "Fact value for Lepenski Vir")
        static let factMovedTitle = LocalizedStringResource("places.lepenskivir.fact.moved.title", defaultValue: "Moved", comment: "Fact label for Lepenski Vir")
        static let factMovedValue = LocalizedStringResource("places.lepenskivir.fact.moved.value", defaultValue: "Lifted above the Đerdap reservoir, 1970–71", comment: "Fact value for Lepenski Vir")
    }
    enum HadriansWall {
        static let name = LocalizedStringResource("places.hadrianswall.name", defaultValue: "Hadrian's Wall", comment: "Name of Hadrian's Wall")
        static let subtitle = LocalizedStringResource("places.hadrianswall.subtitle", defaultValue: "Rome's northern frontier in Britain", comment: "Short description under the name of Hadrian's Wall")
        static let country = LocalizedStringResource("places.hadrianswall.country", defaultValue: "United Kingdom", comment: "Country where Hadrian's Wall is")
        static let summary = LocalizedStringResource("places.hadrianswall.summary", defaultValue: "Emperor Hadrian ordered a wall across northern Britain in 122 CE, from the River Tyne to the Solway Firth. It ran about 117 km, with a small fort every Roman mile, turrets between them and larger forts such as Housesteads. Garrisoned for almost three centuries, it marked the edge of Roman rule until Rome gave up Britain around 410 CE.", comment: "Summary paragraph about Hadrian's Wall")
        static let imageCredit = LocalizedStringResource("places.hadrianswall.imageCredit", defaultValue: "Photo: Benjamin Smith, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Hadrian's Wall photo")
        static let factLengthTitle = LocalizedStringResource("places.hadrianswall.fact.length.title", defaultValue: "Length", comment: "Fact label for Hadrian's Wall")
        static let factLengthValue = LocalizedStringResource("places.hadrianswall.fact.length.value", defaultValue: "About 117 km (80 Roman miles)", comment: "Fact value for Hadrian's Wall")
        static let factMilecastlesTitle = LocalizedStringResource("places.hadrianswall.fact.milecastles.title", defaultValue: "Milecastles", comment: "Fact label for Hadrian's Wall")
        static let factMilecastlesValue = LocalizedStringResource("places.hadrianswall.fact.milecastles.value", defaultValue: "A small fort every Roman mile", comment: "Fact value for Hadrian's Wall")
        static let factHeritageTitle = LocalizedStringResource("places.hadrianswall.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Hadrian's Wall")
        static let factHeritageValue = LocalizedStringResource("places.hadrianswall.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1987", comment: "Fact value for Hadrian's Wall")
    }
    enum Segovia {
        static let name = LocalizedStringResource("places.segovia.name", defaultValue: "Aqueduct of Segovia", comment: "Name of Aqueduct of Segovia")
        static let subtitle = LocalizedStringResource("places.segovia.subtitle", defaultValue: "Roman aqueduct still standing in the city centre", comment: "Short description under the name of Aqueduct of Segovia")
        static let country = LocalizedStringResource("places.segovia.country", defaultValue: "Spain", comment: "Country where Aqueduct of Segovia is")
        static let summary = LocalizedStringResource("places.segovia.summary", defaultValue: "The aqueduct of Segovia was built around 100 CE, probably under Trajan, to bring water from the Frío River about 17 km away. Its best-known stretch crosses the city on 167 arches up to 28 m high, built of granite blocks laid without mortar. It supplied the city with water for centuries and is one of the best-preserved Roman structures anywhere.", comment: "Summary paragraph about Aqueduct of Segovia")
        static let imageCredit = LocalizedStringResource("places.segovia.imageCredit", defaultValue: "Photo: Bernard Gagnon, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Aqueduct of Segovia photo")
        static let factArchesTitle = LocalizedStringResource("places.segovia.fact.arches.title", defaultValue: "Arches", comment: "Fact label for Aqueduct of Segovia")
        static let factArchesValue = LocalizedStringResource("places.segovia.fact.arches.value", defaultValue: "167, up to 28 m high", comment: "Fact value for Aqueduct of Segovia")
        static let factMortarTitle = LocalizedStringResource("places.segovia.fact.mortar.title", defaultValue: "Construction", comment: "Fact label for Aqueduct of Segovia")
        static let factMortarValue = LocalizedStringResource("places.segovia.fact.mortar.value", defaultValue: "Granite blocks laid without mortar", comment: "Fact value for Aqueduct of Segovia")
        static let factHeritageTitle = LocalizedStringResource("places.segovia.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Aqueduct of Segovia")
        static let factHeritageValue = LocalizedStringResource("places.segovia.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1985", comment: "Fact value for Aqueduct of Segovia")
    }
    enum Paestum {
        static let name = LocalizedStringResource("places.paestum.name", defaultValue: "Paestum", comment: "Name of Paestum")
        static let subtitle = LocalizedStringResource("places.paestum.subtitle", defaultValue: "Three Greek temples in southern Italy", comment: "Short description under the name of Paestum")
        static let country = LocalizedStringResource("places.paestum.country", defaultValue: "Italy", comment: "Country where Paestum is")
        static let summary = LocalizedStringResource("places.paestum.summary", defaultValue: "Paestum, south of Salerno, was founded around 600 BCE by Greek colonists as Poseidonia and later became a Roman town. Its three Doric temples, built between about 550 and 450 BCE, are among the best-preserved Greek temples anywhere. Marshland and malaria emptied the town in the early Middle Ages, and 18th-century travellers rediscovered the temples.", comment: "Summary paragraph about Paestum")
        static let imageCredit = LocalizedStringResource("places.paestum.imageCredit", defaultValue: "Photo: Oliver-Bonjoch, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Paestum photo")
        static let factTemplesTitle = LocalizedStringResource("places.paestum.fact.temples.title", defaultValue: "Temples", comment: "Fact label for Paestum")
        static let factTemplesValue = LocalizedStringResource("places.paestum.fact.temples.value", defaultValue: "Three Doric temples, c. 550–450 BCE", comment: "Fact value for Paestum")
        static let factDiverTitle = LocalizedStringResource("places.paestum.fact.diver.title", defaultValue: "Tomb of the Diver", comment: "Fact label for Paestum")
        static let factDiverValue = LocalizedStringResource("places.paestum.fact.diver.value", defaultValue: "Rare Greek wall painting, c. 470 BCE", comment: "Fact value for Paestum")
        static let factHeritageTitle = LocalizedStringResource("places.paestum.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Paestum")
        static let factHeritageValue = LocalizedStringResource("places.paestum.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1998", comment: "Fact value for Paestum")
    }
    enum Tiryns {
        static let name = LocalizedStringResource("places.tiryns.name", defaultValue: "Tiryns", comment: "Name of Tiryns")
        static let subtitle = LocalizedStringResource("places.tiryns.subtitle", defaultValue: "Mycenaean citadel with giant walls", comment: "Short description under the name of Tiryns")
        static let country = LocalizedStringResource("places.tiryns.country", defaultValue: "Greece", comment: "Country where Tiryns is")
        static let summary = LocalizedStringResource("places.tiryns.summary", defaultValue: "Tiryns, near Nafplio in the Argolid, was a fortified Mycenaean palace whose walls are built of limestone blocks weighing up to 13 tonnes. Homer called it Tiryns of the great walls, and later Greeks believed the Cyclopes had built them. The citadel reached its final form around 1250 BCE, with vaulted galleries running inside the walls.", comment: "Summary paragraph about Tiryns")
        static let imageCredit = LocalizedStringResource("places.tiryns.imageCredit", defaultValue: "Photo: Nick Stenning, CC BY-SA 2.0, via Wikimedia Commons", comment: "Photographer and license of the Tiryns photo")
        static let factGalleriesTitle = LocalizedStringResource("places.tiryns.fact.galleries.title", defaultValue: "Galleries", comment: "Fact label for Tiryns")
        static let factGalleriesValue = LocalizedStringResource("places.tiryns.fact.galleries.value", defaultValue: "Corbel-vaulted passages inside the walls", comment: "Fact value for Tiryns")
        static let factHomerTitle = LocalizedStringResource("places.tiryns.fact.homer.title", defaultValue: "In Homer", comment: "Fact label for Tiryns")
        static let factHomerValue = LocalizedStringResource("places.tiryns.fact.homer.value", defaultValue: "Tiryns of the great walls", comment: "Fact value for Tiryns")
        static let factHeritageTitle = LocalizedStringResource("places.tiryns.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Tiryns")
        static let factHeritageValue = LocalizedStringResource("places.tiryns.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1999", comment: "Fact value for Tiryns")
    }
    enum Phaistos {
        static let name = LocalizedStringResource("places.phaistos.name", defaultValue: "Phaistos", comment: "Name of Phaistos")
        static let subtitle = LocalizedStringResource("places.phaistos.subtitle", defaultValue: "Minoan palace above the Messara plain", comment: "Short description under the name of Phaistos")
        static let country = LocalizedStringResource("places.phaistos.country", defaultValue: "Greece", comment: "Country where Phaistos is")
        static let summary = LocalizedStringResource("places.phaistos.summary", defaultValue: "Phaistos, in southern Crete, was the second-largest Minoan palace after Knossos. The first palace was built around 1900 BCE, destroyed by earthquakes and rebuilt around 1700 BCE around a large paved central court. In 1908 excavators found the Phaistos Disc here, a clay disc stamped with 45 different signs that no one has yet deciphered.", comment: "Summary paragraph about Phaistos")
        static let imageCredit = LocalizedStringResource("places.phaistos.imageCredit", defaultValue: "Photo: Jebulon, CC0, via Wikimedia Commons", comment: "Photographer and license of the Phaistos photo")
        static let factDiscTitle = LocalizedStringResource("places.phaistos.fact.disc.title", defaultValue: "Phaistos Disc", comment: "Fact label for Phaistos")
        static let factDiscValue = LocalizedStringResource("places.phaistos.fact.disc.value", defaultValue: "Found 1908, still undeciphered", comment: "Fact value for Phaistos")
        static let factRebuiltTitle = LocalizedStringResource("places.phaistos.fact.rebuilt.title", defaultValue: "Second palace", comment: "Fact label for Phaistos")
        static let factRebuiltValue = LocalizedStringResource("places.phaistos.fact.rebuilt.value", defaultValue: "Rebuilt after about 1700 BCE", comment: "Fact value for Phaistos")
        static let factHeritageTitle = LocalizedStringResource("places.phaistos.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Phaistos")
        static let factHeritageValue = LocalizedStringResource("places.phaistos.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2025", comment: "Fact value for Phaistos")
    }
    enum Avebury {
        static let name = LocalizedStringResource("places.avebury.name", defaultValue: "Avebury", comment: "Name of Avebury")
        static let subtitle = LocalizedStringResource("places.avebury.subtitle", defaultValue: "Largest stone circle in Britain", comment: "Short description under the name of Avebury")
        static let country = LocalizedStringResource("places.avebury.country", defaultValue: "United Kingdom", comment: "Country where Avebury is")
        static let summary = LocalizedStringResource("places.avebury.summary", defaultValue: "Avebury, in Wiltshire, is the largest stone circle in Britain, built around 2600 BCE. A huge ditch and bank about 420 m across enclose an outer ring that once held around 100 standing stones, with two smaller circles inside. Part of a village now sits within the henge, and many stones were buried or broken up in the Middle Ages and later.", comment: "Summary paragraph about Avebury")
        static let imageCredit = LocalizedStringResource("places.avebury.imageCredit", defaultValue: "Photo: MikPeach, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Avebury photo")
        static let factHengeTitle = LocalizedStringResource("places.avebury.fact.henge.title", defaultValue: "Henge", comment: "Fact label for Avebury")
        static let factHengeValue = LocalizedStringResource("places.avebury.fact.henge.value", defaultValue: "About 420 m across", comment: "Fact value for Avebury")
        static let factStonesTitle = LocalizedStringResource("places.avebury.fact.stones.title", defaultValue: "Outer circle", comment: "Fact label for Avebury")
        static let factStonesValue = LocalizedStringResource("places.avebury.fact.stones.value", defaultValue: "Once about 100 stones", comment: "Fact value for Avebury")
        static let factHeritageTitle = LocalizedStringResource("places.avebury.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Avebury")
        static let factHeritageValue = LocalizedStringResource("places.avebury.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1986", comment: "Fact value for Avebury")
    }
}
