//
//  Inspectors.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/08/2023.
//

import SwiftUI

struct InspectorsHomeView: View {
    
    var body: some View {
        VStack ( spacing: 0 ) {
            
            InspectorsViewToolbar( )

            InspectorsViews( )
            
            Spacer()
            
        }
//        Text("Test")
//        .background( Color( nsColor: .windowBackgroundColor ) )
        .background( Color( nsColor: .red ) )
        /*.border( Color( nsColor: .separatorColor ) )*/ .if( gViewCheck ) { view in view.border( .red )}
    }
        
}

