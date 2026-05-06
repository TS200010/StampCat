//
//  CentralViewsHomeView.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/09/2023.
//

import SwiftUI

struct CentralViewsHomeView: View {
    
    var body: some View {
        
        VStack ( spacing: 0 ) {
            
            CentralViewToolbar( ) .if( gViewCheck ) { view in view.border( .pink )}
                
            CentralView( ) .if( gViewCheck ) { view in view.border( .cyan )}

        } .background( Color( nsColor: .windowBackgroundColor ) )
          .if( gViewCheck ) { view in view.border( .blue )}
 
    }
}


