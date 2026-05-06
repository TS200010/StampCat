//
//  DiscriminatorPolicyInspector.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/12/2023.
//

import SwiftUI


struct DiscriminatorPolicyInspector: View {
    
    @Environment(UIState.self)                  var uiState
    @Environment(DiscriminatorPolicyStore.self) var storeDP
 
    var body: some View {
        let DPID = uiState.selectedDiscriminatorPolicyID
        if DPID != nil {
            let a = storeDP.indexOf( DPID! )
            if a != nil {
                let DP = storeDP.records[ a! ]
                Text( DP.description)
            }
        } else {
            Text("No Discriminator Policy selected.")
        }
    }
}


