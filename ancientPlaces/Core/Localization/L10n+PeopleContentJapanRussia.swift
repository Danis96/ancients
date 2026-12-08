//
//  L10n+PeopleContentJapanRussia.swift
//  ancientPlaces
//

// Content for the built-in peoples of Japan and Russia. Hard-coded content is user-facing, so it is localized too.
// Facts checked against Britannica, World History Encyclopedia and Wikipedia. Debated interpretations are worded as such.

import Foundation
extension L10n.Peoples {
    enum Jomon {
        static let name = LocalizedStringResource("peoples.jomon.name", defaultValue: "Jōmon people", comment: "Name of the people Jōmon people")
        static let subtitle = LocalizedStringResource("peoples.jomon.subtitle", defaultValue: "Prehistoric hunter-gatherers of Japan", comment: "Short description under the name of the people Jōmon people")
        static let period = LocalizedStringResource("peoples.jomon.period", defaultValue: "c. 14,000–300 BCE", comment: "Approximate time span of the people Jōmon people")
        static let region = LocalizedStringResource("peoples.jomon.region", defaultValue: "Japanese archipelago", comment: "Region where the people Jōmon people lived")
        static let summary = LocalizedStringResource("peoples.jomon.summary", defaultValue: "The Jōmon were hunter-gatherers who lived across Japan for more than 10,000 years. They made some of the world's oldest pottery, named for its cord-marked (jōmon) patterns, and lived in settled villages of pit houses without growing rice. From around 900–300 BCE rice farmers of the Yayoi culture arrived from the Asian mainland and gradually replaced their way of life.", comment: "Summary paragraph about the people Jōmon people")
        static let religion = LocalizedStringResource("peoples.jomon.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Jōmon people")
        static let religionSummary = LocalizedStringResource("peoples.jomon.religionSummary", defaultValue: "With no writing, their beliefs are known only from objects. Clay dogū figurines, stone circles and careful burials suggest rites for fertility, healing and the dead.", comment: "Paragraph about the religion of the people Jōmon people")
        static let imageCaption = LocalizedStringResource("peoples.jomon.imageCaption", defaultValue: "Flame-style Jōmon pot (c. 3000 BCE)", comment: "Caption under the photo of the people Jōmon people: what the photo shows")
    }
    enum Yamato {
        static let name = LocalizedStringResource("peoples.yamato.name", defaultValue: "Yamato", comment: "Name of the people Yamato")
        static let subtitle = LocalizedStringResource("peoples.yamato.subtitle", defaultValue: "Early Japanese state of the Kofun and Asuka periods", comment: "Short description under the name of the people Yamato")
        static let period = LocalizedStringResource("peoples.yamato.period", defaultValue: "c. 250–710 CE", comment: "Approximate time span of the people Yamato")
        static let region = LocalizedStringResource("peoples.yamato.region", defaultValue: "Nara plain and western Japan", comment: "Region where the people Yamato lived")
        static let summary = LocalizedStringResource("peoples.yamato.summary", defaultValue: "The Yamato were the ruling clan and early state that unified much of Japan from their base on the Nara plain. Their great kings were buried in giant keyhole-shaped mounds, which give the Kofun period its name. In the 6th and 7th centuries they adopted Buddhism, Chinese writing and law, laying the foundations of the Japanese imperial state.", comment: "Summary paragraph about the people Yamato")
        static let religion = LocalizedStringResource("peoples.yamato.religion", defaultValue: "Shinto, then also Buddhism", comment: "Short name of the religion of the people Yamato")
        static let religionSummary = LocalizedStringResource("peoples.yamato.religionSummary", defaultValue: "The Yamato worshipped kami, the spirits of nature, places and ancestors, and traced their rulers back to the sun goddess Amaterasu. From the 6th century Buddhism was adopted at court, and the two traditions grew side by side.", comment: "Paragraph about the religion of the people Yamato")
        static let imageCaption = LocalizedStringResource("peoples.yamato.imageCaption", defaultValue: "Haniwa warrior in armour, 6th century", comment: "Caption under the photo of the people Yamato: what the photo shows")
    }
    enum Sintashta {
        static let name = LocalizedStringResource("peoples.sintashta.name", defaultValue: "Sintashta culture", comment: "Name of the people Sintashta culture")
        static let subtitle = LocalizedStringResource("peoples.sintashta.subtitle", defaultValue: "Bronze Age chariot builders of the Urals", comment: "Short description under the name of the people Sintashta culture")
        static let period = LocalizedStringResource("peoples.sintashta.period", defaultValue: "c. 2100–1800 BCE", comment: "Approximate time span of the people Sintashta culture")
        static let region = LocalizedStringResource("peoples.sintashta.region", defaultValue: "Southern Urals, Russia and Kazakhstan", comment: "Region where the people Sintashta culture lived")
        static let summary = LocalizedStringResource("peoples.sintashta.summary", defaultValue: "The Sintashta people built fortified settlements on the steppe east of the southern Urals and worked copper on a large scale. Their graves hold the earliest known spoke-wheeled chariots, buried with pairs of horses. Many scholars link them with early speakers of Indo-Iranian languages, the ancestors of the peoples of the Rigveda and the Avesta.", comment: "Summary paragraph about the people Sintashta culture")
        static let religion = LocalizedStringResource("peoples.sintashta.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Sintashta culture")
        static let religionSummary = LocalizedStringResource("peoples.sintashta.religionSummary", defaultValue: "No texts survive. Horse sacrifices and chariot burials show the dead were sent off with a warrior's equipment, and some scholars see parallels with funeral rites later described in the Rigveda.", comment: "Paragraph about the religion of the people Sintashta culture")
        static let imageCaption = LocalizedStringResource("peoples.sintashta.imageCaption", defaultValue: "Bronze tools and weapons of the Sintashta culture, Ufa museum", comment: "Caption under the photo of the people Sintashta culture: what the photo shows")
    }
    enum Pazyryk {
        static let name = LocalizedStringResource("peoples.pazyryk.name", defaultValue: "Pazyryk culture", comment: "Name of the people Pazyryk culture")
        static let subtitle = LocalizedStringResource("peoples.pazyryk.subtitle", defaultValue: "Iron Age horse nomads of the Altai", comment: "Short description under the name of the people Pazyryk culture")
        static let period = LocalizedStringResource("peoples.pazyryk.period", defaultValue: "c. 600–200 BCE", comment: "Approximate time span of the people Pazyryk culture")
        static let region = LocalizedStringResource("peoples.pazyryk.region", defaultValue: "Altai Mountains, Siberia", comment: "Region where the people Pazyryk culture lived")
        static let summary = LocalizedStringResource("peoples.pazyryk.summary", defaultValue: "The Pazyryk were mounted herders of the Altai, part of the wider Scythian world that stretched across the Eurasian steppe. They buried their leaders under stone mounds with horses, felt and silk. Frozen in the ground, their tombs preserved tattooed bodies and textiles that show contact with Persia and China.", comment: "Summary paragraph about the people Pazyryk culture")
        static let religion = LocalizedStringResource("peoples.pazyryk.religion", defaultValue: "Not recorded", comment: "Short name of the religion of the people Pazyryk culture")
        static let religionSummary = LocalizedStringResource("peoples.pazyryk.religionSummary", defaultValue: "Without texts, their beliefs are read from burials. Horses were killed to accompany the dead, bodies were carefully embalmed, and deer, griffins and other animals filled their clothing, harness and tattoos.", comment: "Paragraph about the religion of the people Pazyryk culture")
        static let imageCaption = LocalizedStringResource("peoples.pazyryk.imageCaption", defaultValue: "The Pazyryk carpet (c. 400 BCE), Hermitage Museum", comment: "Caption under the photo of the people Pazyryk culture: what the photo shows")
    }
}
