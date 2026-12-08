//
//  L10n+PlacesAfricaOceania.swift
//  ancientPlaces
//

// Content for the built-in places in Africa and Oceania. Hard-coded content is user-facing, so it is localized too.
// Facts checked against UNESCO, Britannica and Wikipedia.

import Foundation

extension L10n.Places {
    enum Karnak {
        static let name = LocalizedStringResource("places.karnak.name", defaultValue: "Karnak", comment: "Name of Karnak")
        static let subtitle = LocalizedStringResource("places.karnak.subtitle", defaultValue: "Temple complex of Amun at Thebes", comment: "Short description under the name of Karnak")
        static let country = LocalizedStringResource("places.karnak.country", defaultValue: "Egypt", comment: "Country where Karnak is")
        static let summary = LocalizedStringResource("places.karnak.summary", defaultValue: "Karnak, at ancient Thebes (modern Luxor), was the main temple of the god Amun. Building began in the Middle Kingdom and went on for nearly 2,000 years, as pharaohs added halls, obelisks and gateways. Its Great Hypostyle Hall holds 134 giant columns.", comment: "Summary paragraph about Karnak")
        static let imageCredit = LocalizedStringResource("places.karnak.imageCredit", defaultValue: "Photo: Diego Delso, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Karnak photo")
        static let factColumnsTitle = LocalizedStringResource("places.karnak.fact.columns.title", defaultValue: "Hypostyle Hall", comment: "Fact label for Karnak")
        static let factColumnsValue = LocalizedStringResource("places.karnak.fact.columns.value", defaultValue: "134 columns, the tallest about 21 m", comment: "Fact value for Karnak")
        static let factSpanTitle = LocalizedStringResource("places.karnak.fact.span.title", defaultValue: "Building", comment: "Fact label for Karnak")
        static let factSpanValue = LocalizedStringResource("places.karnak.fact.span.value", defaultValue: "Nearly 2,000 years", comment: "Fact value for Karnak")
        static let factHeritageTitle = LocalizedStringResource("places.karnak.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Karnak")
        static let factHeritageValue = LocalizedStringResource("places.karnak.fact.heritage.value", defaultValue: "Ancient Thebes, UNESCO 1979", comment: "Fact value for Karnak")
    }
    enum AbuSimbel {
        static let name = LocalizedStringResource("places.abusimbel.name", defaultValue: "Abu Simbel", comment: "Name of Abu Simbel")
        static let subtitle = LocalizedStringResource("places.abusimbel.subtitle", defaultValue: "Rock temples of Ramesses II", comment: "Short description under the name of Abu Simbel")
        static let country = LocalizedStringResource("places.abusimbel.country", defaultValue: "Egypt", comment: "Country where Abu Simbel is")
        static let summary = LocalizedStringResource("places.abusimbel.summary", defaultValue: "Ramesses II had two temples cut into a sandstone cliff above the Nile in Nubia around 1264 BCE. Four seated statues of the king, about 20 metres tall, guard the main temple. In the 1960s, as Lake Nasser rose behind the Aswan High Dam, the temples were cut into blocks and moved 65 metres higher.", comment: "Summary paragraph about Abu Simbel")
        static let imageCredit = LocalizedStringResource("places.abusimbel.imageCredit", defaultValue: "Photo: Diego Delso, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Abu Simbel photo")
        static let factStatuesTitle = LocalizedStringResource("places.abusimbel.fact.statues.title", defaultValue: "Statues", comment: "Fact label for Abu Simbel")
        static let factStatuesValue = LocalizedStringResource("places.abusimbel.fact.statues.value", defaultValue: "Four colossi about 20 m tall", comment: "Fact value for Abu Simbel")
        static let factSunTitle = LocalizedStringResource("places.abusimbel.fact.sun.title", defaultValue: "Sun alignment", comment: "Fact label for Abu Simbel")
        static let factSunValue = LocalizedStringResource("places.abusimbel.fact.sun.value", defaultValue: "Twice a year, light reaches the inner sanctuary", comment: "Fact value for Abu Simbel")
        static let factMovedTitle = LocalizedStringResource("places.abusimbel.fact.moved.title", defaultValue: "Moved", comment: "Fact label for Abu Simbel")
        static let factMovedValue = LocalizedStringResource("places.abusimbel.fact.moved.value", defaultValue: "1964–1968, in a UNESCO campaign", comment: "Fact value for Abu Simbel")
    }
    enum Meroe {
        static let name = LocalizedStringResource("places.meroe.name", defaultValue: "Meroë", comment: "Name of Meroë")
        static let subtitle = LocalizedStringResource("places.meroe.subtitle", defaultValue: "Pyramids of the kings of Kush", comment: "Short description under the name of Meroë")
        static let country = LocalizedStringResource("places.meroe.country", defaultValue: "Sudan", comment: "Country where Meroë is")
        static let summary = LocalizedStringResource("places.meroe.summary", defaultValue: "Meroë, near the Nile in Sudan, was the capital of the Kingdom of Kush from about the 6th century BCE to the 4th century CE. Its cemeteries hold some 200 pyramids, smaller and steeper than Egypt's, built for kings, queens and nobles. Meroë was also a major centre of iron making.", comment: "Summary paragraph about Meroë")
        static let imageCredit = LocalizedStringResource("places.meroe.imageCredit", defaultValue: "Photo: valerian.guillot, CC BY 2.0, via Flickr", comment: "Photographer and license of the Meroë photo")
        static let factPyramidsTitle = LocalizedStringResource("places.meroe.fact.pyramids.title", defaultValue: "Pyramids", comment: "Fact label for Meroë")
        static let factPyramidsValue = LocalizedStringResource("places.meroe.fact.pyramids.value", defaultValue: "About 200", comment: "Fact value for Meroë")
        static let factScriptTitle = LocalizedStringResource("places.meroe.fact.script.title", defaultValue: "Script", comment: "Fact label for Meroë")
        static let factScriptValue = LocalizedStringResource("places.meroe.fact.script.value", defaultValue: "Meroitic: readable sounds, mostly unknown words", comment: "Fact value for Meroë")
        static let factHeritageTitle = LocalizedStringResource("places.meroe.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Meroë")
        static let factHeritageValue = LocalizedStringResource("places.meroe.fact.heritage.value", defaultValue: "Island of Meroe, UNESCO 2011", comment: "Fact value for Meroë")
    }
    enum Carthage {
        static let name = LocalizedStringResource("places.carthage.name", defaultValue: "Carthage", comment: "Name of Carthage")
        static let subtitle = LocalizedStringResource("places.carthage.subtitle", defaultValue: "Phoenician city in North Africa", comment: "Short description under the name of Carthage")
        static let country = LocalizedStringResource("places.carthage.country", defaultValue: "Tunisia", comment: "Country where Carthage is")
        static let summary = LocalizedStringResource("places.carthage.summary", defaultValue: "According to tradition, Phoenicians from Tyre founded Carthage in 814 BCE. It became the centre of a sea-trading empire that fought three wars with Rome, and Rome destroyed it in 146 BCE. Rebuilt as a Roman city, it became one of the largest in the western empire, so most visible ruins, such as the Antonine Baths, are Roman.", comment: "Summary paragraph about Carthage")
        static let imageCredit = LocalizedStringResource("places.carthage.imageCredit", defaultValue: "Photo: Silar, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Carthage photo")
        static let factHarbourTitle = LocalizedStringResource("places.carthage.fact.harbour.title", defaultValue: "Military harbour", comment: "Fact label for Carthage")
        static let factHarbourValue = LocalizedStringResource("places.carthage.fact.harbour.value", defaultValue: "A circular port for warships", comment: "Fact value for Carthage")
        static let factHannibalTitle = LocalizedStringResource("places.carthage.fact.hannibal.title", defaultValue: "Hannibal", comment: "Fact label for Carthage")
        static let factHannibalValue = LocalizedStringResource("places.carthage.fact.hannibal.value", defaultValue: "Fought Rome, 218–201 BCE", comment: "Fact value for Carthage")
        static let factHeritageTitle = LocalizedStringResource("places.carthage.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Carthage")
        static let factHeritageValue = LocalizedStringResource("places.carthage.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1979", comment: "Fact value for Carthage")
    }
    enum Aksum {
        static let name = LocalizedStringResource("places.aksum.name", defaultValue: "Aksum", comment: "Name of Aksum")
        static let subtitle = LocalizedStringResource("places.aksum.subtitle", defaultValue: "Capital of the Aksumite kingdom", comment: "Short description under the name of Aksum")
        static let country = LocalizedStringResource("places.aksum.country", defaultValue: "Ethiopia", comment: "Country where Aksum is")
        static let summary = LocalizedStringResource("places.aksum.summary", defaultValue: "Aksum in northern Ethiopia was the capital of a trading kingdom that controlled Red Sea routes from about the 1st to the 7th century CE. Its kings minted their own coins and raised tall granite stelae over royal tombs. Under King Ezana in the 4th century, Aksum became one of the first states to adopt Christianity.", comment: "Summary paragraph about Aksum")
        static let imageCredit = LocalizedStringResource("places.aksum.imageCredit", defaultValue: "Photo: Adam Jones, CC BY-SA 2.0, via Flickr", comment: "Photographer and license of the Aksum photo")
        static let factStelaTitle = LocalizedStringResource("places.aksum.fact.stela.title", defaultValue: "Great Stela", comment: "Fact label for Aksum")
        static let factStelaValue = LocalizedStringResource("places.aksum.fact.stela.value", defaultValue: "About 33 m, probably fell while being raised", comment: "Fact value for Aksum")
        static let factObeliskTitle = LocalizedStringResource("places.aksum.fact.obelisk.title", defaultValue: "Obelisk of Aksum", comment: "Fact label for Aksum")
        static let factObeliskValue = LocalizedStringResource("places.aksum.fact.obelisk.value", defaultValue: "Taken to Rome in 1937, returned in 2005", comment: "Fact value for Aksum")
        static let factHeritageTitle = LocalizedStringResource("places.aksum.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Aksum")
        static let factHeritageValue = LocalizedStringResource("places.aksum.fact.heritage.value", defaultValue: "Inscribed by UNESCO in 1980", comment: "Fact value for Aksum")
    }
    enum RapaNui {
        static let name = LocalizedStringResource("places.rapanui.name", defaultValue: "Rapa Nui", comment: "Name of Rapa Nui")
        static let subtitle = LocalizedStringResource("places.rapanui.subtitle", defaultValue: "The moai of Easter Island", comment: "Short description under the name of Rapa Nui")
        static let country = LocalizedStringResource("places.rapanui.country", defaultValue: "Chile", comment: "Country where Rapa Nui is")
        static let summary = LocalizedStringResource("places.rapanui.summary", defaultValue: "On remote Rapa Nui, Polynesian settlers carved nearly 1,000 statues called moai from volcanic tuff, mostly between about 1250 and 1500 CE. Set on stone platforms called ahu, most face inland, watching over the villages. Ahu Tongariki, restored in the 1990s, holds 15 moai.", comment: "Summary paragraph about Rapa Nui")
        static let imageCredit = LocalizedStringResource("places.rapanui.imageCredit", defaultValue: "Photo: David Berkowitz, CC BY 2.0, via Flickr", comment: "Photographer and license of the Rapa Nui photo")
        static let factMoaiTitle = LocalizedStringResource("places.rapanui.fact.moai.title", defaultValue: "Moai", comment: "Fact label for Rapa Nui")
        static let factMoaiValue = LocalizedStringResource("places.rapanui.fact.moai.value", defaultValue: "Nearly 1,000 known", comment: "Fact value for Rapa Nui")
        static let factQuarryTitle = LocalizedStringResource("places.rapanui.fact.quarry.title", defaultValue: "Quarry", comment: "Fact label for Rapa Nui")
        static let factQuarryValue = LocalizedStringResource("places.rapanui.fact.quarry.value", defaultValue: "Rano Raraku, where hundreds still lie", comment: "Fact value for Rapa Nui")
        static let factStatusTitle = LocalizedStringResource("places.rapanui.fact.status.title", defaultValue: "Territory", comment: "Fact label for Rapa Nui: which country governs the island")
        static let factStatusValue = LocalizedStringResource("places.rapanui.fact.status.value", defaultValue: "Special territory of Chile since 2007; annexed in 1888", comment: "Fact value for Rapa Nui: political status of the island within Chile")
        static let factHeritageTitle = LocalizedStringResource("places.rapanui.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Rapa Nui")
        static let factHeritageValue = LocalizedStringResource("places.rapanui.fact.heritage.value", defaultValue: "Rapa Nui National Park, UNESCO 1995", comment: "Fact value for Rapa Nui")
    }
}
