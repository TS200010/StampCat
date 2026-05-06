//
//  PrintingMethods.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/04/2023.
//

import Foundation

// The terminology for "gravure" is not used consistently. "Photogravure" and "Gravure" are used
// interchangably by philatelists. EME (even though it is a gravure process) is separately called out.

// FIXME: Intaglio (Recess) ... where is this?

enum printingMethods: String, EnumAccessible {
    
    typealias T = Self
    
    case unset          = "Unset"
    case embossed       = "Embossed"
    case engraved       = "Engraved"
    case letterpress    = "Letterpress"
    case lithography    = "Lithography"
    case photogravure   = "Photogravure"
    case eme            = "EME"
}

extension printingMethods { init(){ self = .unset } }

extension printingMethods: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension printingMethods {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension printingMethods {
    static func createEnum( from: String ) -> printingMethods {
        switch from {
        case "EMBOSSED":        return .embossed
        case "ENGRAVED":        return .engraved
        case "LETTERPRESS":     return .letterpress
        case "LITHOGRAPHY":     return .lithography
        case "LITHO":           return .lithography
        case "GRAVURE":         return .photogravure
        case "PHOTOGRAVURE":    return .photogravure
        case "EME":             return .eme
        default:                return .unset
        }
    }
}
