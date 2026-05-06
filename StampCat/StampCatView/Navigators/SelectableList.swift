//
//  SelectableStack.swift
//  StampCat
//
//  Created by Anthony Stanners on 28/10/2023.
//

import SwiftUI

protocol HasAName: Hashable, Identifiable {
    
    var name: String { get set }
}

struct SelectableList<Items, Content> where Items : Hashable & HasAName, Content : View {
    
//    @Environment(NavigatorsViewState.self) var navigatorsViewState
    
    var items: [ Items ]
    @Binding var selectedItem: UUID
    var contextMenu: Content

    var body: some View {
        
        List ( items, id: \.self, selection: $selectedItem ) { item in
            HStack {
                Text( item.name )
                    .contextMenu {
                        contextMenu
                    }
                Spacer()
            }
        } //.listStyle(SidebarListStyle() )
    }
}
 


