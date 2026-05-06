//
//  PatternData.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/10/2023.
//

import Foundation

// As we cannot have enums with associated values as tags in SwiftUI,
// ... we need another enum to track PatternType
//
// This enum has to have the same cases as PatternType

enum PatternData: CustomStringConvertible, Hashable, Codable {
    
    case fixedString(String)
    case shortDescription( EnumAccessibleFieldID )
    case sequence(SeqElement)
    case integer(Int)
    case faceValue(FaceValue)
    
    var description: String { get {
        switch self{
        case .fixedString( let s ):
            return s
            
        case .shortDescription( let s ):
            return s.description
            
        case .sequence( let seq ):
            return seq.description
            
        case .integer( let i ):
            return String(i)
            
        case .faceValue( let fv ):
            return fv.description
        }
    }}
    
    var decoratedDescription: String { get {
        switch self {
        case .fixedString:
            return "F"
            
        case .shortDescription:
            return "S"
            
        case .sequence:
            return "1"
            
        case .integer:
            return "2"
            
        case .faceValue:
            return "£"
        }
    }}
}

