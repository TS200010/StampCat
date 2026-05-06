
//  SourceRecordsView.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/09/2023.
//

import SwiftUI

struct SourceRecordsView: View {
    
    @Environment(SourceStore.self) var sourceStore
    @Environment(UIState.self)     var uiState
    @Environment(ModelFSM.self)    var modelFSM
    
    func tapAction( rowTapped: Int ) -> Void {
        
        uiState.selectedSourceRecord = rowTapped
        // FIXME: Is this OK to do this. seems a bit HACKy
        modelFSM.overrideInspector(inspector: .contextInspector)
    }
    
    var body: some View {
        
        XYGridView( xyGridContent: sourceStore, tapAction: { row in tapAction( rowTapped: row )} )
    }
}

