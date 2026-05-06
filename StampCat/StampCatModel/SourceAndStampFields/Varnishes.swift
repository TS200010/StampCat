//
//  Varnish.swift
//  StampCat
//
//  Created by Anthony Stanners on 25/04/2023.
//

import Foundation

enum varnishes: String, EnumAccessible {
    
    typealias T = Self

    case unset          = "Unset"
    case none           = "No Varnish"
    case allOver        = "All Over Varnish"
    case underPB2mm     = "2mm Under Bands"
    case underPB4mm     = "4mm Under Bands"
    case notRelavent    = "Not Relavent"
}

extension varnishes { init(){ self = .unset } }

extension varnishes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension varnishes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension varnishes {
    static func createEnum( from: String ) -> varnishes {
        switch from {
        case "NONE":            return .none
        case "ALLOVER":         return .allOver
        case "ALL-OVER":        return .allOver
        case "AllOver":         return .allOver
        case "All-Over":        return .allOver
        case "UNDERPB-2MM":     return .underPB2mm
        case "UnderPB-2mm":     return .underPB2mm
        case "UNDERPB-4MM":     return .underPB4mm
        case "UnderPB-4mm":     return .underPB4mm
        case "NOT-RELAVENT":    return .notRelavent
        case "NOTRELAVENT":     return .notRelavent
        default:                return .unset
        }
    }
}
