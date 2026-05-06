//
//  RegionalSymbolType.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum regionalSymbolTypes: String, EnumAccessible {
    
    typealias T = Self
    
    case unset = "Unset"
    case type1 = "Type 1"
    case type2 = "Type 2"
    case notRelavent = "Not Relavent"
}

extension regionalSymbolTypes { init(){ self = .unset } }

extension regionalSymbolTypes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension regionalSymbolTypes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension regionalSymbolTypes {
    static func createEnum( from: String ) -> regionalSymbolTypes {
        switch from {
        case "TYPE-1":          return .type1
        case "TYPE-2":          return .type2
        case "NOT-RELAVENT":    return .notRelavent
        case "NOTRELAVENT":     return .notRelavent
        default:                return .unset
        }
    }
}
