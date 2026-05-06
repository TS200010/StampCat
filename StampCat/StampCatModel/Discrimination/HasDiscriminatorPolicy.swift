//
//  Discriminatable.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/08/2023.
//

import Foundation


/// A type that represents discriminations between stamps.
///
/// A instance of this type can be used to uniquely discriminate stamps from each other.
/// Note however that all stamps cannot always be uniquely discrimnated and Aliases might result.
protocol HasDiscriminatorPolicy: Codable {
    
    associatedtype DiscriminatableRecord where DiscriminatableRecord: HasDiscriminator
    
    var discriminatorPolicy: DiscriminatorPolicy? { get set }
    
    var stampsHaveBeenDiscriminated: Bool { get set }
    
    mutating func setDiscriminatorPolicy( discriminatorPolicy: DiscriminatorPolicy )
    
    func discriminateStamps(  )
    
}

extension HasDiscriminatorPolicy {
    
    mutating func setDiscriminatorPolicy( discriminatorPolicy: DiscriminatorPolicy ) {
        
        self.discriminatorPolicy = discriminatorPolicy
    }
    
}

//protocol HasSelectors: Codable {
//    
//    associatedtype SelectableRecord where SelectableRecord: HasSelectors
//    
//    var selectorPolicy: SelectorPolicy? { get set }
//    
//    var stampsHaveBeenSelected: Bool { get set }
//    
//    mutating func setSelectorPolicy( selectorPolicy: SelectorPolicy )
//    
//    func selectStamps(  )
//    
//}
//
//extension HasSelectors {
//    
//    mutating func setSelectorPolicy( selectorPolicy: SelectorPolicy ) {
//        
//        self.selectorPolicy = selectorPolicy
//    }
//    
//}
