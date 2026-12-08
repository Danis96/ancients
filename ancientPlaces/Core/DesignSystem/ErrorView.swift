//
//  ErrorView.swift
//  ancientPlaces
//

import SwiftUI

/// System-style unavailable state with a retry button.
struct ErrorView: View {
    let title: LocalizedStringResource
    let error: AppError
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label {
                Text(title)
            } icon: {
                Image(systemName: "exclamationmark.triangle")
            }
        } description: {
            Text(error.errorDescription ?? String(localized: L10n.Error.generic))
        } actions: {
            Button(action: retry) { Text(L10n.Common.retry) }
                .buttonStyle(.bordered)
        }
    }
}

#Preview {
    ErrorView(title: L10n.Map.errorTitle, error: .network) {}
}

#Preview("Dark, large text") {
    ErrorView(title: L10n.Map.errorTitle, error: .generic) {}
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
