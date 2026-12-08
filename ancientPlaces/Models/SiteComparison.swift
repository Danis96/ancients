//
//  SiteComparison.swift
//  ancientPlaces
//

import Foundation

/// Two sites side by side in time: which is older, what the older one was when the younger was built,
/// and whether they ever stood together. All year counts are rounded for display.
struct SiteComparison: Equatable, Sendable {
    /// The older site at the moment the younger one was built.
    enum AtYoungerBuild: Equatable, Sendable {
        /// Built within about a century of each other.
        case sameTime
        case standing(age: Int)
        case abandoned(yearsAgo: Int)
    }

    /// How the two lifespans overlap (a site with no `abandonedYear` lives until today).
    enum Overlap: Equatable, Sendable {
        case together(years: Int, stillStanding: Bool)
        /// The older site was abandoned before the younger was built.
        case never(gapYears: Int)
    }

    let older: Place
    let younger: Place
    let yearsApart: Int
    let atYoungerBuild: AtYoungerBuild
    let overlap: Overlap

    /// Order of `first` and `second` does not matter; on a tie `first` counts as older.
    init(_ first: Place, _ second: Place, currentYear: Int) {
        let (older, younger) = first.builtYear <= second.builtYear ? (first, second) : (second, first)
        self.older = older
        self.younger = younger

        let apart = DeepTimeScale.yearsBetween(older.builtYear, younger.builtYear)
        yearsApart = DeepTimeScale.rounded(apart)

        if apart <= DeepTimeScale.constructionWindow {
            atYoungerBuild = .sameTime
        } else if let abandoned = older.abandonedYear, abandoned < younger.builtYear {
            atYoungerBuild = .abandoned(yearsAgo: DeepTimeScale.rounded(DeepTimeScale.yearsBetween(abandoned, younger.builtYear)))
        } else {
            atYoungerBuild = .standing(age: yearsApart)
        }

        let olderEnd = older.abandonedYear ?? currentYear
        let youngerEnd = younger.abandonedYear ?? currentYear
        let shared = DeepTimeScale.yearsBetween(younger.builtYear, min(olderEnd, youngerEnd))
        if shared > 0 {
            overlap = .together(
                years: DeepTimeScale.rounded(shared),
                stillStanding: older.abandonedYear == nil && younger.abandonedYear == nil
            )
        } else {
            overlap = .never(gapYears: DeepTimeScale.rounded(-shared))
        }
    }
}
