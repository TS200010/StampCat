//
//  Pattern.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/10/2023.
//

import Foundation

// A Pattern defines how a Rank is interpreted within the Taxonomy
//
// Each Rank has one or more Features (fields) associated with it.
//
// A Rank is represented by one of the following Patterns:
//
// A: As a "Fixed String" - a fixed string defined when Pattern is created.
//    No Features are processed
//    EG The Pattern always returns "Litho"
//
// B: As s "Assigned String" - a string determined by the value of a specific Field
//    The Field will have a property that returns the value to substitute.
//    EG The Pattern returns "W" when the stamp is a regional Welsh tamp
//
// C: As a "Sequence" - an value determined by a sequence. All stamps with the same values
//    determined by the Features for the Pattern are considered a sequence.
//    The order of the sequence is the sort order of the Features.
//    EG The Pattern will return a sequence of numbers, one for each unique combination of the Ranks Features
//        ... ordered in the Sort Order
//
// D: As an "Integer" - an integer determined when the pattern is created.
//    This is somewhat redundant as a FixedString could be used to the same effect.
//    EG The Pattern always returns 42
//
// This list ie extended with domain specific Patterns
//
// E: As a "Face Value" - a String determined by a FaceValue.
//    May only be used on the FaceValue field.
//    Several formats of FaceValue are offered:
//      - £1.00 - 100
//      - £1.00 - 1000
//      - £1.00
//          ... list to be established
//

// MARK: --- Pattern
struct Pattern: CustomStringConvertible, Hashable, Codable {
    
    var patternType: PatternType {
        didSet {
//            print("patternType didSet patternType \(patternType) patternData was \(patternData)")
            
            switch patternType {
                
            case .fixedString:
                patternData = .fixedString("A")
              
//                We need to rename this as ShortDexcription or something.
//                We will also need to be able to override it. Gibbons uses weird
//                codes that we need to be able to simulate ... even though
//                we have no chance of actually replicating Gibbons.
                
            case .shortDescription:
                patternData = .shortDescription( .empty )
                
            case .sequence:
                patternData = .sequence(  SeqElement() )
                
            case .fixedInteger:
                patternData = .integer( 42 )
                
            case .faceValue:
                patternData = .faceValue( FaceValue() )
            }
        }
    }
    
    var patternData: PatternData {
        didSet{
//            print("patternData didSet \(patternData)")
        }
    }
    
    // MARK: --- Hashable conformance
    static func == (lhs: Pattern, rhs: Pattern) -> Bool {
        
        lhs.patternData == rhs.patternData
    }
    
    
    func isValid() -> Bool {
        // TODO: Sort this out, it shouldn't be a runtime check anyway
//        if PatternData.allCases.count != PatternType.allCases.count {
//            return false
//        }
        return true
    }
    
    
    // MARK: --- CustomStringConvertible conformance
    var description: String { get {

        return patternData.description
    }}
    
    
    var decoratedDescription: String { get {

        return patternData.decoratedDescription
    }}
}
