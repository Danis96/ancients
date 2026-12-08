//
//  ReligionDetailViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

@MainActor
@Observable
final class ReligionDetailViewModel {
    private(set) var state: LoadState<Religion> = .idle
    /// Places linked to this religion. Empty if they could not be loaded.
    private(set) var sacredPlaces: [Place] = []
    /// Index of the photo shown in the gallery.
    var selectedImageIndex = 0

    let id: Religion.ID
    /// The people sheet this sheet was opened from. `nil` hides the Back button.
    let peopleID: People.ID?
    /// The place the people sheet came from, kept so Back can return all the way.
    let placeID: Place.ID?
    private let placeService: any PlaceService

    init(id: Religion.ID, peopleID: People.ID?, placeID: Place.ID?, placeService: any PlaceService) {
        self.id = id
        self.peopleID = peopleID
        self.placeID = placeID
        self.placeService = placeService
    }

    func load() async {
        state = .loading
        do {
            let religion = try await placeService.religion(id: id)
            // Secondary: the sheet still shows without its places.
            sacredPlaces = await places(ids: religion.sacredPlaceIds)
            try Task.checkCancellation()
            selectedImageIndex = 0
            state = .loaded(religion)
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(AppError(error))
        }
    }

    // MARK: Derived

    /// Sheet to return to, or `nil` when opened without a people sheet.
    var backDestination: SheetDestination? {
        guard let peopleID else { return nil }
        return .peopleDetail(id: peopleID, placeID: placeID)
    }

    /// Caption and credit follow the photo in view. `nil` for an empty gallery.
    func selectedImage(of religion: Religion) -> ReligionImage? {
        guard religion.gallery.indices.contains(selectedImageIndex) else { return religion.gallery.first }
        return religion.gallery[selectedImageIndex]
    }

    /// Skips unknown ids instead of failing the whole list.
    private func places(ids: [Place.ID]) async -> [Place] {
        var result: [Place] = []
        for id in ids {
            if let place = try? await placeService.place(id: id) {
                result.append(place)
            }
        }
        return result
    }
}
