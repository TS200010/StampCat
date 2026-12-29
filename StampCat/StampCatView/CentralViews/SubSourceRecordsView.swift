//
//  SubSourceRecordsView.swift
//  StampCat
//
//  Created by Anthony Stanners on 19/01/2024.
//

import SwiftUI

// SwiftUI reuses the window for a given source, independently of grid ordering.
struct SubSourceWindow: Codable, Hashable {
    let sourceKey: RecordKey

    init?(records: SourceRecordsCollection, row: Int) {
        guard records.records.indices.contains(row) else { return nil }
        let source = records[row]
        guard source.subSources.isSet() else { return nil }
        sourceKey = source.recordKey
    }
}

struct SubSourceRecordsView: View {
    let sourceKey: RecordKey
    @Environment(SourceStore.self) private var sourceStore
    @State private var holder: SubSourceHolder?

    var body: some View {
        let layout = sourceStore.recordsCollection.findItem(key: sourceKey)?.subSources
        Group {
            if let holder {
                // XYGrid owns selection locally. This window has no main inspector.
                XYGridView(xyGridContent: holder, selection: holder.selection)
                    .id(holder.id)
            } else {
                ContentUnavailableView("Sub-source records unavailable",
                                       systemImage: "rectangle.grid.2x2",
                                       description: Text("Check that this source still has a layout."))
            }
        }
        .frame(minWidth: 420, minHeight: 240)
        .navigationTitle("Sub-Source Records — \(sourceKey)")
        .onChange(of: layout, initial: true) { _, current in
            holder = current.flatMap { SubSourceHolder(layout: $0) }
        }
    }
}
