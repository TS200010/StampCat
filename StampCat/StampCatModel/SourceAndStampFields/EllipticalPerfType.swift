//
//  EllipticalPerfType.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/06/2023.
//

import Foundation

enum ellipticalPerfTypes: String, EnumAccessible  {
    
    typealias T = Self
    
    case unset       = "Unset"
    case rugbyBall   = "Rugby Ball"
    case sausage     = "Sausage"
    case notRelavent = "Not Relavent"
}

extension ellipticalPerfTypes { init(){ self = .unset } }

extension ellipticalPerfTypes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension ellipticalPerfTypes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension ellipticalPerfTypes {
    static func createEnum( from: String ) -> ellipticalPerfTypes {
        switch from {
        case "RUGBYBALL":       return .rugbyBall
        case "SAUSAGE":         return .sausage
        case "TYPE1":           return .rugbyBall
        case "TYPE2":           return .sausage
        case "TYPE-1":          return .rugbyBall
        case "TYPE-2":          return .sausage
        case "NOT-RELAVENT":    return .notRelavent
        case "NOTRELAVENT":     return .notRelavent
        default:                return .unset
        }
    }
}
