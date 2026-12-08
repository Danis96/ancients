//
//  PinLifecycleTests.swift
//  ancientPlacesTests
//

import Testing
@testable import ancientPlaces

/// Peak and rediscovery phases, and the Life Story strings.
struct PinLifecycleTests {
    private let scale = DeepTimeScale(currentYear: 2026)

    private func phase(at year: Int?) -> PinPhase {
        scale.phase(builtYear: -1_900, abandonedYear: -1_375, peakYears: -1_700 ... -1_450, rediscoveredYear: 1_900, at: year)
    }

    @Test func fullLifeStory() {
        #expect(phase(at: -2_100) == .future(yearsUntil: 200))
        #expect(phase(at: -1_850) == .beingBuilt)
        #expect(phase(at: -1_750) == .standing(age: 150))
        #expect(phase(at: -1_700) == .peak(age: 200))
        #expect(phase(at: -1_500) == .peak(age: 400))
        #expect(phase(at: -1_400) == .standing(age: 500))
        #expect(phase(at: -1_000) == .abandoned(yearsAgo: 380))
        #expect(phase(at: 1_899) == .abandoned(yearsAgo: 3_300))
        #expect(phase(at: 1_900) == .rediscovered(year: 1_900))
        #expect(phase(at: 2_000) == .rediscovered(year: 1_900))
    }

    @Test func todayAlwaysStands() {
        #expect(phase(at: nil) == .standing(age: 3_900))
    }

    @Test func noRediscoveryStaysAbandoned() {
        #expect(scale.phase(builtYear: -2_500, abandonedYear: -1_800, at: 2_000) == .abandoned(yearsAgo: 3_800))
    }

    @Test func peakAndRediscoveredStanding() {
        #expect(PinPhase.peak(age: 10).isStanding)
        #expect(!PinPhase.rediscovered(year: 1_911).isStanding)
    }

    @Test func phaseOfPlaceUsesItsLifeStory() {
        #expect(scale.phase(of: HardcodedPlaceService.knossos, at: -1_500) == .peak(age: 400))
        #expect(scale.phase(of: HardcodedPlaceService.machupicchu, at: 2_000) == .rediscovered(year: 1_911))
        #expect(scale.phase(of: HardcodedPlaceService.stonehenge, at: 2_000) == .standing(age: 5_000))
    }

    @Test func lifeDataIsConsistent() {
        for place in HardcodedPlaceService.places {
            if let peak = place.peakYears {
                #expect(peak.lowerBound >= place.builtYear, "\(place.id) peaks before it was built")
                if let abandoned = place.abandonedYear {
                    #expect(peak.upperBound <= abandoned, "\(place.id) peaks after it was abandoned")
                }
            }
            if let rediscovered = place.rediscoveredYear {
                #expect(place.abandonedYear != nil, "\(place.id) is rediscovered but never abandoned")
                #expect(rediscovered > (place.abandonedYear ?? .max), "\(place.id) rediscovered before abandoned")
            }
        }
    }

    @Test func yearRangeStrings() {
        #expect(String(localized: L10n.Life.yearRange(-2_500 ... -1_600)) == "c. 2500–1600 BCE")
        #expect(String(localized: L10n.Life.yearRange(-100 ... 550)) == "c. 100 BCE – 550 CE")
        #expect(String(localized: L10n.Life.yearRange(350 ... 550)) == "c. 350–550 CE")
        #expect(String(localized: L10n.PinLife.rediscovered(1_911)) == "rediscovered 1911")
    }
}
