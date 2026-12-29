//
//  MasterStamosView.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/09/2023.
//

import SwiftUI

struct MasterStampsView: View {
    
    @Environment(StampStores.self) var stampStores
    @Environment(UIState.self)     var uiState
    @Environment(ModelFSM.self)    var modelFSM
    
    var body: some View {

        let masterStore = stampStores.getMasterStore()
        
        if masterStore != nil {
            XYGridView(xyGridContent: masterStore!, selection: uiState.stampSelection, onSelect: {
                    modelFSM.overrideInspector(inspector: .contextInspector)
                })
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
//            Text(gNothingToShow)
            Text("No Master Stamp Store")
        }
            
    }
}

