//
//  SubSourceRecordsView.swift
//  StampCat
//
//  Created by Anthony Stanners on 19/01/2024.
//

import Foundation

import SwiftUI

struct SubSourceRecordsView: View {
    
    @Environment(SourceStore.self)      var sourceStore
    @Environment(UIState.self)          var uiState
    @Environment(ModelFSM.self)         var modelFSM
    @Environment(SubSourceHolder.self)  var subSourceHolder
    
    
    func tapAction( rowTapped: Int ) -> Void {
        uiState.selectedSourceRecord = rowTapped
            //        inspectorsViewState.forceRedrawInspectorsView.toggle()
            // FIXME: Is this OK to do this. seems a bit HACKy
        modelFSM.overrideInspector(inspector: .contextInspector)
    }
    
    var body: some View {
        
        let record = uiState.selectedSourceRecord
        
        if record <= sourceStore.recordsCollection.count {
            
            let subSourceStore = sourceStore.recordsCollection[ record ].subSources
            
            XYGridView( xyGridContent: subSourceHolder, tapAction: { row in tapAction( rowTapped: row ) }  )
                .onAppear(){
                    subSourceHolder.recordsCollection = SourceRecordsCollection( records: subSourceStore.getSubSourceRecords() )
                    
                    subSourceHolder.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TablePink"), selectedFieldsDefault: subSourceHolder.recordsCollection.getSetAndUsedFieldIDs() )

                    subSourceHolder.setColumnWidths()
                }
        }
        
    }
}
