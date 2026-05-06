//
//  ScreenedValues.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/06/2023.
//

import Foundation


enum screenedValues: String, EnumAccessible {
    
    typealias T = Self
    
    case unset       = "Unset"
    case screened    = "Screened"
    case notScreened = "Not Screened"
    case notRelavent = "Not Relavent"
}

extension screenedValues { init(){ self = .unset } }

extension screenedValues: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension screenedValues {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension screenedValues {
    static func createEnum( from: String ) -> screenedValues {
        switch from {
        case "SCREENED":        return .screened
        case "YES":             return .screened
        case "NOTSCREENED":     return .notScreened
        case "NOT-SCREENED":    return .notScreened
        case "NO":              return .notScreened
        case "NOT-RELAVENT":    return .notRelavent
        case "NOTRELAVENT":     return .notRelavent
        default:               return.unset
        }
    }
}
