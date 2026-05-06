//
//  DiscriminatorPolicyInspector.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/10/2023.
//

import SwiftUI

struct SelectorPolicyInspector: View {
    
    @Environment(UIState.self)             var uiState
    @Environment(SelectorPolicyStore.self) var storeSP
 
    var body: some View {
        let SPID = uiState.selectedSelectorPolicyID
        if SPID != nil {
            let a = storeSP.indexOf( SPID! )
            if a != nil {
                let SP = storeSP.records[ a! ]
                
                VStack {
                    Text( SP.name)
                    Text( SP.customFields.getAsList())
                }

            }
        } else {
            Text("No Selector Policy selected.")
        }
    }
}
