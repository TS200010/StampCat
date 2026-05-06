//
//  DOP.swift
//  StampCat
//
//  Created by Anthony Stanners on 26/12/2023.
//

import Foundation

// NOT RELAVENT for litho and Intaglio

enum dops: String, EnumAccessible {
    
    typealias T = Self
    
    case unset       = "Unset"
    case dopU        = "Up"
    case dopD        = "Down"
    case dopL        = "Left"
    case dopR        = "Right"
    case dopUD       = "Up or Down"
    case dopLR       = "Left or Right"
    case notRelavent = "Not Relavent"
}

extension dops { init(){ self = .unset } }

extension dops {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension dops: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension dops {
    static func createEnum( from: String ) -> dops {
        switch from {
        case "UP":           return .dopU
        case "DOWN":         return .dopD
        case "LEFT":         return .dopL
        case "RIGHT":        return .dopR
        case "UP-DOWN":      return .dopUD
        case "LEFT-RIGHT":   return .dopLR
        case "NOT-RELAVENT": return .notRelavent
        case "NOTRELAVENT":  return .notRelavent
        default:             return .unset
        }
    }
}





