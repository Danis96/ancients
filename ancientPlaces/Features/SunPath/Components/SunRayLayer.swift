//
//  SunRayLayer.swift
//  ancientPlaces
//

import SwiftUI

/// Rays from the site towards sunrise, sunset and the sun, plus the monument's axis, drawn over the map.
///
/// Drawn in screen space instead of as map overlays: it redraws every frame while scrubbing without MapKit work,
/// and season or year changes sweep the rays smoothly because declination and time are animatable.
/// The map has no pitch, so a bearing on screen is simply the azimuth minus the camera heading.
struct SunRayLayer: View, Animatable {
    let latitude: Double
    var declination: Double
    var solarTime: Double
    let riseAltitude: Double
    let setAltitude: Double
    /// Bearings of the monument's axis, one ray each.
    let axes: [Double]
    /// Camera heading in degrees.
    let heading: Double
    /// The site on screen. `nil` before the map reports its camera: the centre is used.
    let origin: CGPoint?
    /// Today's declination for the same season, drawn as faint dashed "ghost" rays.
    var todayDeclination: Double = 0
    /// 0 hides the ghost rays, 1 shows them. Animatable so they fade in and out.
    var todayOpacity: Double = 0

    var animatableData: AnimatablePair<AnimatablePair<Double, Double>, AnimatablePair<Double, Double>> {
        get { AnimatablePair(AnimatablePair(declination, solarTime), AnimatablePair(todayDeclination, todayOpacity)) }
        set {
            declination = newValue.first.first
            solarTime = newValue.first.second
            todayDeclination = newValue.second.first
            todayOpacity = newValue.second.second
        }
    }

    var body: some View {
        Canvas { context, size in
            let origin = origin ?? CGPoint(x: size.width / 2, y: size.height / 2)
            let length = min(size.width, size.height) * 0.42
            let day = SolarDay(latitude: latitude, declination: declination, riseAltitude: riseAltitude, setAltitude: setAltitude)
            let sun = day.position(at: solarTime)

            let dim = Self.dimming(altitude: sun.altitude)
            if dim > 0 {
                context.fill(Path(CGRect(origin: .zero, size: size)), with: .color(.black.opacity(dim)))
            }

            for axis in axes {
                let end = Self.point(from: origin, azimuth: axis, heading: heading, length: length * 1.08)
                context.stroke(line(origin, end), with: .color(.white.opacity(0.9)), style: StrokeStyle(lineWidth: 1.5, lineCap: .round, dash: [5, 5]))
            }

            if todayOpacity > 0.01 {
                let today = SolarDay(latitude: latitude, declination: todayDeclination, riseAltitude: riseAltitude, setAltitude: setAltitude)
                for moment in [today.sunrise, today.sunset].compactMap(\.self) {
                    drawGhost(&context, from: origin, azimuth: moment.azimuth, length: length)
                }
            }

            if let sunrise = day.sunrise {
                drawRay(&context, from: origin, azimuth: sunrise.azimuth, length: length, symbol: "sunrise.fill", opacity: 1)
            }
            if let sunset = day.sunset {
                drawRay(&context, from: origin, azimuth: sunset.azimuth, length: length, symbol: "sunset.fill", opacity: 0.7)
            }

            let sunOpacity = min(max((sun.altitude + 1.5) / 2, 0), 1)
            if sunOpacity > 0 {
                let tip = Self.point(from: origin, azimuth: sun.azimuth, heading: heading, length: length * 0.8)
                context.opacity = sunOpacity
                context.stroke(line(origin, tip), with: .color(.yellow), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                let disc = Path(ellipseIn: CGRect(x: tip.x - 9, y: tip.y - 9, width: 18, height: 18))
                context.fill(disc, with: .color(.yellow))
                context.stroke(disc, with: .color(.white), lineWidth: 2)
                context.opacity = 1
            }

            let dot = Path(ellipseIn: CGRect(x: origin.x - 5, y: origin.y - 5, width: 10, height: 10))
            context.fill(dot, with: .color(.white))
            context.stroke(dot, with: .color(.black.opacity(0.4)), lineWidth: 1)
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private func drawRay(_ context: inout GraphicsContext, from origin: CGPoint, azimuth: Double, length: CGFloat, symbol: String, opacity: Double) {
        let tip = Self.point(from: origin, azimuth: azimuth, heading: heading, length: length)
        context.opacity = opacity
        context.stroke(line(origin, tip), with: .color(.orange), style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
        let badge = Path(ellipseIn: CGRect(x: tip.x - 13, y: tip.y - 13, width: 26, height: 26))
        context.fill(badge, with: .color(.orange))
        var image = context.resolve(Image(systemName: symbol))
        image.shading = .color(.white)
        context.draw(image, at: tip)
        context.opacity = 1
    }

    /// Today's ray: thin, dashed, ending in a hollow ring, so it reads as "for comparison".
    private func drawGhost(_ context: inout GraphicsContext, from origin: CGPoint, azimuth: Double, length: CGFloat) {
        let tip = Self.point(from: origin, azimuth: azimuth, heading: heading, length: length)
        context.opacity = todayOpacity
        context.stroke(line(origin, tip), with: .color(.orange), style: StrokeStyle(lineWidth: 2.5, lineCap: .round, dash: [0.5, 5]))
        let ring = Path(ellipseIn: CGRect(x: tip.x - 9, y: tip.y - 9, width: 18, height: 18))
        context.fill(ring, with: .color(.black.opacity(0.3)))
        context.stroke(ring, with: .color(.orange), lineWidth: 2.5)
        context.opacity = 1
    }

    private func line(_ start: CGPoint, _ end: CGPoint) -> Path {
        var path = Path()
        path.move(to: start)
        path.addLine(to: end)
        return path
    }

    /// Screen point `length` away from `origin` along a compass bearing, on a map rotated by `heading`.
    nonisolated static func point(from origin: CGPoint, azimuth: Double, heading: Double, length: CGFloat) -> CGPoint {
        let angle = AngleMath.radians(azimuth - heading)
        return CGPoint(x: origin.x + sin(angle) * length, y: origin.y - cos(angle) * length)
    }

    /// Map darkening: none by day, deepest (0.4) at the end of civil twilight (sun 6° below the horizon).
    nonisolated static func dimming(altitude: Double) -> Double {
        guard altitude < 0 else { return 0 }
        return min(-altitude / 6, 1) * 0.4
    }
}

#Preview {
    SunRayLayer(
        latitude: 51.18,
        declination: 23.97,
        solarTime: 9,
        riseAltitude: -0.1,
        setAltitude: SolarCalculator.standardHorizon,
        axes: [49.9, 229.9],
        heading: 0,
        origin: nil,
        todayDeclination: 23.44,
        todayOpacity: 1
    )
    .background(Color.green.opacity(0.4))
    .frame(height: 320)
}
