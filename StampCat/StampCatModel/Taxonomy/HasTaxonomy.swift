//
//  HasTaxonomy.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/10/2023.
//

import Foundation

/// A type that represents a definition for a taxonomy for Stamps.
///
/// An instance of this type can be used to generate a xxx from a list of stamps.
protocol HasTaxonomy {
    
    var taxonomy: Taxonomy? { get set }
    
    var taxonomyHasBeenApplied: Bool { get set }
    
    mutating func setTaxonomy( taxonomy: Taxonomy ) -> Void
    
    func applyTaxonomy() -> Void
    
}

extension HasTaxonomy {
    
    mutating func setTaxonomy( taxonomy: Taxonomy ) -> Void {
        
        self.taxonomy = taxonomy
    }
    
}
