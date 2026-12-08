//
//  OutlinePathParser.swift
//  ancientPlaces
//

import SwiftUI

/// A traced line drawing: closed outline subpaths in a coordinate space where height = 10000.
struct Outline: Sendable {
    /// One `Path` per closed subpath, in drawing order.
    let subpaths: [Path]
    /// Width in outline units (height is always `Outline.height`).
    let width: Double
    /// All subpaths merged into one path, built once (drawing reads it every frame).
    let combined: Path

    static let height = 10_000.0

    init(subpaths: [Path], width: Double) {
        self.subpaths = subpaths
        self.width = width
        var path = Path()
        for subpath in subpaths { path.addPath(subpath) }
        combined = path
    }

    var aspectRatio: Double { width / Self.height }
}

/// Parses the compact outline format written by `Config/AppIcon/convert.py`.
///
/// - A header line `# ... width = <n>` gives the width.
/// - Every other line is one closed subpath made of tokens:
///   `M x,y`, `L x,y`, `C x,y x,y x,y` (the letter is glued to the first point) and `Z`.
enum OutlinePathParser {
    enum ParseError: Error, Equatable {
        case missingWidth
        case badPoint(String)
        case pointWithoutCommand
        case incompleteCurve
    }

    static func parse(_ text: String) throws(ParseError) -> Outline {
        var width: Double?
        var subpaths: [Path] = []

        for line in text.split(whereSeparator: \.isNewline) {
            if line.hasPrefix("#") {
                width = line.split(separator: "=").last
                    .flatMap { Double($0.trimmingCharacters(in: .whitespaces)) }
                continue
            }
            subpaths.append(try parseSubpath(line))
        }

        guard let width else { throw .missingWidth }
        return Outline(subpaths: subpaths, width: width)
    }

    private static func parseSubpath(_ line: Substring) throws(ParseError) -> Path {
        var path = Path()
        var command: Character?
        var points: [CGPoint] = []

        for rawToken in line.split(separator: " ") {
            var token = rawToken
            if let first = token.first, first.isLetter {
                guard points.isEmpty else { throw .incompleteCurve }
                command = first
                token = token.dropFirst()
                if first == "Z" {
                    path.closeSubpath()
                    continue
                }
            }
            guard let command else { throw .pointWithoutCommand }
            points.append(try point(token))

            switch command {
            case "M":
                path.move(to: points[0])
                points.removeAll()
            case "L":
                path.addLine(to: points[0])
                points.removeAll()
            case "C" where points.count == 3:
                path.addCurve(to: points[2], control1: points[0], control2: points[1])
                points.removeAll()
            default:
                break
            }
        }

        guard points.isEmpty else { throw .incompleteCurve }
        return path
    }

    private static func point(_ token: Substring) throws(ParseError) -> CGPoint {
        let parts = token.split(separator: ",")
        guard parts.count == 2, let x = Double(parts[0]), let y = Double(parts[1]) else {
            throw .badPoint(String(token))
        }
        return CGPoint(x: x, y: y)
    }
}
