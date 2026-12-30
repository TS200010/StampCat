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

// MARK: - Compact date coding
extension StampCatDate {
    // Zero means unset. All ones has month 15, so it cannot be a calendar date.
    private static let notRelaventCode: UInt64 = 0xFFFFF

    var compactCodedValue: UInt64 {
        switch self {
        case .unset: return 0
        case .notRelavent: return Self.notRelaventCode
        case .issueDate(let date), .withdrawalDate(let date), .barCodeDate(let date):
            return date.compactCodedDate
        }
    }

    private static func decodeDate(_ value: UInt64, as wrap: (BaseDate) -> StampCatDate) -> StampCatDate {
        guard value != 0 else { return StampCatDate() }
        return wrap(BaseDate.createDateFromUInts(
            day: UInt(value.getBits(mask: scDay.mask)),
            month: UInt(value.getBits(mask: scMonth.mask)),
            year: UInt(value.getBits(mask: scYear.mask))
        ))
    }

    static func reCreateIssueDateFromCompactCode(val: UInt64) -> StampCatDate {
        decodeDate(val, as: Self.issueDate)
    }

    static func reCreateWithdrawalDateFromCompactCode(val: UInt64) -> StampCatDate {
        decodeDate(val, as: Self.withdrawalDate)
    }

    static func reCreateBarCodeDateFromCompactCode(val: UInt64) -> StampCatDate {
        if val == notRelaventCode { return .notRelavent }
        return decodeDate(val, as: Self.barCodeDate)
    }
}

// MARK: *** SetDateFromString(from:)Bool
extension StampCatDate {
    mutating func setIssueDateFromString( from: String ) -> Void {
        guard let date = BaseDate.parseIssueDate(from) else {
            self = .unset(gUnset)
            StampCatApp.gGlobalAlert.publish(alert: "Invalid issue date '\(from)'.", type: .error)
            return
        }
        self = .issueDate(date)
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
