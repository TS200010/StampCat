//
//  CompactCodedDetailSheet.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/07/2023.
//

import SwiftUI



struct CompactCodedDetailSheet: View {
    
    @Environment(\.dismiss) var dismiss

    @Environment(StampStores.self)   var stampStores
    @Environment(UIState.self)                var uiState
    
    
    // MARK: --- Injected Properties
    var code: String
    
    var body: some View {
        
        VStack {
            
            HStack {
                
                Spacer(minLength: 20)
                
                // TODO: Is all this forced unwrapping OK?
                
//                Text( stampStores[ uiState.selectedStampStoreID! ]!.recordsCollection.getAllFieldNames() )
                Text( stampStores[ uiState.selectedStampStoreID! ]!.recordsCollection.getAllFieldNames() )
                
//                Text( stampStoreVM.getAllFieldValuesFromCompactCode( code: code ) )
//                Text( (stampStores[ uiState.selectedStampStoreID! ]!.recordsCollection as! StampStore).getAllFieldValuesFromCompactCode( code: code ) )
                
                Text( stampStores[ uiState.selectedStampStoreID! ]!.recordsCollection.getAllFieldValuesFromCompactCode( code: code ) )
                
                Spacer(minLength: 20)
                
            }
            
            Button("Exit") { dismiss() }
        }
    }
}

