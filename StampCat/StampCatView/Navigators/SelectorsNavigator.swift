//
//  SelectorsNavigator.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/08/2023.
//

import SwiftUI

struct SelectorsNavigator: View {
    
    @Environment(StampStores.self)              var stampStores
    @Environment(UIState.self)                  var uiState
    @Environment(ModelFSM.self)                 var modelFSM
    @Environment(SelectorPolicyStore.self)      var selectorPolicyStore
    
    @State var selectorCreationSheetIsPresented: Bool = false
    
    // TODO: Make this an Optional - its not as easy as it sounds!
    @State var selectorPolicyWIP: SelectorPolicy  = SelectorPolicy()
    
    var body: some View {
        
        Text( "   Add/Delete Stamp Selector Policies and Generate Stamp Lists   " )
            .multilineTextAlignment(.center)
        
        VStack (alignment: .leading, spacing: 0){
            
            // MARK: --- Create Stamp Selector Policy
            
            FSMActionButton(stepNo: "  \u{2465}",
                buttonText: "Create Stamp Selector Policy",
                buttonAction: {
                    selectorPolicyWIP = SelectorPolicy()
                    uiState.selectedSelectorPolicyID = nil
                    selectorCreationSheetIsPresented = true
                    if selectorPolicyStore.records.count > 0 {
                        modelFSM.changeState(trigger: .addSelectorPolicy )
                    }
                },
                buttonIsEnabled: modelFSM.canAddStampSelectorPolicies,
                undoIsDisplayed: modelFSM.canUndoStampSelectorPolicies,
                undoAction: {
                    modelFSM.changeState(trigger: .undo )
                    selectorPolicyStore.reset()
                }
            )
            
            // MARK: --- List Stamp Selectors
            
            Spacer(minLength: 5)
            
            StampSelectorList()
                .padding([.leading, .trailing], 10)
            
            Spacer(minLength: 5)
            
            // MARK: --- Action: Create Selected Stamps lists
            
            FSMActionButton(stepNo: "  \u{2466}",
                buttonText: "Create Stamps from all Policies",
                buttonAction:
                {
                    uiState.stampSelection.selected = nil
                    for i in 0..<selectorPolicyStore.records.count {
                        uiState.selectedStampStoreID = stampStores.generateNewStampStore(selectorPolicy: &selectorPolicyStore.records[ i ] )
                        // We will drop out with the last store created being the selected one
                    }
                    modelFSM.changeState( trigger: .generateAllStampLists )
                },
                buttonIsEnabled: modelFSM.canGenerateStampLists,
                undoIsDisplayed: modelFSM.canUndoGenerateStampLists,
                undoAction:
                {
                    modelFSM.changeState(trigger: .undo )
                    stampStores.reset( )
                }
            )
            
            Spacer(minLength: 5)
            
            // MARK: --- Actions: Move on to Taxonomies
            
            FSMActionButton ( stepNo: "  \u{2468}",
                buttonText: "Set up Taxonomys",
                buttonAction: {
                    // No actual action takes place, just navigation
                    modelFSM.changeState( trigger: .startTaxonomies )
                },
                buttonIsEnabled: modelFSM.canStartNumberingSystem,
                undoIsDisplayed: false,
                undoAction: {
                }
            )
        } .frame( maxWidth: .infinity )
          .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .yellow )}
          .sheet( isPresented: $selectorCreationSheetIsPresented ) {
              SelectorPolicyEditCreationSheet( selectorPolicyWIP: $selectorPolicyWIP/*, onSave: { onSave() }*/ )
          }
    }
}
