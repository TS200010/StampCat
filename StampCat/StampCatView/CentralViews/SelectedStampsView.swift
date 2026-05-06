//
//  StampsDiscriminatedView.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/11/2023.
//

import Foundation
import SwiftUI

struct SelectedStampsView: View {
    
    @Environment(StampStores.self) var stampStores
    
    @Environment(UIState.self)     var uiState
    
    @Environment(ModelFSM.self)    var modelFSM
    
    func tapAction( rowTapped: Int ) -> Void {
        
        uiState.selectedStampRecord = rowTapped
        // FIXME: Is this OK to do this? Seems a bit HACKy
        modelFSM.overrideInspector(inspector: .contextInspector)
    }
    
    var body: some View {
        
        let selectedStampRecordsCollectionID = uiState.selectedStampStoreID
        
        if let selectedStampRecordsCollectionID {
            
            if selectedStampRecordsCollectionID != stampStores.masterId {
                
                let stampStore = stampStores[ selectedStampRecordsCollectionID ]
                
                if let stampStore {
                    
                    XYGridView(xyGridContent: stampStore, tapAction: { row in tapAction( rowTapped: row ) } )
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                } else { Text( gNothingToShow ) }
                
            } else { Text( gNothingToShow ) }
            
        }else { Text( gNothingToShow ) }
    }
}
