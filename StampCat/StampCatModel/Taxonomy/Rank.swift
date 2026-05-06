//
//  Rank.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/10/2023.
//

import Foundation

//extension [ Rank ] {
//    public subscript(id: Element.ID) -> Element? {
//        first { $0.id == id }
//    }
//}

// MARK: --- SCRank
struct Rank: Identifiable, Equatable, Codable {
     
    var leftSeparator  = Separator.space
    var rightSeparator = Separator.space
    
    var features: [ EnumAccessibleFieldID ] = []
    var pattern =  Pattern(patternType: .fixedInteger, patternData: .integer( 1 ))
    
//    static let def1: Rank = Rank(leftSeparator: .space, rightSeparator: .space, features: [.aliases], pattern: Pattern(from: <#Decoder#>))
    
    // MARK: --- Initialisers
//    init(leftSeparator: Separator, rightSeparator: Separator, features: [ EnumAccessibleFieldID ], pattern: Pattern ){
//        self.leftSeparator = leftSeparator
//        self.rightSeparator = rightSeparator
//        self.features = features
//        self.pattern = pattern
//    }
    
    // MARK: --- Identifiable
    var id = UUID()
    
    func dump() {
        print("\(id)")
        print("\(leftSeparator) \(pattern) \(rightSeparator)")
        print("\(features)")
    }
    
    func isEqualTo(_ other: Rank) -> Bool {
        return self.features == other.features && self.pattern == other.pattern
    }
    
    func isValid() -> Bool {
        return pattern.isValid()
    }
}


extension Rank: CustomStringConvertible{
    
    var decoratedDescription: String { get {
        
        return leftSeparator.decoratedDescription + pattern.decoratedDescription + rightSeparator.decoratedDescription
    }}
    
    var description: String { get {
        
        return leftSeparator.description + pattern.description + rightSeparator.description
    }}
}


