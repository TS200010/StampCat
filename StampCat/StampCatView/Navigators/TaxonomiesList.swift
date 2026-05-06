//
//  TaxonomiesList.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/10/2023.
//

import SwiftUI


import Foundation
import SwiftUI


struct TaxonomiesList: View {
    
    @Environment(UIState.self)       var uiState
    @Environment(TaxonomyStore.self) var taxonomyStore
    @Environment(StampStores.self)   var stampStores
    
    @State private var taxonomyEditCreationSheetIsPresented: Bool = false
    @State private var taxonomyNamePopoverIsPresented: Bool = false
    @State private var taxonomyWIP: Taxonomy = Taxonomy()
    
    var body: some View {
        
        @Bindable var uiState = uiState
        
        SCList< TaxonomyStore >(
            selectionAction: { id in uiState.selectedTaxonomyId = id },
            scListContent:  taxonomyStore,
            selectedItem: $uiState.selectedTaxonomyId
        ) .contextMenu {
            
            // MARK: --- Edit
            Button( action: {
                let id = uiState.selectedTaxonomyId
                if let id {
                    let itemIndex = taxonomyStore.indexOf( id )
                    if itemIndex != nil {
                        taxonomyWIP = taxonomyStore.records[ itemIndex! ]
                        taxonomyEditCreationSheetIsPresented = true
                    }
                }
            } )
            { Text("Edit") }
                .disabled( taxonomyStore.records[ uiState.selectedTaxonomyId ]?.isLocked ?? false )
            
            // MARK: --- Add to selected Stamp List
            Button( action: {
                stampStores[ uiState.selectedStampStoreID ]?.recordsCollection.taxonomy
                    = taxonomyStore[ uiState.selectedTaxonomyId ] ?? Taxonomy()
            } )
            { Text("Add to selected Stamp List") }
                .disabled( taxonomyStore.records[ uiState.selectedTaxonomyId ]?.isLocked ?? false )
            
            // MARK: --- Save as Default
            Button( action: {
                let id = uiState.selectedTaxonomyId
                if let id {
                    let itemIndex = taxonomyStore.indexOf( id )
                    if itemIndex != nil {
                        taxonomyWIP = taxonomyStore.records[ itemIndex! ]
                        let name = taxonomyWIP.name
                        if UserDefaults.keyIsValid( key: name ) {
                            let encoder = JSONEncoder()
                            if let data = try? encoder.encode( taxonomyWIP ) {
                                UserDefaults.standard.set(data, forKey: name )
                            }
                        }
                    }
                }

            } )
            { Text("Save as Default") }
                .disabled( false )
            
        }
        .sheet( isPresented: $taxonomyEditCreationSheetIsPresented ) {
            TaxonomyEditCreationSheet(taxonomyWIP: $taxonomyWIP )
        }
    }
}




