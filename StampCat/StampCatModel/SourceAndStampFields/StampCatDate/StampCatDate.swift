//
//  StampCatDate.swift
//  StampCat
//
//  Created by Anthony Stanners on 10/06/2023.
//

import Foundation

enum StampCatDate: Equatable /*, HasMask, EnumAccessible, CompactCodeable*/, Codable, Hashable {
    case unset(String)
    case issueDate(BaseDate)
    case withdrawalDate(BaseDate)
    case barCodeDate(BaseDate)
    case notRelavent
}

// MARK: *** Initialiser
extension StampCatDate {
    init(){
        self = .unset( gUnset )
    }
}

// MARK: *** IsSet()Bool
extension StampCatDate {
    func isSet() -> Bool {
        if case .unset = self { return false }
        return true
    }
}


// MARK: *** Customised HasMask implementation
extension StampCatDate {
    var mask: UInt64{ get {
        switch self{
        case .unset(_):
            return 0
        case .issueDate(_):
            return StampCatDate.issueDateMask
        case .withdrawalDate(_):
            return StampCatDate.withdrawalDateMask
        case .barCodeDate(_), .notRelavent:
            assert(false) // Barcode date compact coding is not implemented.
            return 0
        }
    }}
}

// MARK: *** CustomStringconvertible conformance
extension StampCatDate: CustomStringConvertible{
    var description: String { get {
        switch self {
        case .unset(_):
            return gUnset
        case .issueDate( let v ):
            return v.description
        case .withdrawalDate( let v ):
            return v.description
        case .barCodeDate( let v ):
            return v.description
        case .notRelavent:
            return "Not Relavent"
        }
    }}
    
    func asString() -> String {
        return description
    }
    
    static func createIssueDateFromUInts( day: UInt, month: UInt, year: UInt ) -> StampCatDate {
        let idX = BaseDate.createDateFromUInts(day: day, month: month, year: year)
        return .issueDate( idX )
    }
    static func createWithdrawalDateFromUInts( day: UInt, month: UInt, year: UInt ) -> StampCatDate {
        let idX = BaseDate.createDateFromUInts(day: day, month: month, year: year)
        return .withdrawalDate( idX )
    }
    static func createBarCodeDateFromUInts( day: UInt, month: UInt, year: UInt ) -> StampCatDate {
        let idX = BaseDate.createDateFromUInts(day: day, month: month, year: year)
        return .barCodeDate( idX )
    }
}

// MARK: *** CompactCoded conformance (cannot overide defaults so Protocol not mentioned
extension StampCatDate {
    var compactCodedValue: UInt64 { get {
        switch self {
        case .unset(_):
            return 0
        case .issueDate( let v ):
            var y: UInt64 = 0
            // Get compactCodedDate in most right position (default for issueDate)
            y.setBits(mask: Self.issueDateMask, newValue: v.compactCodedDate)
            return y
        case .withdrawalDate( let v ):
            var y: UInt64 = 0
            // Get compactCodedDate in most right position (default for issueDate)
            y.setBits(mask: Self.withdrawalDateMask, newValue: v.compactCodedDate )
            // Set it in the correct position for
            return y
        case .barCodeDate(_), .notRelavent:
            assert(false) // Barcode date compact coding is not implemented.
            return 0
                
        }
    }}
    
    static func reCreateIssueDateFromCompactCode( val: UInt64 ) -> StampCatDate {
        let day = UInt( val.getBits(mask: scDay.mask) )
        let month = UInt( val.getBits(mask: scMonth.mask) )
        let year = UInt( val.getBits(mask: scYear.mask) )
        return .issueDate( BaseDate.createDateFromUInts(day: day, month: month, year: year) )
    }
    
    static func reCreateWithdrawalDateFromCompactCode( val: UInt64 ) -> StampCatDate {
//        let bitsToShift = (ffsll(Int64( StampCatDate.withdrawalDateMask ))-1)
        let val2 = val >> (ffsll(Int64( StampCatDate.withdrawalDateMask ))-1)
        let day = UInt( val2.getBits(mask: scDay.mask) )
        let month = UInt( val2.getBits(mask: scMonth.mask) )
        let year = UInt( val2.getBits(mask: scYear.mask) )
        return .withdrawalDate( BaseDate.createDateFromUInts(day: day, month: month, year: year) )
    }
    
    static func reCreateBarCodeDateFromCompactCode( val: UInt64 ) -> StampCatDate {
        assert( false )
        return .barCodeDate( BaseDate.createDateFromUInts(day: 0, month: 0, year: 0) )
    }

}

// MARK: *** SetDateFromString(from:)Bool
extension StampCatDate {
    mutating func setIssueDateFromString( from: String ) -> Void {
        self = .issueDate( BaseDate.createDateFromString( from ) )
    }
    mutating func setWithdrawalDateFromString( from: String ) -> Void {
        self = .withdrawalDate( BaseDate.createDateFromString( from ) )
    }
    mutating func setBarCodeDateFromString( from: String ) -> Void {
        let value = from.trimmingCharacters(in: .whitespacesAndNewlines)
        switch value.uppercased() {
        case "NOT-RELAVENT", "NOTRELAVENT", "NOT RELAVENT":
            self = .notRelavent
        case "", gUnset.uppercased():
            self = .unset(gUnset)
        default:
            self = .barCodeDate(BaseDate.createDateFromString(value))
        }
    }
}
