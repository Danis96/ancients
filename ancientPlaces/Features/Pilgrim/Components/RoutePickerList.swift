//
//  RoutePickerList.swift
//  ancientPlaces
//

import SwiftUI

/// Pilgrim tab without a journey: every walkable route from the content service, then past journeys.
struct RoutePickerList: View {
    let picker: PilgrimPickerState
    let onBegin: (PilgrimRoute.ID) -> Void

    var body: some View {
        List {
            ForEach(Array(picker.routes.enumerated()), id: \.element.id) { index, route in
                Section {
                    RoutePickerCard(route: route) { onBegin(route.id) }
                        .listRowInsets(EdgeInsets())
                } header: {
                    if index == 0 {
                        Text(L10n.Pilgrim.Picker.intro)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .textCase(nil)
                            .padding(.bottom, Spacing.s)
                    }
                }
            }
            if !picker.pastJourneys.isEmpty {
                Section {
                    ForEach(picker.pastJourneys) { journey in
                        PastJourneyRow(journey: journey, route: picker.route(id: journey.routeID))
                    }
                } header: {
                    Text(L10n.Pilgrim.Picker.pastJourneys)
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

/// A completed journey: route, length, completion date.
private struct PastJourneyRow: View {
    let journey: JourneyRecord
    let route: PilgrimRoute?

    var body: some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                if let route {
                    Text(route.name)
                }
                Text(L10n.Pilgrim.Picker.pastDetail(String(localized: journey.length.title), completedDate))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: "checkmark.seal.fill")
                .foregroundStyle(.tint)
        }
        .frame(minHeight: 44)
        .accessibilityElement(children: .combine)
    }

    private var completedDate: String {
        (journey.completedAt ?? journey.startDate).formatted(date: .abbreviated, time: .omitted)
    }
}

#if DEBUG
private let previewPicker = PilgrimPickerState(
    routes: HardcodedPilgrimContentService.routes,
    pastJourneys: [
        JourneyRecord(
            id: UUID(),
            routeID: "silkRoad",
            length: .short,
            startDate: .now.addingTimeInterval(-40 * 86_400),
            completedAt: .now.addingTimeInterval(-25 * 86_400)
        )
    ]
)
#endif

#Preview {
    NavigationStack {
        RoutePickerList(picker: previewPicker) { _ in }
            .navigationTitle(Text(L10n.Pilgrim.title))
    }
}

#Preview("Dark, AX5") {
    NavigationStack {
        RoutePickerList(picker: previewPicker) { _ in }
            .navigationTitle(Text(L10n.Pilgrim.title))
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility5)
}
