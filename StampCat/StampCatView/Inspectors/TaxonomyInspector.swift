//
//  TaxonomyInspector.swift
//  StampCat
//
//  Created by Anthony Stanners on 13/12/2023.
//

import SwiftUI

struct TaxonomyInspector: View {
    
    @Environment(UIState.self)       var uiState
    @Environment(TaxonomyStore.self) var taxonomyStore
    
//    let colors: [String] = ["ss"]

//    var body: some View {
//        VStack {
//            ForEach(colors, id: \.self) { color in
//                Text(color.description)
//            }
//        }
//    }
    
    var body: some View {
        
        @Bindable var taxonomyStore = taxonomyStore
        
        let id = uiState.selectedTaxonomyId
        if let id {
            let record  = taxonomyStore.records[ id ]
            if let record {
                Text( id.description )
                let enums: [String] = record.classifyingFeatures.asStrings()
//                let enums: [String] = ["sd"]
                VStack {
                    ForEach( enums , id: \.self ) { e in
                        Text( e.description )}
                }
            }
            
        }
        Text("asd")
    }
}

