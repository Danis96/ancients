//
//  NavigationState.swift
//  ancientPlaces
//

import Observation

@MainActor
@Observable
final class NavigationState {
    var path: [Route] = []
}
