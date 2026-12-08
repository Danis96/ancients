//
//  PeopleDetailViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

@MainActor
@Observable
final class PeopleDetailViewModel {
    private(set) var state: LoadState<People> = .idle

    let id: People.ID
    /// The place card this sheet was opened from. `nil` hides the Back button.
    let placeID: Place.ID?
    private let placeService: any PlaceService

    init(id: People.ID, placeID: Place.ID?, placeService: any PlaceService) {
        self.id = id
        self.placeID = placeID
        self.placeService = placeService
    }

    func load() async {
        state = .loading
        do {
            state = .loaded(try await placeService.people(id: id))
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(AppError(error))
        }
    }
}
