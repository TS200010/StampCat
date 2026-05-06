//
//  ValuePositionsVertical.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum valuePositionsVertical: String, EnumAccessible {
    typealias T = Self
    
    case unset  = "Unset"
    case high   = "High"
    case middle = "Middle"
    case low    = "Low"
}

extension valuePositionsVertical { init(){ self = .unset } }

extension valuePositionsVertical: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension valuePositionsVertical {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension valuePositionsVertical {
    static func createEnum( from: String ) -> valuePositionsVertical {
        switch from {
        case "HIGH":    return .high
        case "MIDDLE":  return .middle
        case "LOW":     return .low
        default:        return .unset
        }
    }
}
