//
//  PinClustererTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

struct PinClustererTests {
    private let giza = HardcodedPlaceService.giza
    private let djoser = HardcodedPlaceService.djoser
    private let stonehenge = HardcodedPlaceService.stonehenge

    @Test func nearbyPlacesMergeWhenZoomedOut() {
        let pins = PinClusterer.pins(for: [giza, djoser, stonehenge], longitudeSpan: 64)

        #expect(pins == [.cluster(PinCluster(places: [giza, djoser])), .place(stonehenge)])
    }

    @Test func nearbyPlacesSeparateWhenZoomedIn() {
        let pins = PinClusterer.pins(for: [giza, djoser], longitudeSpan: 0.2)

        #expect(pins == [.place(giza), .place(djoser)])
    }

    @Test func selectedPlaceIsNeverClustered() {
        let pins = PinClusterer.pins(for: [giza, djoser], longitudeSpan: 64, keepingApart: giza.id)

        #expect(pins == [.place(giza), .place(djoser)])
    }

    @Test func everyPlaceAppearsOnce() {
        let places = HardcodedPlaceService.places

        for span in [0.1, 5, 30, 64, 180, 360] {
            let pins = PinClusterer.pins(for: places, longitudeSpan: span)
            let ids = pins.flatMap { pin -> [Place.ID] in
                switch pin {
                case .place(let place): [place.id]
                case .cluster(let cluster): cluster.places.map(\.id)
                }
            }
            #expect(ids.sorted() == places.map(\.id).sorted())
        }
    }

    @Test func clustersHaveAtLeastTwoPlaces() {
        for pin in PinClusterer.pins(for: HardcodedPlaceService.places, longitudeSpan: 360) {
            if case .cluster(let cluster) = pin { #expect(cluster.places.count >= 2) }
        }
    }

    @Test func clusterCenterIsTheAverage() {
        let cluster = PinCluster(places: [giza, djoser])

        #expect(abs(cluster.coordinate.latitude - (giza.latitude + djoser.latitude) / 2) < 0.000_001)
        #expect(abs(cluster.coordinate.longitude - (giza.longitude + djoser.longitude) / 2) < 0.000_001)
    }

    @Test func zeroSpanDoesNotCrash() {
        #expect(PinClusterer.pins(for: [giza, djoser], longitudeSpan: 0).count == 2)
    }
}
