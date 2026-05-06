//
//  SecurityCodes.swift
//  StampCat
//
//  Created by Anthony Stanners on 08/05/2023.
//

import Foundation


enum securityCodes: String, EnumAccessible {
    
    typealias T = Self
    
    case unset          = "Unset"
    case present        = "Security Codes Present"
    case notPresent     = "No Security Codes"
    case notRelavent    = "Not Relavent"
}

extension securityCodes { init(){ self = .unset } }

extension securityCodes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension securityCodes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension securityCodes {
    static func createEnum( from: String ) -> securityCodes {
        switch from {
        case "YES":             return .present
        case "PRESENT":         return .present
        case "NO":              return .notPresent
        case "ABSENT":          return .notPresent
        case "NOT-RELAVENT" :   return .notRelavent
        case "NOTRELAVENT":     return .notRelavent
        default:                return .unset
        }
    }
}
