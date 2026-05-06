//
//  StampListsView.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/10/2023.
//

import SwiftUI

struct StampListsView: View {
    
    @Environment(StampStores.self)   var stampStores
    @Environment(TaxonomyStore.self) var taxonomyStore
    @Environment(UIState.self)       var uiState
    
    // TODO: Make Optional
    @State var taxonomyWIP: Taxonomy = Taxonomy()
    
    @State var taxonomyEditCreateSheetIsPresented: Bool = false
    
    var body: some View {
        
        @Bindable var uiState = uiState
        
        let listCount = stampStores.count
        
        if listCount > 0 {
            
            VStack  ( alignment: .leading ) {
                
                Text("Stamp Lists: \( listCount ) lists")
                    .font(.headline)
                VStack  ( alignment: .leading ) {
                    List( stampStores._stores.keys.sorted(), id: \.self, selection: $uiState.selectedStampStoreID ) { key in
                        StampListsViewRow(s: stampStores[key]!.getSummary() )
                            .contextMenu {
                                
                                Button( action: {
                                    
                                    if let store = stampStores[ uiState.selectedStampStoreID ] {
                                        if let taxonomy = store.recordsCollection.taxonomy {
                                            
//                                        let itemIndex = taxonomyStore.indexOf( id )
//                                        if itemIndex != nil {
//                                            taxonomyWIP = taxonomyStore.records[ itemIndex! ]
//                                            isPresented = true
//                                        }
                                        }
                                    }
                                } )
                                { Text("Edit Taxonomy for this Stamp List") }
                                    .disabled( /*taxonomyStore.records[ uiState.selectedTaxonomyId ]?.isLocked ?? false*/ false )
                                
                            }
                            .sheet( isPresented: $taxonomyEditCreateSheetIsPresented ) {
                                TaxonomyEditCreationSheet( taxonomyWIP: $taxonomyWIP )
                            }
                    }
                }
            }
        }
    }
}

struct StampListsViewRow: View {
    
    var s: StampRecordsCollectionSummary
    
    var body: some View {
        VStack (alignment: .leading) {
            Text( "Stamp List Name:       \t\t\(s.stampStoreName)" )
            Text( "Selector Policy Name:  \t\t\(s.stampSelectorPolicyName)" )
            Text( "Taxonomy Name:         \t\t\(s.taxonomyName)" )
            Text( "Stamps Count:          \t\t\(s.stampsCount)" )
            Text( "Date and Time Created: \t\(s.dateAndTime)" )
        }
    }
}


