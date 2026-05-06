//
//  PhErrors.swift
//  StampCat
//
//  Created by Anthony Stanners on 27/12/2023.
//

import Foundation

enum phErrors: String, EnumAccessible {
    
    typealias T = Self
    
    case unset      = "Unset"
    case missing    = "Missing Ph"
}

extension phErrors { init(){ self = .unset } }

extension phErrors: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension phErrors {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension phErrors {
    static func createEnum( from: String ) -> phErrors {
        switch from {
        case "PHMISSING":    return .missing
        default:             return .unset
        }
    }
}
