//
//  Portraits.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum portraits: String, EnumAccessible {
    
    typealias T = Self
    
    case unset  = "Unset"
    case preEME = "Pre EME"
    case EME    = "EME"
}

extension portraits { init(){ self = .unset } }

extension portraits: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension portraits {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension portraits {
    static func createEnum( from: String ) -> portraits {
        switch from {
        case "PRE-EME", "PREEME": return .preEME
        case "EME":     return .EME
        default:        return .unset
        }
    }
}
