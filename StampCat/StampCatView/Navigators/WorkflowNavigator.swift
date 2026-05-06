//
//  NavigatorsActionbar.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/09/2023.
//

import Foundation

import SwiftUI

struct WorkflowNavigator: View {
    
    @Environment(SelectorPolicyStore.self)      var selectorPolicyStore
    @Environment(TaxonomyStore.self)            var taxonomyStore
    @Environment(DiscriminatorPolicyStore.self) var discriminatorPolicyStore
    
    @Environment(SourceStore.self)     var sourceStore
    @Environment(StampStores.self)     var stampStores
    
    @Environment(UIState.self)                  var uiState
    
    @Environment(ModelFSM.self)                 var modelFSM
    
    var body: some View {
        
 //       Spacer()
        
        HStack {
            
            // MARK: --- ACTION: Start
            
            FSMActionButton(stepNo: "\u{2460}",
                      buttonText: "Start",
                      buttonAction: {
                        modelFSM.changeState( trigger: .start )
                      },
                      buttonIsEnabled: true,
                      undoIsDisplayed: false,
                      undoAction: {}
            ).padding( [.leading], 10)
            
            // MARK: --- ACTION: Reset
            
            if modelFSM.canReset {
                Button(
                    action: {
                        
                        selectorPolicyStore.reset()
                        taxonomyStore.reset()
                        discriminatorPolicyStore.reset()
                        sourceStore.reset()
                        stampStores.reset()
                        uiState.reset()
                    
                        modelFSM.changeState( trigger: .reset )
                        
                        let s1 = "StampCat Model was reset."
                        StampCatApp.gGlobalAlert.publish( alert: s1, type: .verbose)
                        
                    },
                    label:  { Text("Reset") }
                    
                ).buttonStyle(.borderedProminent )
                 .tint( .red )
                 .padding( [.trailing], 5)
            }
        }
        
        Spacer()
        
    }
}
