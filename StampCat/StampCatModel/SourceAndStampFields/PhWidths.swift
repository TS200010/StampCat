//
//  PhWidths.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/07/2023.
//

import Foundation

enum phWidths: String, EnumAccessible {
    
    typealias T = Self
    
    case unset          = "Unset"
    case width4mm       = "4mm"
    case width45mm      = "4.5mm"
    case width75mm      = "7.5mm"
    case width8mm       = "8mm"
    case width9mm       = "9mm"
    case width95mm      = "9.5mm"
    case width135mm     = "13.5mm"
    case allOver        = "All Over"
    case notRelavent    = "Not Relavent"
}

extension phWidths { init(){ self = .unset } }

extension phWidths: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension phWidths {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension phWidths {
    static func createEnum( from: String ) -> phWidths {
        switch from {
            case "0mm":             return .notRelavent
            case "4mm":             return .width4mm
            case "4.5mm":           return .width45mm
            case "7.5mm":           return .width75mm
            case "8mm":             return .width8mm
            case "9mm":             return .width9mm
            case "9.5mm":           return .width95mm
            case "13.5mm":          return .width135mm
            case "ALL-OVER":        return .allOver
            case "ALLOVER":         return .allOver
            case "NOT-RELAVENT":    return .notRelavent
            case "NOTRELAVENT":     return .notRelavent
            default:                return .unset
        }
    }
}

// TODO: This needs implementing when we get to variaties
enum bandVariety {
    case normal
    case offset
    case missing
}
