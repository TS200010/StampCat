//
//  ValuePositionsHorizontal.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum valuePositionsHorizontal: String, EnumAccessible {
    
    typealias T = Self
    
    case unset  = "Unset"
    case left   = "Left"
    case middle = "Middle"
    case right  = "Right"
}

extension valuePositionsHorizontal { init(){ self = .unset } }

extension valuePositionsHorizontal: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension valuePositionsHorizontal {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension valuePositionsHorizontal {
    static func createEnum( from: String ) -> valuePositionsHorizontal {
        switch from {
        case "LEFT":    return .left
        case "MIDDLE":  return .middle
        case "RIGHT":   return .right
        default:        return .unset
        }
    }
}
