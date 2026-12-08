//
//  OutlineShape.swift
//  ancientPlaces
//

import OSLog
import SwiftUI

/// Draws a traced `Outline`, aspect-fit and centred in its frame.
/// Stroke it with `.trim(from:to:)` to draw the lines in, or fill it for the finished look.
struct OutlineShape: Shape {
    let outline: Outline

    func path(in rect: CGRect) -> Path {
        guard rect.width > 0, rect.height > 0 else { return Path() }
        let scale = min(rect.width / outline.width, rect.height / Outline.height)
        let size = CGSize(width: outline.width * scale, height: Outline.height * scale)
        let transform = CGAffineTransform(
            translationX: rect.midX - size.width / 2,
            y: rect.midY - size.height / 2
        ).scaledBy(x: scale, y: scale)
        return outline.combined.applying(transform)
    }
}

extension Outline {
    /// The winged genie from the app icon, loaded once from `GenieOutline.txt`.
    /// `nil` only if the bundled file is missing or damaged; callers then skip the drawing.
    static let genie: Outline? = {
        let logger = Logger(subsystem: "com.danis.ancient.ancientPlaces", category: "Outline")
        guard let url = Bundle.main.url(forResource: "GenieOutline", withExtension: "txt") else {
            logger.error("GenieOutline.txt is missing from the bundle")
            return nil
        }
        do {
            return try OutlinePathParser.parse(String(contentsOf: url, encoding: .utf8))
        } catch {
            logger.error("GenieOutline.txt could not be read: \(String(describing: error), privacy: .public)")
            return nil
        }
    }()
}
