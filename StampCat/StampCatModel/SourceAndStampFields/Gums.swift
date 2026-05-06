//
//  Gums.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/04/2023.
//

import Foundation

// The PVA term is confusing standing for both Polyvinyl Alcohol and Polyvinyl Acetate.
// "PVAl" (l=lay-flat) is used by Deegam for the Polyvinyl Alcohol gum and "PVAc"
// for Polyvinyl Acetate. These are the designations used in BS.3502.
// Gibbons uses "PVA" for Deegams "PVAl".

enum gums: String, EnumAccessible {
    
    typealias T = Self
    
    case unset        = "Unset"
    case ga           = "Gum Arabic"                // Gibbons Adminware Deegam
    case pva          = "Polyvinyl Acetate"         // Gibbons           Deegam
    case pvad         = "PVA with Dextrin"          // Gibbons Adminware Deegam
    case selfAdhesive = "Self Adhesive"             // Gibbons Adminware Deegam
                                                    // We use Gibbons / Adminware rather than Deegam
                                                    // No confusion for stamps just terminology
}

extension gums { init(){ self = .unset } }

extension gums: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension gums {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension gums {
    static func createEnum( from: String ) -> gums {
        switch from {
        case "SA":              return .selfAdhesive
        case "SELFADHESIVE":    return .selfAdhesive
        case "SELF-ADHESIVE":   return .selfAdhesive
        case "GA":              return .ga
        case "GUMARABIC":       return .ga
        case "GUM-ARABIC":      return .ga
        case "PVAD":            return .pvad
        case "PVAL":            return .pva
        case "PVA":             return .pva
        case "PVAC":            return .pva
        default:                return .unset
        }
    }
}

