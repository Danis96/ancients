//
//  L10n+History.swift
//  ancientPlaces
//

import Foundation

/// World-history lines for the timeline's "Meanwhile" panel. Dates live in `HardcodedHistoryEventService`.
extension L10n {
    enum History {
        static let iceAgeEnds = LocalizedStringResource("history.iceAgeEnds", defaultValue: "The last Ice Age ends and the climate warms.", comment: "Meanwhile line, c. 9700 BCE")
        static let farming = LocalizedStringResource("history.farming", defaultValue: "Farming begins in the Fertile Crescent with wheat, barley and lentils.", comment: "Meanwhile line, c. 9000 BCE")
        static let cattle = LocalizedStringResource("history.cattle", defaultValue: "Wild cattle are tamed in the Near East.", comment: "Meanwhile line, c. 8500 BCE")
        static let catalhoyuk = LocalizedStringResource("history.catalhoyuk", defaultValue: "Çatalhöyük, one of the first large towns, is settled in Anatolia.", comment: "Meanwhile line, c. 7400 BCE")
        static let rice = LocalizedStringResource("history.rice", defaultValue: "Rice is farmed in the Yangtze valley of China.", comment: "Meanwhile line, c. 7000 BCE")
        static let doggerland = LocalizedStringResource("history.doggerland", defaultValue: "Rising seas flood Doggerland, and Britain becomes an island.", comment: "Meanwhile line, c. 6500 BCE. Doggerland is the land that once joined Britain to Europe")
        static let farmingEurope = LocalizedStringResource("history.farmingEurope", defaultValue: "Farming spreads from Anatolia into Europe.", comment: "Meanwhile line, c. 6000 BCE")
        static let copper = LocalizedStringResource("history.copper", defaultValue: "People in the Balkans and Iran begin smelting copper.", comment: "Meanwhile line, c. 5000 BCE")
        static let wheel = LocalizedStringResource("history.wheel", defaultValue: "The wheel appears in Mesopotamia and Europe.", comment: "Meanwhile line, c. 3500 BCE")
        static let writing = LocalizedStringResource("history.writing", defaultValue: "Writing appears in Sumer and Egypt.", comment: "Meanwhile line, c. 3200 BCE")
        static let egypt = LocalizedStringResource("history.egypt", defaultValue: "Egypt is united under its first pharaohs.", comment: "Meanwhile line, c. 3100 BCE")
        static let akkad = LocalizedStringResource("history.akkad", defaultValue: "Sargon of Akkad founds one of the first empires.", comment: "Meanwhile line, c. 2334 BCE")
        static let hammurabi = LocalizedStringResource("history.hammurabi", defaultValue: "Hammurabi of Babylon has his laws carved in stone.", comment: "Meanwhile line, c. 1754 BCE")
        static let thera = LocalizedStringResource("history.thera", defaultValue: "The volcano on Thera (Santorini) erupts.", comment: "Meanwhile line, c. 1600 BCE")
        static let tutankhamun = LocalizedStringResource("history.tutankhamun", defaultValue: "Tutankhamun becomes pharaoh of Egypt.", comment: "Meanwhile line, 1332 BCE")
        static let oracleBones = LocalizedStringResource("history.oracleBones", defaultValue: "Shang China writes on oracle bones, the oldest Chinese writing.", comment: "Meanwhile line, c. 1250 BCE")
        static let bronzeCollapse = LocalizedStringResource("history.bronzeCollapse", defaultValue: "Many Bronze Age kingdoms around the Mediterranean collapse.", comment: "Meanwhile line, c. 1200 BCE")
        static let alphabet = LocalizedStringResource("history.alphabet", defaultValue: "The Phoenicians spread an alphabet of 22 letters.", comment: "Meanwhile line, c. 1050 BCE")
        static let olympics = LocalizedStringResource("history.olympics", defaultValue: "The first recorded Olympic Games are held in Greece.", comment: "Meanwhile line, 776 BCE")
        static let rome = LocalizedStringResource("history.rome", defaultValue: "By legend, Rome is founded.", comment: "Meanwhile line, 753 BCE")
        static let confucius = LocalizedStringResource("history.confucius", defaultValue: "Confucius teaches in China.", comment: "Meanwhile line, c. 500 BCE")
        static let parthenon = LocalizedStringResource("history.parthenon", defaultValue: "The Parthenon is dedicated in Athens.", comment: "Meanwhile line, 438 BCE")
        static let qin = LocalizedStringResource("history.qin", defaultValue: "Qin Shi Huang unites China.", comment: "Meanwhile line, 221 BCE")
        static let caesar = LocalizedStringResource("history.caesar", defaultValue: "Julius Caesar is murdered in Rome.", comment: "Meanwhile line, 44 BCE")
        static let pompeii = LocalizedStringResource("history.pompeii", defaultValue: "Vesuvius erupts and buries Pompeii.", comment: "Meanwhile line, 79 CE")
        static let romeFalls = LocalizedStringResource("history.romeFalls", defaultValue: "The Western Roman Empire falls.", comment: "Meanwhile line, 476 CE")
        static let norse = LocalizedStringResource("history.norse", defaultValue: "Norse sailors reach North America.", comment: "Meanwhile line, c. 1000 CE")
        static let blackDeath = LocalizedStringResource("history.blackDeath", defaultValue: "The Black Death reaches Europe.", comment: "Meanwhile line, 1347 CE")
        static let printing = LocalizedStringResource("history.printing", defaultValue: "Gutenberg builds his printing press.", comment: "Meanwhile line, c. 1440 CE")
        static let columbus = LocalizedStringResource("history.columbus", defaultValue: "Columbus crosses the Atlantic to the Americas.", comment: "Meanwhile line, 1492 CE")
        static let moon = LocalizedStringResource("history.moon", defaultValue: "People walk on the Moon for the first time.", comment: "Meanwhile line, 1969 CE")
    }

    enum Period {
        static let neolithic = LocalizedStringResource("period.neolithic", defaultValue: "Neolithic", comment: "Broad period on the map timeline, c. 10,000–3300 BCE (New Stone Age)")
        static let bronzeAge = LocalizedStringResource("period.bronzeAge", defaultValue: "Bronze Age", comment: "Broad period on the map timeline, c. 3300–1200 BCE")
        static let ironAge = LocalizedStringResource("period.ironAge", defaultValue: "Iron Age", comment: "Broad period on the map timeline, c. 1200–500 BCE")
        static let classicalAntiquity = LocalizedStringResource("period.classicalAntiquity", defaultValue: "Classical Antiquity", comment: "Broad period on the map timeline, c. 500 BCE–500 CE (Greece and Rome)")
        static let middleAges = LocalizedStringResource("period.middleAges", defaultValue: "Middle Ages", comment: "Broad period on the map timeline, c. 500–1500 CE")
        static let modern = LocalizedStringResource("period.modern", defaultValue: "Modern Era", comment: "Broad period on the map timeline, 1500 CE to today")
    }
}
