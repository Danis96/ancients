//
//  L10n+PeopleContentAfricaOceania.swift
//  ancientPlaces
//

// Content for the built-in peoples of Africa and Oceania. Hard-coded content is user-facing, so it is localized too.
// Facts checked against Britannica, World History Encyclopedia and Wikipedia. Debated interpretations are worded as such.

import Foundation

extension L10n.Peoples {
    enum Kushites {
        static let name = LocalizedStringResource("peoples.kushites.name", defaultValue: "Kushites", comment: "Name of the people Kushites")
        static let subtitle = LocalizedStringResource("peoples.kushites.subtitle", defaultValue: "Kingdom of Kush on the Nile", comment: "Short description under the name of the people Kushites")
        static let period = LocalizedStringResource("peoples.kushites.period", defaultValue: "c. 1070 BCE – 350 CE", comment: "Approximate time span of the people Kushites")
        static let region = LocalizedStringResource("peoples.kushites.region", defaultValue: "Nubia, Sudan", comment: "Region where the people Kushites lived")
        static let summary = LocalizedStringResource("peoples.kushites.summary", defaultValue: "The Kingdom of Kush in Nubia was Egypt's southern neighbour and sometimes its rival. Its kings ruled Egypt itself as the 25th Dynasty, around 744–656 BCE. Later, from Meroë, Kush grew rich on gold, iron and trade with the Mediterranean and inner Africa, until it declined in the 4th century CE.", comment: "Summary paragraph about the people Kushites")
        static let religion = LocalizedStringResource("peoples.kushites.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Kushites")
        static let religionSummary = LocalizedStringResource("peoples.kushites.religionSummary", defaultValue: "Kushites worshipped Egyptian gods such as Amun alongside their own, like the lion-headed war god Apedemak. Kings were buried under pyramids long after Egypt had stopped building them.", comment: "Paragraph about the religion of the people Kushites")
        static let imageCaption = LocalizedStringResource("peoples.kushites.imageCaption", defaultValue: "Statues of Kushite kings of the Napatan period", comment: "Caption under the photo of the people Kushites: what the photo shows")
    }
    enum Carthaginians {
        static let name = LocalizedStringResource("peoples.carthaginians.name", defaultValue: "Carthaginians", comment: "Name of the people Carthaginians")
        static let subtitle = LocalizedStringResource("peoples.carthaginians.subtitle", defaultValue: "Phoenicians of the western Mediterranean", comment: "Short description under the name of the people Carthaginians")
        static let period = LocalizedStringResource("peoples.carthaginians.period", defaultValue: "c. 814–146 BCE", comment: "Approximate time span of the people Carthaginians")
        static let region = LocalizedStringResource("peoples.carthaginians.region", defaultValue: "Tunisia and the western Mediterranean", comment: "Region where the people Carthaginians lived")
        static let summary = LocalizedStringResource("peoples.carthaginians.summary", defaultValue: "The Carthaginians descended from Phoenician settlers from Tyre and spoke Punic, a Semitic language. Their fleets and merchants dominated trade in the western Mediterranean, with outposts in Sicily, Sardinia and Spain. Rome defeated them in three Punic Wars and destroyed Carthage in 146 BCE.", comment: "Summary paragraph about the people Carthaginians")
        static let religion = LocalizedStringResource("peoples.carthaginians.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Carthaginians")
        static let religionSummary = LocalizedStringResource("peoples.carthaginians.religionSummary", defaultValue: "Baal Hammon and the goddess Tanit were the chief gods. At the sanctuary called the tophet, urns hold the burned bones of infants and animals; whether these were child sacrifices, as Greek and Roman writers claimed, is debated.", comment: "Paragraph about the religion of the people Carthaginians")
        static let imageCaption = LocalizedStringResource("peoples.carthaginians.imageCaption", defaultValue: "Painting of Punic Carthage and its harbours, Carthage Museum", comment: "Caption under the photo of the people Carthaginians: what the photo shows")
    }
    enum Aksumites {
        static let name = LocalizedStringResource("peoples.aksumites.name", defaultValue: "Aksumites", comment: "Name of the people Aksumites")
        static let subtitle = LocalizedStringResource("peoples.aksumites.subtitle", defaultValue: "Trading kingdom of the Horn of Africa", comment: "Short description under the name of the people Aksumites")
        static let period = LocalizedStringResource("peoples.aksumites.period", defaultValue: "c. 100–940 CE", comment: "Approximate time span of the people Aksumites")
        static let region = LocalizedStringResource("peoples.aksumites.region", defaultValue: "Northern Ethiopia and Eritrea", comment: "Region where the people Aksumites lived")
        static let summary = LocalizedStringResource("peoples.aksumites.summary", defaultValue: "The Aksumites traded ivory, gold and incense between Rome, Arabia and India through their Red Sea port of Adulis. They wrote in Ge'ez, a script still used by the Ethiopian church, and minted coins in gold, silver and bronze. The 3rd-century prophet Mani counted Aksum among the four great kingdoms of the world.", comment: "Summary paragraph about the people Aksumites")
        static let religion = LocalizedStringResource("peoples.aksumites.religion", defaultValue: "Polytheism, then Christianity", comment: "Short name of the religion of the people Aksumites")
        static let religionSummary = LocalizedStringResource("peoples.aksumites.religionSummary", defaultValue: "Early Aksumites worshipped gods such as Astar and Mahrem, whom the kings called their father. King Ezana converted to Christianity around 330 CE, and his coins replaced the crescent and disk with the cross.", comment: "Paragraph about the religion of the people Aksumites")
        static let imageCaption = LocalizedStringResource("peoples.aksumites.imageCaption", defaultValue: "Aksumite coin showing a king (4th century CE)", comment: "Caption under the photo of the people Aksumites: what the photo shows")
    }
    enum RapaNui {
        static let name = LocalizedStringResource("peoples.rapaNui.name", defaultValue: "Rapa Nui", comment: "Name of the people Rapa Nui")
        static let subtitle = LocalizedStringResource("peoples.rapaNui.subtitle", defaultValue: "Polynesian islanders of Easter Island", comment: "Short description under the name of the people Rapa Nui")
        static let period = LocalizedStringResource("peoples.rapaNui.period", defaultValue: "c. 1200 CE – today", comment: "Approximate time span of the people Rapa Nui")
        static let region = LocalizedStringResource("peoples.rapaNui.region", defaultValue: "Rapa Nui (Easter Island), Chile", comment: "Region where the people Rapa Nui lived")
        static let summary = LocalizedStringResource("peoples.rapaNui.summary", defaultValue: "Polynesian voyagers reached Rapa Nui, one of the most remote inhabited islands in the world, around 1200 CE. Clans carved moai and grew sweet potatoes in gardens mulched with stones. Recent research suggests the population did not collapse on its own: the great losses came after European contact and the slave raids of the 1860s.", comment: "Summary paragraph about the people Rapa Nui")
        static let religion = LocalizedStringResource("peoples.rapaNui.religion", defaultValue: "Ancestor worship", comment: "Short name of the religion of the people Rapa Nui")
        static let religionSummary = LocalizedStringResource("peoples.rapaNui.religionSummary", defaultValue: "Moai are thought to represent deified ancestors whose mana, or spiritual power, protected the clan. Later, the Birdman cult at Orongo chose a leader each year through a race to bring back the first sooty tern egg.", comment: "Paragraph about the religion of the people Rapa Nui")
        static let imageCaption = LocalizedStringResource("peoples.rapaNui.imageCaption", defaultValue: "Moai on the slopes of the Rano Raraku quarry", comment: "Caption under the photo of the people Rapa Nui: what the photo shows")
    }
}
