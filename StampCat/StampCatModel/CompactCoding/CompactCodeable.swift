//
//  CompactCodeable.swift
//  StampCat
//
//  Created by Anthony Stanners on 09/08/2023.
//

import Foundation

/// A type that adds functionality to CompactCode conforming types
protocol CompactCodeable {
    
    /// Gets the compact coded representation of the conforming type
    /// - Parameter form: <#form description#>
    /// - Returns: <#description#>
    func getCompactCodedRepresentation( form: CompactCodeableForms ) -> String
    
}

enum CompactCodeableForms {
    
    case full
    case withoutValueAndColour
}
