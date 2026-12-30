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
        guard let date = BaseDate.validated(day: day, month: month, year: year) else { return StampCatDate() }
        return .issueDate(date)
    }
    static func createWithdrawalDateFromUInts( day: UInt, month: UInt, year: UInt ) -> StampCatDate {
        guard let date = BaseDate.validated(day: day, month: month, year: year) else { return StampCatDate() }
        return .withdrawalDate(date)
    }
    static func createBarCodeDateFromUInts( day: UInt, month: UInt, year: UInt ) -> StampCatDate {
        guard let date = BaseDate.validated(day: day, month: month, year: year) else { return StampCatDate() }
        return .barCodeDate(date)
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
        guard value != 0, value <= notRelaventCode,
              let date = BaseDate.decodeCompact(value) else { return StampCatDate() }
        return wrap(date)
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

extension StampCatDate {
    enum Field: String {
        case issue = "ISSUEDATE"
        case withdrawal = "WITHDRAWALDATE"
        case barcode = "BARCODEDATE"

        init?(header: String) {
            switch header {
            case "ISSUE-DATE": self = .issue
            case "WITHDRAWAL-DATE": self = .withdrawal
            case "BARCODE-DATE": self = .barcode
            default: self.init(rawValue: header)
            }
        }

        func parse(_ text: String) -> StampCatDate? {
            let value = text.trimmingCharacters(in: .whitespacesAndNewlines)
            if self == .barcode && ["NOT-RELAVENT", "NOTRELAVENT", "NOT RELAVENT"].contains(value.uppercased()) {
                return .notRelavent
            }
            guard let date = BaseDate.parse(value) else { return nil }
            switch self {
            case .issue: return .issueDate(date)
            case .withdrawal: return .withdrawalDate(date)
            case .barcode: return .barCodeDate(date)
            }
        }
    }

    private mutating func setDate(_ text: String, field: Field) {
        let value = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if value.isEmpty || value.uppercased() == gUnset.uppercased() {
            self = StampCatDate()
        } else if let date = field.parse(value) {
            self = date
        } else {
            self = StampCatDate()
            StampCatApp.gGlobalAlert.publish(alert: "Invalid \(field.rawValue) '\(text)'.", type: .error)
        }
    }

    mutating func setIssueDateFromString(from text: String) { setDate(text, field: .issue) }
    mutating func setWithdrawalDateFromString(from text: String) { setDate(text, field: .withdrawal) }
    mutating func setBarCodeDateFromString(from text: String) { setDate(text, field: .barcode) }
}
