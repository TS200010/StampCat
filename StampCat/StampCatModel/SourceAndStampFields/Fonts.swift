//
//  Fonts.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum fonts: String, EnumAccessible {
    
    typealias T = Self
    
    case unset    = "Unset"
    case matthews = "Matthews"
    case garamond = "Garamond"
}

extension fonts { init(){ self = .unset } }

extension fonts: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension fonts {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension fonts {
    static func createEnum( from: String ) -> fonts {
        switch from {
        case "MATTHEWS": return .matthews
        case "GARAMOND": return .garamond
        default:         return .unset
        }
    }
    
    static func create() -> fonts {
        return .unset
    }
}
