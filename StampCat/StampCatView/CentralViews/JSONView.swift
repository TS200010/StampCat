//
//  JSONView.swift
//  StampCat
//
//  Created by Anthony Stanners on 31/07/2023.
//

import SwiftUI

// MARK: --- JSONView
struct JSONView: View {
    
    @Environment(SourceStore.self)      var sourceStore
    
    var body: some View {

        ScrollView ( .vertical ) {
            Text( sourceStore.recordsCollection.createJSON() )
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        }
    }
}
