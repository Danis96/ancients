//
//  L10n+PeopleContentEurope.swift
//  ancientPlaces
//

// Content for the built-in peoples of Europe. Hard-coded content is user-facing, so it is localized too.
// Facts checked against Britannica, World History Encyclopedia and Wikipedia. Debated interpretations are worded as such.

import Foundation

extension L10n.Peoples {
    enum Mycenaeans {
        static let name = LocalizedStringResource("peoples.mycenaeans.name", defaultValue: "Mycenaeans", comment: "Name of the people Mycenaeans")
        static let subtitle = LocalizedStringResource("peoples.mycenaeans.subtitle", defaultValue: "Bronze Age Greeks", comment: "Short description under the name of the people Mycenaeans")
        static let period = LocalizedStringResource("peoples.mycenaeans.period", defaultValue: "c. 1600–1100 BCE", comment: "Approximate time span of the people Mycenaeans")
        static let region = LocalizedStringResource("peoples.mycenaeans.region", defaultValue: "Mainland Greece", comment: "Region where the people Mycenaeans lived")
        static let summary = LocalizedStringResource("peoples.mycenaeans.summary", defaultValue: "The Mycenaeans were the first Greek-speaking civilization, named after their chief city. Warrior kings ruled from fortified palaces, kept records in the Linear B script and traded across the Mediterranean. Around 1200 BCE the palaces were destroyed or abandoned, and Greece entered a long dark age.", comment: "Summary paragraph about the people Mycenaeans")
        static let religion = LocalizedStringResource("peoples.mycenaeans.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Mycenaeans")
        static let religionSummary = LocalizedStringResource("peoples.mycenaeans.religionSummary", defaultValue: "Linear B tablets record offerings to gods later worshipped by all Greeks, including Zeus, Hera and Poseidon. Poseidon seems to have been especially important at the palace of Pylos.", comment: "Paragraph about the religion of the people Mycenaeans")
        static let imageCaption = LocalizedStringResource("peoples.mycenaeans.imageCaption", defaultValue: "Gold funeral mask from Grave Circle A, Mycenae (c. 1550 BCE)", comment: "Caption under the photo of the people Mycenaeans: what the photo shows")
    }
    enum Greeks {
        static let name = LocalizedStringResource("peoples.greeks.name", defaultValue: "Ancient Greeks", comment: "Name of the people Ancient Greeks")
        static let subtitle = LocalizedStringResource("peoples.greeks.subtitle", defaultValue: "City-states of the Aegean", comment: "Short description under the name of the people Ancient Greeks")
        static let period = LocalizedStringResource("peoples.greeks.period", defaultValue: "c. 800–146 BCE", comment: "Approximate time span of the people Ancient Greeks")
        static let region = LocalizedStringResource("peoples.greeks.region", defaultValue: "Greece and the Mediterranean", comment: "Region where the people Ancient Greeks lived")
        static let summary = LocalizedStringResource("peoples.greeks.summary", defaultValue: "From the 8th century BCE, Greeks lived in hundreds of independent city-states around the Aegean and founded colonies from Spain to the Black Sea. They shared a language, gods and festivals such as the Olympic Games. Athens developed democracy, and Greek drama, philosophy and science shaped later Europe.", comment: "Summary paragraph about the people Ancient Greeks")
        static let religion = LocalizedStringResource("peoples.greeks.religion", defaultValue: "Polytheism", comment: "Short name of the religion of the people Ancient Greeks")
        static let religionSummary = LocalizedStringResource("peoples.greeks.religionSummary", defaultValue: "Greeks worshipped the Olympian gods led by Zeus, while each city honoured its own patron, like Athena in Athens. Worship centred on sacrifice at outdoor altars, festivals and oracles such as Delphi.", comment: "Paragraph about the religion of the people Ancient Greeks")
        static let imageCaption = LocalizedStringResource("peoples.greeks.imageCaption", defaultValue: "Discobolus, Roman copies of a Greek bronze by Myron (c. 450 BCE)", comment: "Caption under the photo of the people Ancient Greeks: what the photo shows")
    }
    enum Romans {
        static let name = LocalizedStringResource("peoples.romans.name", defaultValue: "Ancient Romans", comment: "Name of the people Ancient Romans")
        static let subtitle = LocalizedStringResource("peoples.romans.subtitle", defaultValue: "Rome and its empire", comment: "Short description under the name of the people Ancient Romans")
        static let period = LocalizedStringResource("peoples.romans.period", defaultValue: "c. 509 BCE – 476 CE", comment: "Approximate time span of the people Ancient Romans")
        static let region = LocalizedStringResource("peoples.romans.region", defaultValue: "Mediterranean and Europe", comment: "Region where the people Ancient Romans lived")
        static let summary = LocalizedStringResource("peoples.romans.summary", defaultValue: "Rome grew from a city on the Tiber into a republic and then an empire that, by the 2nd century CE, stretched from Britain to Egypt and Mesopotamia. Romans built roads, aqueducts and cities on a vast scale, and their law and Latin language shaped Europe. The western empire ended in 476 CE.", comment: "Summary paragraph about the people Ancient Romans")
        static let religion = LocalizedStringResource("peoples.romans.religion", defaultValue: "Polytheism, later Christianity", comment: "Short name of the religion of the people Ancient Romans")
        static let religionSummary = LocalizedStringResource("peoples.romans.religionSummary", defaultValue: "Romans honoured many gods, led by Jupiter, Juno and Minerva, as well as household spirits and, later, deified emperors. Public religion was a contract: correct rituals kept the gods' favour for the state. In the 4th century CE Christianity became the empire's official religion.", comment: "Paragraph about the religion of the people Ancient Romans")
        static let imageCaption = LocalizedStringResource("peoples.romans.imageCaption", defaultValue: "Augustus of Prima Porta, statue of the first emperor", comment: "Caption under the photo of the people Ancient Romans: what the photo shows")
    }
    enum CarnacBuilders {
        static let name = LocalizedStringResource("peoples.carnacBuilders.name", defaultValue: "Neolithic Bretons", comment: "Name of the people Neolithic Bretons")
        static let subtitle = LocalizedStringResource("peoples.carnacBuilders.subtitle", defaultValue: "Builders of the Carnac stones", comment: "Short description under the name of the people Neolithic Bretons")
        static let period = LocalizedStringResource("peoples.carnacBuilders.period", defaultValue: "c. 5000–2500 BCE", comment: "Approximate time span of the people Neolithic Bretons")
        static let region = LocalizedStringResource("peoples.carnacBuilders.region", defaultValue: "Brittany, France", comment: "Region where the people Neolithic Bretons lived")
        static let summary = LocalizedStringResource("peoples.carnacBuilders.summary", defaultValue: "Farming communities settled in Brittany in the 5th millennium BCE and raised some of Europe's earliest megaliths: standing stones, stone rows and chambered tombs. They grew cereals, kept cattle and buried polished axes of jade brought from the Alps. They left no writing.", comment: "Summary paragraph about the people Neolithic Bretons")
        static let religion = LocalizedStringResource("peoples.carnacBuilders.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Neolithic Bretons")
        static let religionSummary = LocalizedStringResource("peoples.carnacBuilders.religionSummary", defaultValue: "Without writing, only their monuments speak. Great burial mounds, carved passage graves and offerings of fine axes suggest that the dead and the ancestors mattered deeply.", comment: "Paragraph about the religion of the people Neolithic Bretons")
        static let imageCaption = LocalizedStringResource("peoples.carnacBuilders.imageCaption", defaultValue: "Tumulus Saint-Michel, a great Neolithic burial mound at Carnac", comment: "Caption under the photo of the people Neolithic Bretons: what the photo shows")
    }
    enum LepenskiVirPeople {
        static let name = LocalizedStringResource("peoples.lepenskiVirPeople.name", defaultValue: "Lepenski Vir people", comment: "Name of the people Lepenski Vir people")
        static let subtitle = LocalizedStringResource("peoples.lepenskiVirPeople.subtitle", defaultValue: "Hunter-fishers of the Danube Gorges", comment: "Short description under the name of the people Lepenski Vir people")
        static let period = LocalizedStringResource("peoples.lepenskiVirPeople.period", defaultValue: "c. 9500–5900 BCE", comment: "Approximate time span of the people Lepenski Vir people")
        static let region = LocalizedStringResource("peoples.lepenskiVirPeople.region", defaultValue: "Iron Gates, Serbia and Romania", comment: "Region where the people Lepenski Vir people lived")
        static let summary = LocalizedStringResource("peoples.lepenskiVirPeople.summary", defaultValue: "The people of Lepenski Vir lived by fishing the Danube's rich waters and hunting in the gorges. Unusually for hunter-gatherers, they lived in permanent villages. Around 6200 BCE they met the first farmers arriving from the south, and over the following centuries their way of life merged with farming.", comment: "Summary paragraph about the people Lepenski Vir people")
        static let religion = LocalizedStringResource("peoples.lepenskiVirPeople.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Lepenski Vir people")
        static let religionSummary = LocalizedStringResource("peoples.lepenskiVirPeople.religionSummary", defaultValue: "Carved boulders with fish-like faces stood beside the hearths of their houses, and the dead were buried in the village. The river, its fish and the ancestors seem to have been at the centre of their beliefs.", comment: "Paragraph about the religion of the people Lepenski Vir people")
        static let imageCaption = LocalizedStringResource("peoples.lepenskiVirPeople.imageCaption", defaultValue: "Protective roof over the excavated village of Lepenski Vir", comment: "Caption under the photo of the people Lepenski Vir people: what the photo shows")
    }
}
