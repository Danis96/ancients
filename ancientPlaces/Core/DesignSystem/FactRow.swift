//
//  FactRow.swift
//  ancientPlaces
//

import SwiftUI

struct FactRow: View {
    let fact: PlaceFact

    var body: some View {
        LabeledContent {
            Text(fact.value)
                .multilineTextAlignment(.trailing)
        } label: {
            Label {
                Text(fact.title)
            } icon: {
                Image(systemName: fact.icon)
            }
        }
    }
}

#Preview {
    List {
        ForEach(HardcodedPlaceService.giza.facts) { FactRow(fact: $0) }
    }
}

#Preview("Dark, long text") {
    List {
        ForEach(HardcodedPlaceService.stonehenge.facts) { FactRow(fact: $0) }
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}
