//
//  Currencies.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/04/2023.
//

import Foundation

enum currencies: String, EnumAccessible  {
    
    typealias T = Self
    
    case unset = "Unset"
    case lsd = "£sd"
    case decimal = "£p"
}

extension currencies { init(){ self = .unset } }

extension currencies: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension currencies {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension currencies {
    static func createEnum( from: String ) -> currencies {
        switch from {
        case "LSD": return .lsd
        case "DECIMAL": return .decimal
        default:return.unset
        }
    }
}
