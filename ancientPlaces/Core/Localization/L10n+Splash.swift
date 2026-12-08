//
//  L10n+Splash.swift
//  ancientPlaces
//

import Foundation

extension L10n {
    /// Launch animation shown once when the app starts.
    enum Splash {
        static let title = LocalizedStringResource("splash.title", defaultValue: "Ancients", comment: "App name shown under the winged figure on the launch animation")
        static let skipHint = LocalizedStringResource("splash.skipHint", defaultValue: "Skips the opening animation.", comment: "VoiceOver hint of the launch animation; activating it skips straight to the app")
    }
}
