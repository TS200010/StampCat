//
//  DiscriminatorType.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/08/2023.
//

import Foundation


/// An enumeration of the different possible types of a ``Discriminator``.
enum DiscriminatorType: Codable, CustomStringConvertible {
    
    // MARK: --- Internal
    
    ///The discrimintor is unset.
    case unset
    
    ///A set of preset tests were used to create this discriminator
    case runDefaultTests
    
    ///An algorithm determining the fewest tests to apply was used to create this discriminator
    case runFewestTests
    
    /// An algorithm determining the fastest time to identify the stamp to which this discriminator
    /// applies was used to create this discriiminator. Tests that are easy to determine are weighted.
    /// EG determining the colour of a stamp is very fast but measurung the perforation guage is slower
    case runFastestTests

    /// Initialiser
    init(){self = .unset}
    
    // MARK: --- CustomStringConvertible conformance
    
    var description: String { get {
        switch self {
        case .runDefaultTests:
            return "Default Tests"
        case .runFewestTests:
            return "Fewest Tests"
        case .runFastestTests:
            return "Fastest Tests"
        case .unset:
            return "Unset Discriminator Type"
    }}}
}

