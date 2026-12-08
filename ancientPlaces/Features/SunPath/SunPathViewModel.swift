//
//  SunPathViewModel.swift
//  ancientPlaces
//

import Foundation
import Observation

/// Sun Path: where the sun rose, moved and set at one site, for a chosen season and year.
@MainActor
@Observable
final class SunPathViewModel {
    /// Seconds "Play Day" takes from just before sunrise to just after sunset.
    static let playDuration: Double = 8
    /// Releasing a drag this close (in hours) to a sightline moment snaps the sun onto it.
    static let snapWindow: Double = 10.0 / 60
    /// Pause at the sightline moment while playing.
    static let holdDuration: TimeInterval = 0.6
    /// Below this angle the readout says "right on the axis".
    static let onAxisTolerance = 0.25
    /// Longest step a single frame may take, so coming back from the background doesn't skip the day.
    private static let maxFrameStep: TimeInterval = 0.1

    private(set) var state: LoadState<Place> = .idle
    var year: Int = 2000 {
        didSet { if year != oldValue { rebuildDay() } }
    }
    var event: SolarEvent = .juneSolstice {
        didSet { if event != oldValue { rebuildDay() } }
    }
    /// Shows today's sky next to the chosen year's: ghost rays on the map, a second marker on the horizon.
    var comparesToday = false
    /// Local solar time in hours, 0...24.
    private(set) var solarTime: Double = 12
    private(set) var isPlaying = false
    /// Goes up each time the sun reaches a sightline. Drives the haptic and the VoiceOver announcement.
    private(set) var alignmentHits = 0
    /// Cached for the current year, season and site. Not rebuilt while the time changes.
    private(set) var day: SolarDay?
    private(set) var obliquity = Obliquity.at(year: 2000)

    let placeID: Place.ID
    let currentYear: Int
    /// Today's tilt. Fixed for the screen's lifetime.
    let todayObliquity: Obliquity.Value
    private let initialYear: Int?
    private let placeService: any PlaceService

    @ObservationIgnored private var lastTick: Date?
    @ObservationIgnored private var holdUntil: Date?
    @ObservationIgnored private var isScrubbing = false
    @ObservationIgnored private var hitDuringScrub = false

    /// - Parameter initialYear: the timeline's year, if one is selected. Otherwise the site's build year is used.
    init(placeID: Place.ID, initialYear: Int?, currentYear: Int, placeService: any PlaceService) {
        self.placeID = placeID
        self.initialYear = initialYear
        self.currentYear = currentYear
        self.placeService = placeService
        todayObliquity = Obliquity.at(year: currentYear)
    }

    func load() async {
        state = .loading
        do {
            let place = try await placeService.place(id: placeID)
            state = .loaded(place)
            event = place.solarAlignments.first?.event ?? .juneSolstice
            year = min(max(initialYear ?? place.builtYear, yearRange.lowerBound), yearRange.upperBound)
            rebuildDay()
            solarTime = initialSolarTime(for: place)
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(AppError(error))
        }
    }

    // MARK: Derived

    var place: Place? {
        guard case .loaded(let place) = state else { return nil }
        return place
    }

    var yearRange: ClosedRange<Int> { DeepTimeScale.start ... currentYear }

    var declination: Double {
        SolarCalculator.declination(solarLongitude: event.solarLongitude, obliquity: obliquity.degrees)
    }

    var sun: SunPosition? { day?.position(at: solarTime) }

    /// Declination for the selected season in today's sky.
    var todayDeclination: Double {
        SolarCalculator.declination(solarLongitude: event.solarLongitude, obliquity: todayObliquity.degrees)
    }

    /// Comparing with today only means something for a past year.
    var canCompare: Bool { year != currentYear }

    var isComparing: Bool { comparesToday && canCompare }

    /// What the horizon card zooms in on: the season's sightline, or plain sunrise without one.
    /// `nil` when the sun doesn't rise (or set) at that altitude.
    var horizonFocus: HorizonFocus? {
        guard let place else { return nil }
        let alignment = activeAlignments.first
        let isRising = alignment?.isRising ?? true
        let altitude = alignment?.sightAltitude ?? SolarCalculator.standardHorizon
        guard
            let then = SolarDay.moment(latitude: place.latitude, declination: declination, altitude: altitude, isRising: isRising),
            let today = SolarDay.moment(latitude: place.latitude, declination: todayDeclination, altitude: altitude, isRising: isRising)
        else { return nil }
        return HorizonFocus(isRising: isRising, axis: alignment?.axisAzimuth, then: then.azimuth, today: today.azimuth)
    }

    /// Sightlines that work in the selected season.
    var activeAlignments: [SolarAlignment] {
        place?.solarAlignments.filter { $0.event == event } ?? []
    }

    /// A sightline of another season, to offer when the current season has none.
    var alignmentElsewhere: SolarAlignment? {
        guard activeAlignments.isEmpty else { return nil }
        return place?.solarAlignments.first
    }

    /// When and where the sun stands at the sightline's altitude today.
    func sightMoment(for alignment: SolarAlignment) -> SolarDay.Moment? {
        guard let place else { return nil }
        return SolarDay.moment(
            latitude: place.latitude,
            declination: declination,
            altitude: alignment.sightAltitude,
            isRising: alignment.isRising
        )
    }

    /// Signed degrees from the axis to the sun at the sightline moment. Positive: the sun is clockwise of the axis.
    func axisOffset(for alignment: SolarAlignment) -> Double? {
        sightMoment(for: alignment).map { AngleMath.signedDifference(from: alignment.axisAzimuth, to: $0.azimuth) }
    }

