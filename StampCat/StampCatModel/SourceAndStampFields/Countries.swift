//
//  Countries.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/04/2023.
//

import Foundation


enum countries: String, EnumAccessible {
    
    typealias T = Self
//    typealias U = Self
    
    case unset = "Unset"
    case greatBritain = "Great Britain"
    case scotland = "Scotland"
    case isleOfMan = "Isle of Man"
    case wales = "Wales"
    case northernIreland = "Northern Ireland"
    
    static func create() -> countries {
        return .unset
    }
    
    var shortDescription: String { get {
        
        return countries.shortDescriptions[ self ] ?? "X"
    }}

}

// MARK: --- HasShortDescription Conformance
extension countries {
    static var shortDescriptions: [ Self : String ] = [
        .unset :          "U",
        .greatBritain:    "G",
        .scotland:        "S",
        .isleOfMan:       "I",
        .wales:           "W",
        .northernIreland: "N"]
}

extension countries{ init(){ self = .unset } }

extension countries: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension countries {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension countries {
    static func createEnum( from: String ) -> countries {
        switch from {
        case "GB": return .greatBritain
        case "GREATBRITAIN": return .greatBritain
        case "SCOTLAND": return .scotland
        case "IOM": return .isleOfMan
        case "ISLEOFMAN": return .isleOfMan
        case "NI": return .northernIreland
        case "NORTHERNIRELAND": return .northernIreland
        case "WALES": return .wales
        default:return.unset
        }
    }
}
