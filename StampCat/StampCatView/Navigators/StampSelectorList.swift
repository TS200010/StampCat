//
//  StampSelectorList.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/09/2023.
//

import Foundation
import SwiftUI

struct CompositeButton: View {
    
    let showButtons: Bool
    let hasBeenCreated: Bool
    let action: ()->Void
    let undoAction: ()->Void
    
    var body: some View {
        if showButtons {
            if !hasBeenCreated {
                Button( action: {
                    action()
                }, label:  { Text( "Create" )
                }
                ).buttonStyle( .borderedProminent )
                    .padding(5)
            } else {
                Button( action: {
                    undoAction()
                }, label:  { Text( "Undo" )
                }
                ).buttonStyle( .bordered )
                    .foregroundColor( .red )
                    .padding(5)
            }
        }
    }
}

struct StampSelectorList: View {
    
    @Environment(UIState.self)                  var uiState
    @Environment(ModelFSM.self)                 var modelFSM
    @Environment(SelectorPolicyStore.self)      var selectorPolicyStore
    @Environment(StampStores.self)              var stampStores
    
    @State var isPresented: Bool = false
    
    @State var selectorPolicyWIP = SelectorPolicy()
    
    var body: some View {
        
        @Bindable var uiState = uiState
        
        SCList<SelectorPolicyStore>(
            selectionAction: { id in
                if selectorPolicyStore.policyIsGenerated( policy: id ) {
                    modelFSM.overrideCentralView(centralView: .selectedStampsView )
                } else {
                    modelFSM.overrideCentralView(centralView: .selectorPolicyView )
                }
            },
            scListContent: selectorPolicyStore,
            selectedItem: $uiState.selectedSelectorPolicyID
        ) .contextMenu {
            if selectorPolicyStore.records.count > 0 && uiState.selectedSelectorPolicyID != nil {
                
                Button( action: {
                    selectorPolicyWIP = selectorPolicyStore[ uiState.selectedSelectorPolicyID ] ?? SelectorPolicy()
                    isPresented = true
                } )
                { Text("Edit") }
                    .disabled( selectorPolicyStore.records[ uiState.selectedSelectorPolicyID ]?.isLocked ?? false )
                
                Button( action: {
                    let id = uiState.selectedSelectorPolicyID
                    if let id {
                        let policy = selectorPolicyStore.records[ id ]
                        if let policy {
//                            print( "Policy Reset")
                            policy.reset()
                            let storeId = stampStores.getStampStoreId( forPolicy: id )
                            if let storeId {
                                stampStores.remove( id: storeId )
                                modelFSM.overrideCentralView(centralView: .selectorPolicyView)
                            }
                        }
                    }
                } )
                { Text("Reset") }
                
                Button( action: {
                    let id = uiState.selectedSelectorPolicyID
                    if let id {
                        let policy = selectorPolicyStore.records[ id ]
                        if policy != nil {
                            uiState.selectedStampStoreID
                                = stampStores.generateNewStampStore( selectorPolicy: &selectorPolicyStore.records[ id ]! )
                            selectorPolicyStore.records[ id ]!.isLocked = true
                            modelFSM.overrideCentralView( centralView: .selectedStampsView )
                        }
                    }
                } )
                { Text("Generate Stamp List") }
                    .disabled( stampStores.isStampListGenerated( for: uiState.selectedSelectorPolicyID ) )
                
                Button( action: {
                    let id = uiState.selectedSelectorPolicyID
                    if let id {
                        stampStores.deleteStampStore(selectorPolicyId: id)
                        let itemIndex = selectorPolicyStore.indexOf( id )
                        if let itemIndex {
                            selectorPolicyStore.records.remove( at: itemIndex )
                        }
                    }
                } )
                { Text("Delete") }
            }
        }
        .onChange( of: uiState.selectedSelectorPolicyID ) {
            uiState.selectedStampStoreID = stampStores.getStampStoreId( forPolicy: uiState.selectedSelectorPolicyID )
        }
        .sheet( isPresented: $isPresented ) {
            SelectorPolicyEditCreationSheet( selectorPolicyWIP:  $selectorPolicyWIP )
        }
    }
}



