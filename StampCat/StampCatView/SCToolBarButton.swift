//
//  SCToolBarButton.swift
//  StampCat
//
//  Created by Anthony Stanners on 02/12/2023.
//

import SwiftUI


struct SCToolBarButton: View {

    var action: ()->Void
    var name: String
    var isSelected: Bool
    
    var body: some View {
        
        Button( action: { action() },
                label:  { Image( systemName: name) }
        ) .foregroundColor(
            isSelected ? Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
    }
}

