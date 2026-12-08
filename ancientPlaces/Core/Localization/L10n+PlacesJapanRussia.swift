//
//  L10n+PlacesJapanRussia.swift
//  ancientPlaces
//

// Content for the built-in places in Japan and Russia. Hard-coded content is user-facing, so it is localized too.
// Facts checked against UNESCO, Britannica, museum and excavation sources.

import Foundation
extension L10n.Places {
    enum SannaiMaruyama {
        static let name = LocalizedStringResource("places.sannaimaruyama.name", defaultValue: "Sannai-Maruyama", comment: "Name of Sannai-Maruyama")
        static let subtitle = LocalizedStringResource("places.sannaimaruyama.subtitle", defaultValue: "Great Jōmon village in northern Japan", comment: "Short description under the name of Sannai-Maruyama")
        static let country = LocalizedStringResource("places.sannaimaruyama.country", defaultValue: "Japan", comment: "Country where Sannai-Maruyama is")
        static let summary = LocalizedStringResource("places.sannaimaruyama.summary", defaultValue: "Sannai-Maruyama, on the edge of Aomori in northern Honshu, was one of the largest villages of Jōmon Japan, lived in from about 3900 to 2200 BCE. Excavations that began in 1992 found pit houses, a long hall, raised storehouses and the post holes of a huge building held up by six chestnut trunks. Clay figurines, lacquerware and jade traded from far away show a settled life built on fishing, gathering and tending chestnut groves.", comment: "Summary paragraph about Sannai-Maruyama")
        static let imageCredit = LocalizedStringResource("places.sannaimaruyama.imageCredit", defaultValue: "Photo: 663highland, CC BY 2.5, via Wikimedia Commons", comment: "Photographer and license of the Sannai-Maruyama photo")
        static let factPillarsTitle = LocalizedStringResource("places.sannaimaruyama.fact.pillars.title", defaultValue: "Six-pillar building", comment: "Fact label for Sannai-Maruyama")
        static let factPillarsValue = LocalizedStringResource("places.sannaimaruyama.fact.pillars.value", defaultValue: "Chestnut posts about 1 m across", comment: "Fact value for Sannai-Maruyama")
        static let factFigurinesTitle = LocalizedStringResource("places.sannaimaruyama.fact.figurines.title", defaultValue: "Clay figurines", comment: "Fact label for Sannai-Maruyama")
        static let factFigurinesValue = LocalizedStringResource("places.sannaimaruyama.fact.figurines.value", defaultValue: "Hundreds, many flat and cross-shaped", comment: "Fact value for Sannai-Maruyama")
        static let factHeritageTitle = LocalizedStringResource("places.sannaimaruyama.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Sannai-Maruyama")
        static let factHeritageValue = LocalizedStringResource("places.sannaimaruyama.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2021", comment: "Fact value for Sannai-Maruyama")
    }
    enum DaisenKofun {
        static let name = LocalizedStringResource("places.daisenkofun.name", defaultValue: "Daisen Kofun", comment: "Name of Daisen Kofun")
        static let subtitle = LocalizedStringResource("places.daisenkofun.subtitle", defaultValue: "Japan's largest keyhole-shaped tomb", comment: "Short description under the name of Daisen Kofun")
        static let country = LocalizedStringResource("places.daisenkofun.country", defaultValue: "Japan", comment: "Country where Daisen Kofun is")
        static let summary = LocalizedStringResource("places.daisenkofun.summary", defaultValue: "Daisen Kofun in Sakai, near Osaka, is the largest burial mound in Japan: a keyhole-shaped hill about 486 m long, ringed by three moats. It was built in the mid-5th century CE and is traditionally the tomb of Emperor Nintoku. The Imperial Household Agency treats it as an imperial tomb and allows no visitors or excavation inside, so who is buried there remains uncertain.", comment: "Summary paragraph about Daisen Kofun")
        static let imageCredit = LocalizedStringResource("places.daisenkofun.imageCredit", defaultValue: "Photo: Sakai Yayoi, CC0, via Wikimedia Commons", comment: "Photographer and license of the Daisen Kofun photo")
        static let factLengthTitle = LocalizedStringResource("places.daisenkofun.fact.length.title", defaultValue: "Mound length", comment: "Fact label for Daisen Kofun")
        static let factLengthValue = LocalizedStringResource("places.daisenkofun.fact.length.value", defaultValue: "About 486 m", comment: "Fact value for Daisen Kofun")
        static let factBuilderTitle = LocalizedStringResource("places.daisenkofun.fact.builder.title", defaultValue: "Traditionally for", comment: "Fact label for Daisen Kofun")
        static let factBuilderValue = LocalizedStringResource("places.daisenkofun.fact.builder.value", defaultValue: "Emperor Nintoku", comment: "Fact value for Daisen Kofun")
        static let factHeritageTitle = LocalizedStringResource("places.daisenkofun.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Daisen Kofun")
        static let factHeritageValue = LocalizedStringResource("places.daisenkofun.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 2019", comment: "Fact value for Daisen Kofun")
    }
    enum Horyuji {
        static let name = LocalizedStringResource("places.horyuji.name", defaultValue: "Hōryū-ji", comment: "Name of Hōryū-ji")
        static let subtitle = LocalizedStringResource("places.horyuji.subtitle", defaultValue: "Temple with the world's oldest wooden buildings", comment: "Short description under the name of Hōryū-ji")
        static let country = LocalizedStringResource("places.horyuji.country", defaultValue: "Japan", comment: "Country where Hōryū-ji is")
        static let summary = LocalizedStringResource("places.horyuji.summary", defaultValue: "Hōryū-ji, in Ikaruga near Nara, was founded in 607 CE by Prince Shōtoku, an early champion of Buddhism in Japan. The first temple burned in 670 and was rebuilt soon after; its main hall and five-storey pagoda, from around 700, are among the oldest surviving wooden buildings in the world. Inside are some of the earliest Buddhist statues made in Japan.", comment: "Summary paragraph about Hōryū-ji")
        static let imageCredit = LocalizedStringResource("places.horyuji.imageCredit", defaultValue: "Photo: 663highland, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Hōryū-ji photo")
        static let factFounderTitle = LocalizedStringResource("places.horyuji.fact.founder.title", defaultValue: "Founder", comment: "Fact label for Hōryū-ji")
        static let factFounderValue = LocalizedStringResource("places.horyuji.fact.founder.value", defaultValue: "Prince Shōtoku, 607 CE", comment: "Fact value for Hōryū-ji")
        static let factPagodaTitle = LocalizedStringResource("places.horyuji.fact.pagoda.title", defaultValue: "Five-storey pagoda", comment: "Fact label for Hōryū-ji")
        static let factPagodaValue = LocalizedStringResource("places.horyuji.fact.pagoda.value", defaultValue: "About 32 m tall", comment: "Fact value for Hōryū-ji")
        static let factHeritageTitle = LocalizedStringResource("places.horyuji.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Hōryū-ji")
        static let factHeritageValue = LocalizedStringResource("places.horyuji.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1993", comment: "Fact value for Hōryū-ji")
    }
    enum Ise {
        static let name = LocalizedStringResource("places.ise.name", defaultValue: "Ise Grand Shrine", comment: "Name of Ise Grand Shrine")
        static let subtitle = LocalizedStringResource("places.ise.subtitle", defaultValue: "Shinto's holiest shrine, rebuilt every 20 years", comment: "Short description under the name of Ise Grand Shrine")
        static let country = LocalizedStringResource("places.ise.country", defaultValue: "Japan", comment: "Country where Ise Grand Shrine is")
        static let summary = LocalizedStringResource("places.ise.summary", defaultValue: "The Ise Grand Shrine, in Mie Prefecture, is the most sacred site of Shinto. Its inner shrine, Naikū, is dedicated to the sun goddess Amaterasu, from whom the imperial family claims descent. Since the first recorded rebuilding in 690 CE, the main halls have been rebuilt in plain cypress on a neighbouring plot about every 20 years, so the building is always new while its design is ancient.", comment: "Summary paragraph about Ise Grand Shrine")
        static let imageCredit = LocalizedStringResource("places.ise.imageCredit", defaultValue: "Photo: N yotarou, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Ise Grand Shrine photo")
        static let factDeityTitle = LocalizedStringResource("places.ise.fact.deity.title", defaultValue: "Enshrined deity", comment: "Fact label for Ise Grand Shrine")
        static let factDeityValue = LocalizedStringResource("places.ise.fact.deity.value", defaultValue: "Amaterasu, the sun goddess", comment: "Fact value for Ise Grand Shrine")
        static let factRebuildTitle = LocalizedStringResource("places.ise.fact.rebuild.title", defaultValue: "Rebuilt", comment: "Fact label for Ise Grand Shrine")
        static let factRebuildValue = LocalizedStringResource("places.ise.fact.rebuild.value", defaultValue: "Every 20 years, most recently in 2013", comment: "Fact value for Ise Grand Shrine")
        static let factMirrorTitle = LocalizedStringResource("places.ise.fact.mirror.title", defaultValue: "Sacred treasure", comment: "Fact label for Ise Grand Shrine")
        static let factMirrorValue = LocalizedStringResource("places.ise.fact.mirror.value", defaultValue: "The Yata no Kagami mirror, never shown", comment: "Fact value for Ise Grand Shrine")
    }
    enum Arkaim {
        static let name = LocalizedStringResource("places.arkaim.name", defaultValue: "Arkaim", comment: "Name of Arkaim")
        static let subtitle = LocalizedStringResource("places.arkaim.subtitle", defaultValue: "Fortified Bronze Age settlement in the southern Urals", comment: "Short description under the name of Arkaim")
        static let country = LocalizedStringResource("places.arkaim.country", defaultValue: "Russia", comment: "Country where Arkaim is")
        static let summary = LocalizedStringResource("places.arkaim.summary", defaultValue: "Arkaim is a circular fortified settlement of the Sintashta culture on the steppe south of Chelyabinsk, dating to about 2000 BCE. Two rings of earth-and-timber walls enclosed some 60 houses, many with their own well, hearth and copper-smelting furnace. Archaeologists found it in 1987 while surveying land for a reservoir; the plan was dropped, and the site is now an open-air museum.", comment: "Summary paragraph about Arkaim")
        static let imageCredit = LocalizedStringResource("places.arkaim.imageCredit", defaultValue: "Photo: Rafikova m, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Arkaim photo")
        static let factHousesTitle = LocalizedStringResource("places.arkaim.fact.houses.title", defaultValue: "Houses", comment: "Fact label for Arkaim")
        static let factHousesValue = LocalizedStringResource("places.arkaim.fact.houses.value", defaultValue: "About 60, in two rings", comment: "Fact value for Arkaim")
        static let factMetalTitle = LocalizedStringResource("places.arkaim.fact.metal.title", defaultValue: "Metalwork", comment: "Fact label for Arkaim")
        static let factMetalValue = LocalizedStringResource("places.arkaim.fact.metal.value", defaultValue: "Copper-smelting furnaces in many houses", comment: "Fact value for Arkaim")
        static let factFoundTitle = LocalizedStringResource("places.arkaim.fact.found.title", defaultValue: "Discovered", comment: "Fact label for Arkaim")
        static let factFoundValue = LocalizedStringResource("places.arkaim.fact.found.value", defaultValue: "1987, saved from a planned reservoir", comment: "Fact value for Arkaim")
    }
    enum Pazyryk {
        static let name = LocalizedStringResource("places.pazyryk.name", defaultValue: "Pazyryk Kurgans", comment: "Name of Pazyryk Kurgans")
        static let subtitle = LocalizedStringResource("places.pazyryk.subtitle", defaultValue: "Frozen tombs of the Altai horsemen", comment: "Short description under the name of Pazyryk Kurgans")
        static let country = LocalizedStringResource("places.pazyryk.country", defaultValue: "Russia", comment: "Country where Pazyryk Kurgans is")
        static let summary = LocalizedStringResource("places.pazyryk.summary", defaultValue: "In the Ulagan valley of the Altai Mountains, the Pazyryk people raised stone-covered burial mounds, or kurgans, around 300 BCE. Water seeped into the timber chambers and froze, preserving what usually rots: tattooed bodies, felt hangings, silk, saddles, horses in full harness and the oldest known pile carpet. Sergei Rudenko excavated the main mounds in 1929 and 1947–49; most finds are now in the Hermitage.", comment: "Summary paragraph about Pazyryk Kurgans")
        static let imageCredit = LocalizedStringResource("places.pazyryk.imageCredit", defaultValue: "Photo: Wieldi, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Pazyryk Kurgans photo")
        static let factCarpetTitle = LocalizedStringResource("places.pazyryk.fact.carpet.title", defaultValue: "Pazyryk carpet", comment: "Fact label for Pazyryk Kurgans")
        static let factCarpetValue = LocalizedStringResource("places.pazyryk.fact.carpet.value", defaultValue: "Oldest known knotted pile carpet", comment: "Fact value for Pazyryk Kurgans")
        static let factIceTitle = LocalizedStringResource("places.pazyryk.fact.ice.title", defaultValue: "Preserved by", comment: "Fact label for Pazyryk Kurgans")
        static let factIceValue = LocalizedStringResource("places.pazyryk.fact.ice.value", defaultValue: "Ice in the burial chambers", comment: "Fact value for Pazyryk Kurgans")
        static let factExcavationTitle = LocalizedStringResource("places.pazyryk.fact.excavation.title", defaultValue: "Excavated", comment: "Fact label for Pazyryk Kurgans")
        static let factExcavationValue = LocalizedStringResource("places.pazyryk.fact.excavation.value", defaultValue: "Sergei Rudenko, 1929 and 1947–49", comment: "Fact value for Pazyryk Kurgans")
    }
    enum Phanagoria {
        static let name = LocalizedStringResource("places.phanagoria.name", defaultValue: "Phanagoria", comment: "Name of Phanagoria")
        static let subtitle = LocalizedStringResource("places.phanagoria.subtitle", defaultValue: "Largest ancient Greek city in Russia", comment: "Short description under the name of Phanagoria")
        static let country = LocalizedStringResource("places.phanagoria.country", defaultValue: "Russia", comment: "Country where Phanagoria is")
        static let summary = LocalizedStringResource("places.phanagoria.summary", defaultValue: "Phanagoria was founded about 543 BCE by Greek colonists from Teos on the Taman Peninsula, across the strait from Crimea. It became the Asian capital of the Bosporan Kingdom, trading grain, fish and wine across the Black Sea. The sea has since risen over part of the city, and excavations continue on land and under water.", comment: "Summary paragraph about Phanagoria")
        static let imageCredit = LocalizedStringResource("places.phanagoria.imageCredit", defaultValue: "Photo: kmorozov, CC BY-SA 3.0, via Wikimedia Commons", comment: "Photographer and license of the Phanagoria photo")
        static let factFoundedTitle = LocalizedStringResource("places.phanagoria.fact.founded.title", defaultValue: "Founded", comment: "Fact label for Phanagoria")
        static let factFoundedValue = LocalizedStringResource("places.phanagoria.fact.founded.value", defaultValue: "About 543 BCE, by Greeks from Teos", comment: "Fact value for Phanagoria")
        static let factCapitalTitle = LocalizedStringResource("places.phanagoria.fact.capital.title", defaultValue: "Role", comment: "Fact label for Phanagoria")
        static let factCapitalValue = LocalizedStringResource("places.phanagoria.fact.capital.value", defaultValue: "Asian capital of the Bosporan Kingdom", comment: "Fact value for Phanagoria")
        static let factUnderwaterTitle = LocalizedStringResource("places.phanagoria.fact.underwater.title", defaultValue: "Underwater", comment: "Fact label for Phanagoria")
        static let factUnderwaterValue = LocalizedStringResource("places.phanagoria.fact.underwater.value", defaultValue: "About a third of the city is now submerged", comment: "Fact value for Phanagoria")
    }
    enum Tanais {
        static let name = LocalizedStringResource("places.tanais.name", defaultValue: "Tanais", comment: "Name of Tanais")
        static let subtitle = LocalizedStringResource("places.tanais.subtitle", defaultValue: "Greek trading town at the mouth of the Don", comment: "Short description under the name of Tanais")
        static let country = LocalizedStringResource("places.tanais.country", defaultValue: "Russia", comment: "Country where Tanais is")
        static let summary = LocalizedStringResource("places.tanais.summary", defaultValue: "Tanais was founded in the early 3rd century BCE by Greeks of the Bosporan Kingdom in the Don delta, near today's Rostov-on-Don. It was the most remote outpost of the Greek world in the northeast, where merchants traded with Scythian and Sarmatian nomads for grain, furs and slaves. The Goths sacked it around 250 CE; rebuilt, it was finally abandoned in the 5th century.", comment: "Summary paragraph about Tanais")
        static let imageCredit = LocalizedStringResource("places.tanais.imageCredit", defaultValue: "Photo: JukoFF, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Tanais photo")
        static let factFoundedTitle = LocalizedStringResource("places.tanais.fact.founded.title", defaultValue: "Founded", comment: "Fact label for Tanais")
        static let factFoundedValue = LocalizedStringResource("places.tanais.fact.founded.value", defaultValue: "Early 3rd century BCE", comment: "Fact value for Tanais")
        static let factTradeTitle = LocalizedStringResource("places.tanais.fact.trade.title", defaultValue: "Trade", comment: "Fact label for Tanais")
        static let factTradeValue = LocalizedStringResource("places.tanais.fact.trade.value", defaultValue: "Between Greeks and steppe nomads", comment: "Fact value for Tanais")
        static let factMuseumTitle = LocalizedStringResource("places.tanais.fact.museum.title", defaultValue: "Today", comment: "Fact label for Tanais")
        static let factMuseumValue = LocalizedStringResource("places.tanais.fact.museum.value", defaultValue: "Open-air archaeological museum", comment: "Fact value for Tanais")
    }
}
