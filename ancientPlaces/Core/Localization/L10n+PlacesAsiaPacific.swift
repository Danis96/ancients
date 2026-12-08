//
//  L10n+PlacesAsiaPacific.swift
//  ancientPlaces
//

// Content for the built-in places in Asia and the Pacific. Hard-coded content is user-facing, so it is localized too.
// Facts checked against UNESCO World Heritage Centre, Britannica and Wikipedia (December 2026).

import Foundation

extension L10n.Places {
    enum Bagan {
        static let name = LocalizedStringResource("places.bagan.name", defaultValue: "Bagan", comment: "Name of Bagan")
        static let subtitle = LocalizedStringResource("places.bagan.subtitle", defaultValue: "Plain of thousands of temples", comment: "Short description under the name of Bagan")
        static let country = LocalizedStringResource("places.bagan.country", defaultValue: "Myanmar", comment: "Country where Bagan is")
        static let summary = LocalizedStringResource("places.bagan.summary", defaultValue: "From 1044 to 1287, Bagan was the capital of the first kingdom to unite the lands that became Myanmar. Its kings and people built thousands of Buddhist temples, stupas and monasteries on the plain beside the Irrawaddy River. More than 2,000 still stand, many repaired after earthquakes such as the one in 2016.", comment: "Summary paragraph about Bagan")
        static let imageCredit = LocalizedStringResource("places.bagan.imageCredit", defaultValue: "Photo: KX Studio, CC BY 2.0, via Wikimedia Commons", comment: "Photographer and license of the Bagan photo")
        static let factKingTitle = LocalizedStringResource("places.bagan.fact.king.title", defaultValue: "Founder", comment: "Fact label for Bagan")
        static let factKingValue = LocalizedStringResource("places.bagan.fact.king.value", defaultValue: "King Anawrahta, from 1044", comment: "Fact value for Bagan")
        static let factTemplesTitle = LocalizedStringResource("places.bagan.fact.temples.title", defaultValue: "Monuments", comment: "Fact label for Bagan")
        static let factTemplesValue = LocalizedStringResource("places.bagan.fact.temples.value", defaultValue: "Over 2,000 still standing", comment: "Fact value for Bagan")
        static let factHeritageTitle = LocalizedStringResource("places.bagan.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Bagan")
        static let factHeritageValue = LocalizedStringResource("places.bagan.fact.heritage.value", defaultValue: "UNESCO 2019", comment: "Fact value for Bagan")
    }
    enum Ellora {
        static let name = LocalizedStringResource("places.ellora.name", defaultValue: "Ellora Caves", comment: "Name of Ellora Caves")
        static let subtitle = LocalizedStringResource("places.ellora.subtitle", defaultValue: "Temples carved into a cliff", comment: "Short description under the name of Ellora Caves")
        static let country = LocalizedStringResource("places.ellora.country", defaultValue: "India", comment: "Country where Ellora Caves is")
        static let summary = LocalizedStringResource("places.ellora.summary", defaultValue: "At Ellora, 34 Buddhist, Hindu and Jain caves were cut side by side into a basalt cliff between about 600 and 1000 CE. The greatest is the Kailasa temple (Cave 16), a whole temple carved from the top down out of a single rock. It is usually credited to the Rashtrakuta king Krishna I in the 8th century.", comment: "Summary paragraph about Ellora Caves")
        static let imageCredit = LocalizedStringResource("places.ellora.imageCredit", defaultValue: "Photo: Shishirdasika, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Ellora Caves photo")
        static let factCavesTitle = LocalizedStringResource("places.ellora.fact.caves.title", defaultValue: "Caves", comment: "Fact label for Ellora Caves")
        static let factCavesValue = LocalizedStringResource("places.ellora.fact.caves.value", defaultValue: "34 Buddhist, Hindu and Jain", comment: "Fact value for Ellora Caves")
        static let factKailasaTitle = LocalizedStringResource("places.ellora.fact.kailasa.title", defaultValue: "Kailasa", comment: "Fact label for Ellora Caves")
        static let factKailasaValue = LocalizedStringResource("places.ellora.fact.kailasa.value", defaultValue: "Up to 200,000 tonnes of rock removed", comment: "Fact value for Ellora Caves")
        static let factHeritageTitle = LocalizedStringResource("places.ellora.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Ellora Caves")
        static let factHeritageValue = LocalizedStringResource("places.ellora.fact.heritage.value", defaultValue: "UNESCO 1983", comment: "Fact value for Ellora Caves")
    }
    enum Mogao {
        static let name = LocalizedStringResource("places.mogao.name", defaultValue: "Mogao Caves", comment: "Name of Mogao Caves")
        static let subtitle = LocalizedStringResource("places.mogao.subtitle", defaultValue: "Buddhist cave shrines on the Silk Road", comment: "Short description under the name of Mogao Caves")
        static let country = LocalizedStringResource("places.mogao.country", defaultValue: "China", comment: "Country where Mogao Caves is")
        static let summary = LocalizedStringResource("places.mogao.summary", defaultValue: "By tradition, a monk named Lezun cut the first cave here, near the oasis of Dunhuang, in 366 CE. Over the next thousand years, monks, merchants and officials paid for hundreds more, painted with Buddhist murals. In 1900 a monk found a sealed Library Cave with tens of thousands of manuscripts, among them the Diamond Sutra of 868, the oldest dated printed book.", comment: "Summary paragraph about Mogao Caves")
        static let imageCredit = LocalizedStringResource("places.mogao.imageCredit", defaultValue: "Photo: Zhangzhugang, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Mogao Caves photo")
        static let factLibraryTitle = LocalizedStringResource("places.mogao.fact.library.title", defaultValue: "Library Cave", comment: "Fact label for Mogao Caves")
        static let factLibraryValue = LocalizedStringResource("places.mogao.fact.library.value", defaultValue: "Sealed around 1000 CE, found in 1900", comment: "Fact value for Mogao Caves")
        static let factSutraTitle = LocalizedStringResource("places.mogao.fact.sutra.title", defaultValue: "Diamond Sutra", comment: "Fact label for Mogao Caves")
        static let factSutraValue = LocalizedStringResource("places.mogao.fact.sutra.value", defaultValue: "Printed in 868 CE", comment: "Fact value for Mogao Caves")
        static let factHeritageTitle = LocalizedStringResource("places.mogao.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Mogao Caves")
        static let factHeritageValue = LocalizedStringResource("places.mogao.fact.heritage.value", defaultValue: "UNESCO 1987", comment: "Fact value for Mogao Caves")
    }
    enum Seokguram {
        static let name = LocalizedStringResource("places.seokguram.name", defaultValue: "Seokguram Grotto", comment: "Name of Seokguram Grotto")
        static let subtitle = LocalizedStringResource("places.seokguram.subtitle", defaultValue: "Granite Buddha shrine of Silla", comment: "Short description under the name of Seokguram Grotto")
        static let country = LocalizedStringResource("places.seokguram.country", defaultValue: "South Korea", comment: "Country where Seokguram Grotto is")
        static let summary = LocalizedStringResource("places.seokguram.summary", defaultValue: "Seokguram is an artificial cave temple built of granite blocks on Mount Toham, above Gyeongju, the capital of the Silla kingdom. Chief minister Kim Dae-seong began it together with the nearby Bulguksa temple, and it was finished in 774. Inside, a seated Buddha about 3.5 m tall looks east toward the sea.", comment: "Summary paragraph about Seokguram Grotto")
        static let imageCredit = LocalizedStringResource("places.seokguram.imageCredit", defaultValue: "Photo: Bernard Gagnon, CC0, via Wikimedia Commons", comment: "Photographer and license of the Seokguram Grotto photo")
        static let factBuddhaTitle = LocalizedStringResource("places.seokguram.fact.buddha.title", defaultValue: "Buddha", comment: "Fact label for Seokguram Grotto")
        static let factBuddhaValue = LocalizedStringResource("places.seokguram.fact.buddha.value", defaultValue: "Seated, about 3.5 m tall", comment: "Fact value for Seokguram Grotto")
        static let factFinishedTitle = LocalizedStringResource("places.seokguram.fact.finished.title", defaultValue: "Finished", comment: "Fact label for Seokguram Grotto")
        static let factFinishedValue = LocalizedStringResource("places.seokguram.fact.finished.value", defaultValue: "774 CE", comment: "Fact value for Seokguram Grotto")
        static let factHeritageTitle = LocalizedStringResource("places.seokguram.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Seokguram Grotto")
        static let factHeritageValue = LocalizedStringResource("places.seokguram.fact.heritage.value", defaultValue: "With Bulguksa, UNESCO 1995", comment: "Fact value for Seokguram Grotto")
    }
    enum MySon {
        static let name = LocalizedStringResource("places.myson.name", defaultValue: "Mỹ Sơn", comment: "Name of Mỹ Sơn")
        static let subtitle = LocalizedStringResource("places.myson.subtitle", defaultValue: "Temple valley of the Champa kings", comment: "Short description under the name of Mỹ Sơn")
        static let country = LocalizedStringResource("places.myson.country", defaultValue: "Vietnam", comment: "Country where Mỹ Sơn is")
        static let summary = LocalizedStringResource("places.myson.summary", defaultValue: "In a jungle valley in central Vietnam, kings of Champa built brick temples to the Hindu god Shiva from the 4th to the 13th century. Cham builders fitted fired bricks so tightly that how they bound them is still debated. American bombing in August 1969 destroyed many of the towers.", comment: "Summary paragraph about Mỹ Sơn")
        static let imageCredit = LocalizedStringResource("places.myson.imageCredit", defaultValue: "Photo: Philip Nalangan, CC BY 4.0, via Wikimedia Commons", comment: "Photographer and license of the Mỹ Sơn photo")
        static let factTemplesTitle = LocalizedStringResource("places.myson.fact.temples.title", defaultValue: "Temples", comment: "Fact label for Mỹ Sơn")
        static let factTemplesValue = LocalizedStringResource("places.myson.fact.temples.value", defaultValue: "Over 70 originally", comment: "Fact value for Mỹ Sơn")
        static let factWarTitle = LocalizedStringResource("places.myson.fact.war.title", defaultValue: "War", comment: "Fact label for Mỹ Sơn")
        static let factWarValue = LocalizedStringResource("places.myson.fact.war.value", defaultValue: "Heavily bombed in 1969", comment: "Fact value for Mỹ Sơn")
        static let factHeritageTitle = LocalizedStringResource("places.myson.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Mỹ Sơn")
        static let factHeritageValue = LocalizedStringResource("places.myson.fact.heritage.value", defaultValue: "UNESCO 1999", comment: "Fact value for Mỹ Sơn")
    }
    enum NanMadol {
        static let name = LocalizedStringResource("places.nanmadol.name", defaultValue: "Nan Madol", comment: "Name of Nan Madol")
        static let subtitle = LocalizedStringResource("places.nanmadol.subtitle", defaultValue: "City of basalt islets", comment: "Short description under the name of Nan Madol")
        static let country = LocalizedStringResource("places.nanmadol.country", defaultValue: "Micronesia", comment: "Country where Nan Madol is")
        static let summary = LocalizedStringResource("places.nanmadol.summary", defaultValue: "Off the coast of Pohnpei, the Saudeleur dynasty built a ceremonial centre of nearly a hundred artificial islets on a coral reef, walled with long basalt columns stacked like logs. Building with these huge stones began around 1180–1200 CE. The Saudeleur ruled the whole island until about 1628.", comment: "Summary paragraph about Nan Madol")
        static let imageCredit = LocalizedStringResource("places.nanmadol.imageCredit", defaultValue: "Photo: Patrick Nunn, CC BY-SA 4.0, via Wikimedia Commons", comment: "Photographer and license of the Nan Madol photo")
        static let factIsletsTitle = LocalizedStringResource("places.nanmadol.fact.islets.title", defaultValue: "Islets", comment: "Fact label for Nan Madol")
        static let factIsletsValue = LocalizedStringResource("places.nanmadol.fact.islets.value", defaultValue: "Nearly 100, built on a coral reef", comment: "Fact value for Nan Madol")
        static let factStoneTitle = LocalizedStringResource("places.nanmadol.fact.stone.title", defaultValue: "Stone", comment: "Fact label for Nan Madol")
        static let factStoneValue = LocalizedStringResource("places.nanmadol.fact.stone.value", defaultValue: "Basalt columns, some of several tonnes", comment: "Fact value for Nan Madol")
        static let factHeritageTitle = LocalizedStringResource("places.nanmadol.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Nan Madol")
        static let factHeritageValue = LocalizedStringResource("places.nanmadol.fact.heritage.value", defaultValue: "UNESCO 2016", comment: "Fact value for Nan Madol")
    }
    enum BudjBim {
        static let name = LocalizedStringResource("places.budjbim.name", defaultValue: "Budj Bim", comment: "Name of Budj Bim")
        static let subtitle = LocalizedStringResource("places.budjbim.subtitle", defaultValue: "Eel traps of the Gunditjmara", comment: "Short description under the name of Budj Bim")
        static let country = LocalizedStringResource("places.budjbim.country", defaultValue: "Australia", comment: "Country where Budj Bim is")
        static let summary = LocalizedStringResource("places.budjbim.summary", defaultValue: "Around the Budj Bim volcano in Victoria, the Gunditjmara people built channels, weirs and ponds in the lava flows to trap, keep and harvest short-finned eels, called kooyang. Parts of the system are about 6,600 years old, making it one of the oldest aquaculture systems in the world. In 2019 it became the first Australian site listed by UNESCO for its Aboriginal culture alone.", comment: "Summary paragraph about Budj Bim")
        static let imageCredit = LocalizedStringResource("places.budjbim.imageCredit", defaultValue: "Photo: Dhx1, CC0, via Wikimedia Commons", comment: "Photographer and license of the Budj Bim photo")
        static let factAgeTitle = LocalizedStringResource("places.budjbim.fact.age.title", defaultValue: "Age", comment: "Fact label for Budj Bim")
        static let factAgeValue = LocalizedStringResource("places.budjbim.fact.age.value", defaultValue: "About 6,600 years", comment: "Fact value for Budj Bim")
        static let factEelTitle = LocalizedStringResource("places.budjbim.fact.eel.title", defaultValue: "Catch", comment: "Fact label for Budj Bim")
        static let factEelValue = LocalizedStringResource("places.budjbim.fact.eel.value", defaultValue: "Short-finned eel (kooyang)", comment: "Fact value for Budj Bim")
        static let factHeritageTitle = LocalizedStringResource("places.budjbim.fact.heritage.title", defaultValue: "World Heritage", comment: "Fact label for Budj Bim")
        static let factHeritageValue = LocalizedStringResource("places.budjbim.fact.heritage.value", defaultValue: "UNESCO 2019", comment: "Fact value for Budj Bim")
    }
}
