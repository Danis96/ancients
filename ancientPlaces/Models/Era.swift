//
//  Era.swift
//  ancientPlaces
//

import Foundation

enum Era: String, CaseIterable, Hashable, Sendable {
    case mesolithic
    case prePotteryNeolithic
    case neolithic
    case bronzeAge
    case oldKingdom
    case ironAge
    case classicalAntiquity
    // The Americas use their own regional periods.
    case lateArchaic
    case formative
    case classic
    case postclassic
    case pueblo
    case mississippian
    case inca
    /// c. 500–1500 CE, used for sites outside the Americas (Angkor, Borobudur, Rapa Nui).
    case medieval
    /// Aboriginal Australia over the last ~6,600 years (Budj Bim). Not divided into Old World periods.
    case aboriginalAustralia

    var title: LocalizedStringResource {
        switch self {
        case .mesolithic: L10n.Era.mesolithic
        case .prePotteryNeolithic: L10n.Era.prePotteryNeolithic
        case .neolithic: L10n.Era.neolithic
        case .bronzeAge: L10n.Era.bronzeAge
        case .oldKingdom: L10n.Era.oldKingdom
        case .ironAge: L10n.Era.ironAge
        case .classicalAntiquity: L10n.Era.classicalAntiquity
        case .lateArchaic: L10n.Era.lateArchaic
        case .formative: L10n.Era.formative
        case .classic: L10n.Era.classic
        case .postclassic: L10n.Era.postclassic
        case .pueblo: L10n.Era.pueblo
        case .mississippian: L10n.Era.mississippian
        case .inca: L10n.Era.inca
        case .medieval: L10n.Era.medieval
        case .aboriginalAustralia: L10n.Era.aboriginalAustralia
        }
    }

    /// Approximate span, as signed years (BCE negative), for the era band on the ruler.
    var yearRange: ClosedRange<Int> {
        switch self {
        case .mesolithic: -10_000 ... -5_000
        case .prePotteryNeolithic: -10_000 ... -6_500
        case .neolithic: -4_000 ... -2_500
        case .bronzeAge: -3_300 ... -1_200
        case .oldKingdom: -2_686 ... -2_181
        case .ironAge: -1_200 ... -550
        case .classicalAntiquity: -800 ... 500
        case .lateArchaic: -3_000 ... -1_000
        case .formative: -2_000 ... 250
        case .classic: 250 ... 900
        case .postclassic: 900 ... 1_521
        case .pueblo: 750 ... 1_300
        case .mississippian: 800 ... 1_600
        case .inca: 1_400 ... 1_533
        case .medieval: 500 ... 1_500
        case .aboriginalAustralia: -6_600 ... 1_788
        }
    }
}
