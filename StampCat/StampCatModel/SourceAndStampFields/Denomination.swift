//
//  Denomination.swift
//  StampCat
//
//  Created by Anthony Stanners on 13/04/2023.
//

import Foundation

enum denominations: String, EnumAccessible {
    
    typealias T = Self
    
    case unset = "Unset"
    case vi    = "VI"          // Value Indicating
    case nvi   = "NVI"         // Non Value Indicating
    case si    = "SI"          // Service Inscribed
}

extension denominations { init(){ self = .unset } }

extension denominations: CustomStringConvertible {
    var description: String {
        switch self {
        case .unset:
            return self.rawValue
        case .vi:
            return "Value Indicated"
        case .nvi:
            return "No Value Indicated"
        case .si:
            return "Service Inscribed"
        }
    }
}

extension denominations {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension denominations {
    static func createEnum( from: String ) -> denominations {
        switch from {
        case "VI":  return .vi
        case "NVI": return .nvi
        case "SI":  return .si
        default:    return .unset
        }
    }
}


