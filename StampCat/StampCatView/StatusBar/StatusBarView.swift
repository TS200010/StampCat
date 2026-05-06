//
//  StatusBarView.swift
//  StampCat
//
//  Created by Anthony Stanners on 15/04/2023.
//

import SwiftUI

// MARK: --- StatusBar View
struct StatusBarView: View {
    
    var status: String
    
    var body: some View {
        
        HStack ( spacing: 0) {
            
            Text(status)
            
        } .frame(maxWidth: .infinity, minHeight: 30, maxHeight: 30 )
          .background( Color("ButtonBlue" ) )

    }
}

