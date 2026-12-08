//
//  SunArcGraph.swift
//  ancientPlaces
//

import SwiftUI

/// The sun's height over the whole day (like the Weather app's sunrise card), with the sun at the chosen time.
/// Declination and time are animatable, so the curve morphs between seasons and the sun glides when it snaps.
struct SunArcGraph: View, Animatable {
    let latitude: Double
    var declination: Double
    var solarTime: Double
    /// Solar times of the monument's sightlines, marked on the curve.
    let sightTimes: [Double]

    var animatableData: AnimatablePair<Double, Double> {
        get { AnimatablePair(declination, solarTime) }
        set {
            declination = newValue.first
            solarTime = newValue.second
        }
    }

    /// Share of the height above the horizon line.
    private static let skyShare: CGFloat = 0.62
    private static let samples = 96

    var body: some View {
        Canvas { context, size in
            let horizonY = size.height * Self.skyShare
            let curve = curvePath(in: size, horizonY: horizonY)

            context.stroke(curve, with: .color(Color(.tertiaryLabel)), lineWidth: 2)
            var sky = context
            sky.clip(to: Path(CGRect(x: 0, y: 0, width: size.width, height: horizonY)))
            sky.stroke(curve, with: .color(.orange), style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))

            var horizon = Path()
            horizon.move(to: CGPoint(x: 0, y: horizonY))
            horizon.addLine(to: CGPoint(x: size.width, y: horizonY))
            context.stroke(horizon, with: .color(Color(.separator)), lineWidth: 1)

            for time in sightTimes {
                let point = point(at: time, in: size, horizonY: horizonY)
                let ring = Path(ellipseIn: CGRect(x: point.x - 5, y: point.y - 5, width: 10, height: 10))
                context.stroke(ring, with: .color(.primary), lineWidth: 1.5)
            }

            let sun = point(at: solarTime, in: size, horizonY: horizonY)
            let isUp = altitude(at: solarTime) > SolarCalculator.standardHorizon
            let disc = Path(ellipseIn: CGRect(x: sun.x - 9, y: sun.y - 9, width: 18, height: 18))
            context.fill(disc, with: .color(isUp ? .orange : Color(.systemGray)))
            context.stroke(disc, with: .color(Color(.secondarySystemGroupedBackground)), lineWidth: 2.5)
        }
    }

    private func altitude(at time: Double) -> Double {
        SolarCalculator.position(latitude: latitude, declination: declination, solarTime: time).altitude
    }

    private func point(at time: Double, in size: CGSize, horizonY: CGFloat) -> CGPoint {
        let x = CGFloat(time / 24) * size.width
        let altitude = altitude(at: time)
        let scale = altitude >= 0 ? horizonY - 10 : size.height - horizonY - 10
        return CGPoint(x: x, y: horizonY - CGFloat(altitude / 90) * scale)
    }

    private func curvePath(in size: CGSize, horizonY: CGFloat) -> Path {
        var path = Path()
        for index in 0 ... Self.samples {
            let time = Double(index) / Double(Self.samples) * 24
            let point = point(at: time, in: size, horizonY: horizonY)
            if index == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        return path
    }
}

#Preview {
    VStack {
        SunArcGraph(latitude: 51.18, declination: 23.97, solarTime: 3.7, sightTimes: [3.75])
        SunArcGraph(latitude: 51.18, declination: -23.97, solarTime: 12, sightTimes: [])
    }
    .frame(height: 260)
    .padding(Spacing.m)
}

#Preview("Dark") {
    SunArcGraph(latitude: 53.69, declination: -24.04, solarTime: 8.4, sightTimes: [8.4])
        .frame(height: 120)
        .padding(Spacing.m)
        .preferredColorScheme(.dark)
}
