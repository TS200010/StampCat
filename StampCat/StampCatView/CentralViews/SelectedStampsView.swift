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
    
    var body: some View {
        
        let selectedStampRecordsCollectionID = uiState.selectedStampStoreID
        
        if let selectedStampRecordsCollectionID {
            
            if selectedStampRecordsCollectionID != stampStores.masterId {
                
                let stampStore = stampStores[ selectedStampRecordsCollectionID ]
                
                if let stampStore {
                    
                    XYGridView(xyGridContent: stampStore, selection: uiState.stampSelection, onSelect: {
                        modelFSM.overrideInspector(inspector: .contextInspector)
                    })
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                } else { Text( gNothingToShow ) }
                
            } else { Text( gNothingToShow ) }
            
        }else { Text( gNothingToShow ) }
    }
}
