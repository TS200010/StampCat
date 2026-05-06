//
//  Papers.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/04/2023.
//

import Foundation

// FIXME: 
// This section on Papers is confusing and would be difficult to use reliably as an identification aid.
// There are slightly different interpretations that need sorting out
//

enum papers: String, EnumAccessible {
    
    typealias T = Self
    
    case unset       = "Unset"
    case acp         = "Advanced Coated Paper"                  // Gibbons,         Adminware   Deegam
    case contractors = "Contractors Paper"                      //                  Adminware
    case fcp         = "Flourescent Coated Paper"               // Gibbons          Adminware   Deegam
    case lowoba      = "Low OBA Paper"                          //                              Deegam
    case ocp         = "Original Coated Paper"                  // Gibbons          Adminware   Deegam
    case ofnp        = "OBA-free Non-phosphorised Paper"        // Gibbons (NFCP)   Adminware   Deegam
    case ofnpCream   = "Cream OBA-free Non-phosphorised Paper"  // *** from DB(20)26 Booklet
    case ofpp        = "OBA-free Phosphorised Paper"            //                  Adminware   Deegam
    case pcp         = "Phosphor Coated Paper"                  //                  Adminware   Deegam
    case pcp1        = "Phosphor Coated Paper (dull)"           //                  Adminware   Deegam
    case pcp2        = "Phosphor Coated Paper (shiny)"          //                  Adminware   Deegam
    case pop         = "Post Office Paper"                      //                  Adminware
    case ppp         = "Preprinted Phosphor Paper"              //                  Adminware

}

extension papers { init(){ self = .unset } }

extension papers: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension papers {
    func isSet() -> Bool {
        return self != .unset
    }
}

// TODO: CHeck these conditions are correct... used in error checking heuristics in semantics
extension papers {
    func mayHavePhBands() -> Bool {
        
        return !( self == .acp || self == .lowoba || self == .ofpp )
    }
}

extension papers {
    static func createEnum( from: String ) -> papers {
        switch from {
        case "ACP":         return .acp
        case "CONTRACTORS": return .contractors
        case "FCP":         return .fcp
        case "LOWOBA":      return .lowoba
        case "NFCP":        return .ofnp        // Gibbons: Non Flourescent Coated Paper
        case "OCP":         return .ocp
        case "OFNP":        return .ofnp
        case "OFNP-CREAM":  return .ofnpCream
        case "OFPP":        return .ofpp
        case "PCP":         return .pcp
        case "PCP1":        return .pcp1
        case "PCP2":        return .pcp2
        case "POP":         return .pop
        case "PPP":         return .ppp
        default:            return .unset
        }
    }
}
