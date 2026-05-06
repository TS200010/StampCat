//
//  HeadTypes.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/06/2023.
//

import Foundation

// Slightly different versions of Heads definitions
//
// Gibbons: (Lsd only at present)
// Head A: Flatter Base
// Head B: Curved Shadow
// Head B2: Lower in Frame
// Head B: Enschede: Solid hairline at back.
// Head C: 3D effect / Light Background ( 10d and 1/- only )
// Head D: C with Strengthened outlines
//
// Deegam: (Chapter 12)
// Head A1: Flatter Base, Pointed Bust point etc.
// Head A2: Flatter Base, Rounded Bust etc. Used for Lithographic printings
// Head A3: Flatter Base, Pointed Bust point, smaller, sharper etc. Used for first self-adhesives
// Head A4: Intaglio version
// Head B1: Similar to A1, Rounded Base. Used for Photogravure (Actually later than B2)
// Head B2: Lower in frame, other small differences.
// Head B3: B2 for Lithographic Printings
// Head B4H: Harrisons B1 used for EME
// Head B4Q: Questa B1
// Head B5D/Q: De La Rue and Questa version for Y2K NVI
// Head B5W: Walsalls version for Y2K NVI
// Head B6: Adapted B4 for Lithogaphic printings
// Head C1: Graduated background. Used for Photogravure printings
// Head C2: Graduated backgroind. Its C1 for Lithograhic printings
// Head D1: C1 with uniform background etc. Used for Photogravure printings
// Head D2: C1 with uniform background etc. Used for Lithographic printings
// Head E1(r): Derived from A. Used on 10 1/2p Regionals only
// Head E2: Derived from A with light background as overlay. Used for Lithographic printings
// Head F(r): Derived from C. Used on 11 1/2p Regionals and Scotland 22p Moss Green
// Head G(r): Derived from A with graduated background as overlay. Regionals 1982 - 1987.
//
// Deegam notes a reduced size version used where space was needed for A1, A2, B2, B4, C1, C2, E1, E2, F, G
//
// MCC/Stoneham:
// Head A: Flatter Base
// Head B: Curved Shadow
// Head B2: B with portrait set lower
// Head C: Graduated background
// Head C2: C with portrait set lower
//
// Summary:
// Gibbons and MCC/Stoneham are similar. Gibbons calls out the Enschede head, and Stoneham lowered
// portrait for type C2.
//
// Unless it becomes clear that there is value for discrimination in adding some of the details from
// Deegam, a Gibbons / Stoneham combination will be used for the time being
//

enum headTypes: String, EnumAccessible {
    
    typealias T = Self
    
    case unset  = "Unset"
    case typeA1 = "Type A1"
    case typeA2 = "Type A2"
    case typeA3 = "Type A3"
    case typeB1 = "Type B1"
    case typeB2 = "Type B2"
    case typeB3 = "Type B3"
    case typeC  = "Type C"
    case typeD  = "Type D"
}

extension headTypes { init(){ self = .unset } }

extension headTypes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension headTypes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension headTypes {
    static func createEnum( from: String ) -> headTypes {
        switch from {
        case "TYPEA1":  return .typeA1
        case "TYPEA2":  return .typeA2
        case "TYPEA3":  return .typeA3
        case "TYPEB1":  return .typeB1
        case "TYPEB2":  return .typeB2
        case "TYPEB3":  return .typeB3
        case "TYPEC":   return .typeC
        case "TYPED":   return .typeD
        case "TYPE-A1": return .typeA1
        case "TYPE-A2": return .typeA2
        case "TYPE-A3": return .typeA3
        case "TYPE-B1": return .typeB1
        case "TYPE-B2": return .typeB2
        case "TYPE-B3": return .typeB3
        case "TYPE-C":  return .typeC
        case "TYPE-D":  return .typeD
        default: return.unset
        }
    }
}
