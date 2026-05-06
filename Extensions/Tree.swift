//
//  Tree.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/11/2023.
//

import Foundation

struct Tree<Value:Hashable>: Hashable, Identifiable {
    
    var value: Value
    var id: URL
    var children: [ Tree<Value> ]? = nil
    
    public func traverse( visit: ( Tree ) -> Void ) {

        visit( self )
        guard children != nil else {
            return
        }
        children!.forEach { child in
            child.traverse( visit: visit )
        }
    }
}
