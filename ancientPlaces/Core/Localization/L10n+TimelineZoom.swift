//
//  L10n+TimelineZoom.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    /// Zooming the deep-time ruler: pinch, double tap, overview bar.
    enum TimelineZoom {
        static let zoomIn = LocalizedStringResource("timeline.zoom.in", defaultValue: "Zoom in", comment: "VoiceOver action on the timeline ruler that shows fewer years in more detail")
        static let zoomOut = LocalizedStringResource("timeline.zoom.out", defaultValue: "Zoom out", comment: "VoiceOver action on the timeline ruler that shows more years")
        static let reset = LocalizedStringResource("timeline.zoom.reset", defaultValue: "Show all of time", comment: "Button that zooms the timeline ruler all the way out, back to 10,000 BCE to now")
        static let overviewLabel = LocalizedStringResource("timeline.zoom.overview", defaultValue: "Position in deep time", comment: "VoiceOver label of the thin bar above the zoomed timeline that shows which part of 10,000 BCE to now is visible")
        static let overviewHint = LocalizedStringResource("timeline.zoom.overview.hint", defaultValue: "Drag to move through time without changing the zoom.", comment: "VoiceOver hint of the timeline overview bar")
        static let gestureHint = LocalizedStringResource("timeline.zoom.gestureHint", defaultValue: "Pinch or double-tap to zoom", comment: "Small hint under the timeline ruler, shown until the person zooms for the first time")

        /// Visible span of the zoomed ruler, e.g. "400 years".
        static func span(_ years: Int) -> LocalizedStringResource {
            LocalizedStringResource("timeline.zoom.span", defaultValue: "\(years) years", comment: "How many years the zoomed timeline ruler shows, e.g. '400 years'")
        }
    }
}
