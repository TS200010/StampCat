
//  SourceRecordsView.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/09/2023.
//

import SwiftUI

struct SourceRecordsView: View {
    
    @Environment(\.openWindow) private var openWindow
    @Environment(SourceStore.self) var sourceStore
    @Environment(UIState.self)     var uiState
    @Environment(ModelFSM.self)    var modelFSM
    
    func tapAction( rowTapped: Int ) -> Void {
        
        uiState.selectedSourceRecord = rowTapped
        // FIXME: Is this OK to do this. seems a bit HACKy
        modelFSM.overrideInspector(inspector: .contextInspector)
    }
    
    var body: some View {
        
        XYGridView(xyGridContent: sourceStore, tapAction: tapAction, expansion: { row in
            guard let request = SubSourceWindow(records: sourceStore.recordsCollection, row: row)
            else { return nil }
            return { openWindow(value: request) }
        })
    }
}

