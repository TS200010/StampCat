//
//  HasSelectorPolicy.swift
//  StampCat
//
//  Created by Anthony Stanners on 08/12/2023.
//

import Foundation

/// A type that represents selections of stamps.
///
/// A instance of this type can be used to select stamps from a master Stamp store.
protocol HasSelectorPolicy: Codable {
    
//    associatedtype SelectableRecord where SelectableRecord: HasSelector
    
    var selectorPolicy: SelectorPolicy? { get set }
    
    var stampsHaveBeenSelected: Bool { get set }
    
    mutating func setSelectorPolicy( selectorPolicy: SelectorPolicy ) -> Void
    
    func selectStamps( ) -> Void
    
}


extension HasSelectorPolicy {
    
    mutating func setSelectorPolicy( selectorPolicy: SelectorPolicy ) {
        
        self.selectorPolicy = selectorPolicy
    }
    
}
