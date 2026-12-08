//
//  SiteComparisonViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

/// "Compare Sites": pick two sites and read which is older and whether they ever stood together.
@MainActor
@Observable
final class SiteComparisonViewModel {
    enum Slot: Sendable {
        case first, second
    }

    private(set) var state: LoadState<[Place]> = .idle
    private(set) var firstID: Place.ID?
    private(set) var secondID: Place.ID?

    let scale: DeepTimeScale
    private let placeService: any PlaceService

    init(firstID: Place.ID?, secondID: Place.ID?, scale: DeepTimeScale, placeService: any PlaceService) {
        self.firstID = firstID
        self.secondID = secondID == firstID ? nil : secondID
        self.scale = scale
        self.placeService = placeService
    }

    func load() async {
        if case .loaded = state { return }
        state = .loading
        do {
            state = .loaded(try await placeService.fetchPlaces())
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(AppError(error))
        }
    }

    /// Every site, oldest first, for the pickers.
    var places: [Place] {
        guard case .loaded(let places) = state else { return [] }
        return places.sorted { $0.builtYear < $1.builtYear }
    }

    var first: Place? { place(firstID) }
    var second: Place? { place(secondID) }

    func id(_ slot: Slot) -> Place.ID? {
        switch slot {
        case .first: firstID
        case .second: secondID
        }
    }

    /// Picking the site already in the other slot swaps the two.
    func choose(_ id: Place.ID, for slot: Slot) {
        switch slot {
        case .first:
            if id == secondID { secondID = firstID }
            firstID = id
        case .second:
            if id == firstID { firstID = secondID }
            secondID = id
        }
    }

    func swap() {
        (firstID, secondID) = (secondID, firstID)
    }

    // MARK: Result

    var comparison: SiteComparison? {
        guard let first, let second, first != second else { return nil }
        return SiteComparison(first, second, currentYear: scale.currentYear)
    }

    /// "Göbekli Tepe is 6,500 years older than Stonehenge."
    var headline: LocalizedStringResource? {
        guard let comparison else { return nil }
        let older = String(localized: comparison.older.name)
        let younger = String(localized: comparison.younger.name)
        if comparison.atYoungerBuild == .sameTime {
            return L10n.SiteCompare.sameTime(older, younger)
        }
        return L10n.SiteCompare.older(older, younger, years: comparison.yearsApart)
    }

    /// What the older site was when the younger was built, then how their lifespans overlap.
    var details: [LocalizedStringResource] {
        guard let comparison else { return [] }
        let older = String(localized: comparison.older.name)
        let younger = String(localized: comparison.younger.name)
        var lines: [LocalizedStringResource] = []
        switch comparison.atYoungerBuild {
        case .sameTime:
            break
        case .standing(let age):
            lines.append(L10n.SiteCompare.atBuildStanding(younger: younger, older: older, age: age))
        case .abandoned(let years):
            lines.append(L10n.SiteCompare.atBuildAbandoned(younger: younger, older: older, years: years))
        }
        switch comparison.overlap {
        case .together(let years, let stillStanding):
            lines.append(stillStanding ? L10n.SiteCompare.stillTogether(years) : L10n.SiteCompare.together(years))
        case .never(let gap):
            lines.append(L10n.SiteCompare.never(gap))
        }
        return lines
    }

    private func place(_ id: Place.ID?) -> Place? {
        guard let id else { return nil }
        return places.first { $0.id == id }
    }
}
