//
//  PhInks.swift
//  StampCat
//
//  Created by Anthony Stanners on 20/06/2023.
//

import Foundation

// https://www.gbps.org.uk/displays/britains-marvelous-machins/synopsis.pdf

// Different designations exist..
//
// Gibbons:
// B1   BluishGreen     Lettalite         To 1961 (Not actually used on Machins)
// B2   BrightBlue      Lettalite         From 1961 to 1966 (Not actually used on Machins)
// B3   Violet          Lettalite         From 1965
// NPI  Violet          New Phosphor Ink  This is MCC and Deegam Type A. Harrisons called it B8.
// y    Violet + Yellow Flourescence      From 1991 (C = Cartax)
// b    Violet + Blue Flourescence        From 1995
// Also documents Novaglow used on 38p Enschede
// Also documents Green Phosphor on 2 1/2p in 1972
//
// Deegam:
// Same phosphors/flourescants as Gibbons but uses different terms as below
// A    Violet          (harder to see without a UV Lamp)
// AY   Violet  + Yellow Flourescence
// AB   Violet  + Blue Flourescence
// Also documents a further distinction A2Y and A2B. A2Y was on 38p Enschede.
// A2B does not seem to be determinable when examining individual stamps.
// Also documents an AY3
//
// Machin Collectors Club (MCC):
// B3   Violet                              From 1967 to 1993
// A    Violet (Lower daylight visibility)  From 1987
// C    Violet + Yellow Flourescence        From 1993
//      Violet + Blue Flourescence          From 1995
//
// JET Phosphor (B3 Variety)= Some sources document this as an error, others (Deegam) as intentionl.
// this is treated as if it were an intentional variety so we sill do so here
//
// SUMMARY
// -------
//                          Gibbons         Deegam          MCC
//                          -------         ------          ---
// Violet                   B3              B3              B3
// Violet (GreenishYellow)  ?               JET             JET
// Violet (faint)           NPI             A               A
// Violet + Yellow Flour    C               AY              C
// Violet + Blue Flour      -               AB              -
//
//
// Use Gibbons and MCC designations adding type D for Violet + Blue Flourescence
// Unless we find a more recent designation

enum phInks: String, EnumAccessible {
    
    typealias T = Self
    
    case unset          = "Unset"
    case typeB1         = "Blue(B1)"            // Not used on Machins
    case typeB2         = "Green(B1)"           // Used on 2 1/p in 1972
    case typeB3         = "Violet(B3)"
    case typeA          = "Violet(A)"
    case typeC          = "Violet(A)+YellFlor"
    case typeD          = "Violet(A2)+BlueFlor"
    case typeAB         = "AB name tbd"
    case typeA2B        = "BrightViolet+BlueFlor"
    case typeAY         = "Violet+YellFlor"
    case typeAY2        = "Violet(x)+YellFlor"
    case typeD2         = "LightBlue and Afterglow(D2)" // Where did this come from!
    case typeJet        = "GreenishYellow(JET)" // Used in 1973 on a number of stamps
    case notRelavent    = "Not Relavent"
    case none           = "None"
}

extension phInks { init(){ self = .unset } }

extension phInks: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension phInks {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension phInks {
    static func createEnum( from: String ) -> phInks {
        switch from {
            
//        case "VIOLET": return .typeB3
            
        case "VIOLET":              return .typeA
        case "PH-A":                return .typeA
        case "A":                   return .typeA
                
        case "GREEN":               return .typeB1
        case "PH-B1":               return .typeB1
        case "B1":                  return .typeB1
                
//        case "BLUE":               return .typeB2
        case "PH-B2":               return .typeB2
        case "B2":                  return .typeB2
                
        case "PH-B3":               return .typeB3
        case "B3":                  return .typeB3
                
        case "YELLOW":              return .typeC
        case "YELLOWGREEN":         return .typeC
        case "YELLOW-GREEN":        return .typeC
        case "PH-C":                return .typeC
                
        case "BLUE":                return .typeD
        case "LIGHTBLUE":           return .typeD
        case "LIGHT-BLUE":          return .typeD
        case "PH-D":                return .typeD
                
        case "LIGHTBLUE-AFTERGLOW": return .typeD2
        case "PH-D2":               return .typeD2
                
        case "AB":                  return .typeAB
        case "A2B":                 return .typeA2B
        case "AY":                  return .typeAY
        case "AY2":                 return .typeAY2
                
        case "GREENISHYELLOW":      return .typeJet
        case "GREENISH-YELLOW":     return .typeJet
        case "JET":                 return .typeJet
                
        case "NONE":                return .none
        case "NOT-RELAVENT":        return .notRelavent
        case "NOTRELAVENT":         return .notRelavent
            
        default:                    return .unset
        }
    }
}