    /// Solar times when the sun reaches a sightline today.
    var alignmentTimes: [Double] {
        activeAlignments.compactMap { sightMoment(for: $0)?.solarTime }
    }

    /// From half an hour before sunrise to half an hour after sunset; the whole day at the poles.
    var playRange: ClosedRange<Double> {
        guard let day, let sunrise = day.sunrise, let sunset = day.sunset else { return 0 ... 24 }
        return max(sunrise.solarTime - 0.5, 0) ... min(sunset.solarTime + 0.5, 24)
    }

    // MARK: Actions

    func showBuiltYear() {
        guard let place else { return }
        year = min(max(place.builtYear, yearRange.lowerBound), yearRange.upperBound)
    }

    /// Switches to the season the monument is aligned with and puts the sun on the sightline.
    func showAlignedSeason() {
        guard let alignment = alignmentElsewhere else { return }
        event = alignment.event
        if let moment = sightMoment(for: alignment) { solarTime = moment.solarTime }
    }

    /// Follows the finger. Fires the alignment haptic when the sun passes a sightline.
    func scrub(to time: Double) {
        pause()
        if !isScrubbing {
            isScrubbing = true
            hitDuringScrub = false
        }
        let new = min(max(time, 0), 24)
        if passesSightline(from: solarTime, to: new) {
            alignmentHits += 1
            hitDuringScrub = true
        }
        solarTime = new
    }

    /// Snaps onto a sightline released close to it. Call inside `withAnimation` for the snap motion.
    func endScrub() {
        isScrubbing = false
        guard let nearest = alignmentTimes.min(by: { abs($0 - solarTime) < abs($1 - solarTime) }),
              abs(nearest - solarTime) <= Self.snapWindow,
              nearest != solarTime
        else { return }
        solarTime = nearest
        if !hitDuringScrub { alignmentHits += 1 }
    }

    /// VoiceOver adjustable action and keyboard steps.
    func step(byHours hours: Double) {
        pause()
        let new = min(max(solarTime + hours, 0), 24)
        if passesSightline(from: solarTime, to: new) { alignmentHits += 1 }
        solarTime = new
    }

    func togglePlay() {
        if isPlaying {
            pause()
            return
        }
        let range = playRange
        if solarTime >= range.upperBound - 0.01 || solarTime < range.lowerBound {
            solarTime = range.lowerBound
        }
        isPlaying = true
        lastTick = nil
        holdUntil = nil
    }

    /// One display frame while playing. Pauses briefly on a sightline and stops after sunset.
    func tick(at date: Date) {
        guard isPlaying else { return }
        guard let last = lastTick else {
            lastTick = date
            return
        }
        lastTick = date
        if let holdUntil {
            guard date >= holdUntil else { return }
            self.holdUntil = nil
            return
        }

        let range = playRange
        let rate = (range.upperBound - range.lowerBound) / Self.playDuration
        let elapsed = min(max(date.timeIntervalSince(last), 0), Self.maxFrameStep)
        let new = solarTime + elapsed * rate

        if let moment = alignmentTimes.filter({ solarTime < $0 && $0 <= new }).min() {
            solarTime = moment
            alignmentHits += 1
            holdUntil = date.addingTimeInterval(Self.holdDuration)
        } else if new >= range.upperBound {
            solarTime = range.upperBound
            pause()
        } else {
            solarTime = new
        }
    }

    // MARK: Private

    private func pause() {
        isPlaying = false
        lastTick = nil
        holdUntil = nil
    }

    /// Reaching or crossing a sightline counts; moving off one the sun is already on does not.
    private func passesSightline(from old: Double, to new: Double) -> Bool {
        let lower = min(old, new)
        let upper = max(old, new)
        return alignmentTimes.contains { $0 != old && lower <= $0 && $0 <= upper }
    }

    /// Sun on the sightline if there is one, else mid-morning.
    private func initialSolarTime(for place: Place) -> Double {
        if let alignment = activeAlignments.first, let moment = sightMoment(for: alignment) {
            return moment.solarTime
        }
        if let sunrise = day?.sunrise { return min(sunrise.solarTime + 1.5, 12) }
        return 12
    }

    private func rebuildDay() {
        guard let place else { return }
        obliquity = Obliquity.at(year: year)
        let alignments = activeAlignments
        day = SolarDay(
            latitude: place.latitude,
            declination: declination,
            riseAltitude: alignments.first(where: \.isRising)?.sightAltitude ?? SolarCalculator.standardHorizon,
            setAltitude: alignments.first(where: { !$0.isRising })?.sightAltitude ?? SolarCalculator.standardHorizon
        )
    }
}

/// Bearings the horizon card compares: the monument's axis, the sun in the chosen year, the sun today.
struct HorizonFocus: Equatable, Sendable {
    let isRising: Bool
    let axis: Double?
    let then: Double
    let today: Double

    /// Signed degrees from then to today. Positive: today is clockwise of then.
    var shift: Double { AngleMath.signedDifference(from: then, to: today) }

    /// `true` when today's sun sits closer to north along the horizon than it did then.
    var movedNorth: Bool {
        abs(AngleMath.signedDifference(from: 0, to: today)) < abs(AngleMath.signedDifference(from: 0, to: then))
    }

    var thenOffset: Double? { axis.map { AngleMath.signedDifference(from: $0, to: then) } }
    var todayOffset: Double? { axis.map { AngleMath.signedDifference(from: $0, to: today) } }
}
