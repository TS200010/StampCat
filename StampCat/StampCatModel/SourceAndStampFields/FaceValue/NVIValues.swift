//
//  NVIValues.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/07/2023.
//

import Foundation

enum NVIValues: String, CaseIterable, CompactCodeableEnum, HasOrdinalValue, Codable {
    typealias T = Self
    
    case unset       = "Unset"
    case first       = "First"
    case second      = "Second"
    case firstLarge  = "First Large"
    case secondLarge = "Second Large"
}

extension NVIValues { init(){ self = .unset } }

extension NVIValues {
    static func createEnum( from: String ) -> NVIValues {
        switch from {
        case "FIRST":        return .first
        case "SECOND":       return .second
        case "FIRSTLARGE":   return .firstLarge
        case "SECONDLARGE":  return .secondLarge
        case "FIRST-LARGE":  return .firstLarge
        case "SECOND-LARGE": return .secondLarge
        default:return.unset
        }
    }
}

// MARK: *** CustomStringconvertible conformance
extension NVIValues: CustomStringConvertible {
    var description: String { get {
        return rawValue
    }}
}

// MARK: *** Customised Compact Coding implementation
extension NVIValues {
    var compactCodedNVI: UInt64 { get {
        var ccvWIP: UInt64 = 0
        // FIXME: Start of Hack - caused by multiple sources of the truth
            let d = denominations.nvi
            ccvWIP.setBits( mask: denominations.mask, newValue: d.getOrdinalValue )
            let c = currencies.decimal
            ccvWIP.setBits( mask: currencies.mask, newValue: c.getOrdinalValue )
        // End of Hack
        ccvWIP.setBits( mask: FaceValue.mask, newValue: (self as (any HasOrdinalValue)).getOrdinalValue )
        return ccvWIP
    }}
}
