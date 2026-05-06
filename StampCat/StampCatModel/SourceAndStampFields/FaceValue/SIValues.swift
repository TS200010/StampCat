//
//  SIValues.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/07/2023.
//

import Foundation

enum SIValues: String, CaseIterable, CompactCodeableEnum, HasOrdinalValue, Codable {
    typealias T = Self
    
    case unset = "Unset"
    case europe = "Europe"
    case europe20g = "Europe 20g"
    case europe40g = "Europe 40g"
    case postcard = "Postcard"
    case worldwide20g = "World 20g"
    case worldwide40g = "World 40g"
    case specialDelivery100g = "Special 100g"
    case specialDelivery500g = "Special 500g"
}

extension SIValues { init(){ self = .unset } }

extension SIValues {
    static func createEnum( from: String ) -> SIValues {
        switch from {
        case "EUROPE": return .europe
        case "EUROPE20G": return .europe20g
        case "EUROPE-20G": return .europe20g
        case "EUROPE40G": return .europe40g
        case "EUROPE-40G": return .europe40g
        case "POSTCARD": return .postcard
        case "WORLDWIDE20G": return .worldwide20g
        case "WORLDWIDE-20G": return .worldwide20g
        case "WORLD20G": return .worldwide20g
        case "WORLD-20G": return .worldwide20g
        case "WORLDWIDE40G": return .worldwide40g
        case "WORLDWIDE-40G": return .worldwide40g
        case "WORLD40G": return .worldwide40g
        case "WORLD-40G": return .worldwide40g
        case "SPECIALDELIVERY100G": return .specialDelivery100g
        case "SPECIALDELIVERY-100G": return .specialDelivery100g
        case "SPECIAL100G": return .specialDelivery100g
        case "SPECIAL-100G": return .specialDelivery100g
        case "SPECIALDELIVERY500G": return .specialDelivery500g
        case "SPECIALDELIVERY-500G": return .specialDelivery500g
        case "SPECIAL500G": return .specialDelivery500g
        case "SPECIAL-500G": return .specialDelivery500g
            
        default:return.unset
        }
    }
}

// MARK: *** CustomStringconvertible conformance
extension SIValues: CustomStringConvertible {
    var description: String { get {
        return rawValue
    }}
}

// MARK: *** Customised Compact Coding implementation
extension SIValues {
    var compactCodedSI: UInt64 { get {
        var ccvWIP: UInt64 = 0
        // FIXME: Start of Hack - caused by multiple sources of the truth
            let d = denominations.si
            ccvWIP.setBits( mask: denominations.mask, newValue: d.getOrdinalValue )
            let c = currencies.decimal
            ccvWIP.setBits( mask: currencies.mask, newValue: c.getOrdinalValue )
        // End of Hack
        ccvWIP.setBits( mask: FaceValue.mask, newValue: self.getOrdinalValue )
        return ccvWIP
    }}
}
