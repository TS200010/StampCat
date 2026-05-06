//
//  PatternType.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/10/2023.
//

import Foundation


// MARK: --- PatternTyoe
enum PatternType: Hashable, Codable {
    
    case fixedString
    case shortDescription
    case sequence
    case fixedInteger
    case faceValue
}


extension PatternType: CustomStringConvertible {

    // MARK: --- CustomStringConvertible conformance
    var description: String { get {
        switch self {

        case .fixedString:
            return "Fixed String"
            
        case .shortDescription:
            return "Assigned String"
            
        case .sequence:
            return "Sequence"
            
        case .fixedInteger:
            return "Integer"
            
        case .faceValue:
            return "Face Value"
        }
    }}
}


