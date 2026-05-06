//
//  ValueShape.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum valueShapes: String, EnumAccessible {
    
    typealias T = Self
    
    case unset       = "Unset"
    case thick       = "Thick"
    case thin        = "Thin"
    case large       = "Large"
    case notRelavent = "Not Relavent"
}

extension valueShapes { init(){ self = .unset } }

extension valueShapes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension valueShapes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension valueShapes {
    static func createEnum( from: String ) -> valueShapes {
        switch from {
        case "THICK":         return .thick
        case "THIN":          return .thin
        case "LARGE":         return .large
        case "NOT-RELAVENT":  return .notRelavent
        case "NOTRELAVENT":   return .notRelavent
        default:      return .unset
        }
    }
}
