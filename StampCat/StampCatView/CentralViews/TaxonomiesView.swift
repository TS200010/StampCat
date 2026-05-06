//
//  TaxonomiesView.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/10/2023.
//

import SwiftUI

struct TaxonomiesView: View {
    
    @Environment(UIState.self) var uiState
    
    var body: some View {

        StampListsView( )
            .onAppear(){
                uiState.selectedStampStoreID = nil
            }
        
    }
}

