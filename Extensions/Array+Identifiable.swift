//
//  Array+Identifiable.swift
//  StampCat
//
//  Created by Anthony Stanners on 19/10/2023.
//

import Foundation

extension Array where Element: Identifiable {
    
    public subscript( id: Element.ID? ) -> Element? {
        
        get {
            if id == nil {
                return nil
            }
            
            let element = first { $0.id == id }
            // FIXME: Ignore for now ZXC
            if element == nil {
                return nil
            } else {
                return element!
            }
        }
        set {
            let i: Int = firstIndex { $0.id == id }!
            self[ i ] = newValue!
        }
    }
}
