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
    
    func tapAction( rowTapped: Int ) -> Void {
        
        uiState.selectedStampRecord = rowTapped
        // FIXME: Is this OK to do this. seems a bit Hacky
        modelFSM.overrideInspector(inspector: .contextInspector)
    }
    
    var body: some View {

        let masterStore = stampStores.getMasterStore()
        
        if masterStore != nil {
            XYGridView(xyGridContent: masterStore! , tapAction: { row in tapAction( rowTapped: row ) } )
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
//            Text(gNothingToShow)
            Text("No Master Stamp Store")
        }
            
    }
}

