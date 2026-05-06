//
//  Printers.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/04/2023.
//

import Foundation


enum printers: String, EnumAccessible {
    
    typealias T = Self
    
    case unset      = "Unset"
    case bradbury   = "Bradbury"
    case cartor     = "Cartor"
    case delarue    = "De La Rue"
    case enschede   = "Enschede"
    case harrison   = "Harrison"
    case questa     = "Questa"
    case waddington = "Waddington"
    case walsall    = "Walsall"
}

extension printers { init(){ self = .unset } }

extension printers: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension printers {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension printers {
    static func createEnum( from: String ) -> printers {
        switch from {
        case "BRADBURY":    return .bradbury
        case "CARTOR":      return .cartor
        case "DELARUE":     return .delarue
        case "ENSCHEDE":    return .enschede
        case "HARRISON":    return .harrison
        case "QUESTA":      return .questa
        case "WADDINGTON":  return .waddington
        case "WALSALL":     return .walsall
        default:            return .unset
        }
    }
}
