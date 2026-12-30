//
//  BaseDate.swift
//  StampCat
//
//  Created by Anthony Stanners on 17/07/2023.
//

import Foundation

struct BaseDate: Equatable, CustomStringConvertible, Codable, Hashable {
    
    private var day: UInt = 0
    private var month: UInt = 0
    private var year: UInt = 0
    
    static let catalogueYears: ClosedRange<UInt> = 1840...2199
    private static let twoDigitYearRange: ClosedRange<UInt> = 1967...2066
    private static let compactYearBase = catalogueYears.lowerBound - 1
    
    static let monthLookup: [ String: UInt ] = [
        "Jan":1, "Feb":2, "Mar":3, "Apr":4, "May":5, "Jun":6,
        "Jul":7, "Aug":8, "Sep":9, "Oct":10, "Nov":11, "Dec":12 ]
    
    // MARK: CustomStringConvertible conformance
    public var description: String {
        get {
            if year == 0 {
                return "Not Set"
            }
            var sWIP = "\(year)"
            if month != 0 {
                sWIP += "-\(month)"
            }
            if day != 0 {
                sWIP += "-\(day)"
            }
            return sWIP
        }
    }

    // One-based year index keeps year-only 1840 distinct from unset (zero).
    var compactCodedDate: UInt64 {
        guard Self.catalogueYears.contains(year) else { return 0 }
        var code: UInt64 = 0
        code.setBits(mask: scDay.mask, newValue: UInt64(day))
        code.setBits(mask: scMonth.mask, newValue: UInt64(month))
        code.setBits(mask: scYear.mask, newValue: UInt64(year - Self.compactYearBase))
        return code
    }

    static func decodeCompact(_ code: UInt64) -> BaseDate? {
        let day = UInt(code.getBits(mask: scDay.mask))
        let month = UInt(code.getBits(mask: scMonth.mask))
        let year = compactYearBase + UInt(code.getBits(mask: scYear.mask))
        return validated(day: day, month: month, year: year)
    }

    static func parse(_ text: String) -> BaseDate? {
        let parts = text.components(separatedBy: "-")
        func number(_ part: String, digits: ClosedRange<Int>) -> UInt? {
            guard digits.contains(part.count), part.allSatisfy({ $0.isASCII && $0.isNumber }) else { return nil }
            return UInt(part)
        }

        func namedYear(_ token: String) -> UInt? {
            if let year = number(token, digits: 4...4) { return year }
            guard let yy = number(token, digits: 2...2) else { return nil }
            // Keep historical two-digit dates stable when the catalogue expands.
            let year = yy <= twoDigitYearRange.upperBound % 100 ? 2000 + yy : 1900 + yy
            return twoDigitYearRange.contains(year) ? year : nil
        }

        let year: UInt
        let month: UInt
        let day: UInt
        switch parts.count {
        case 1:
            guard let yyyy = number(parts[0], digits: 4...4) else { return nil }
            (year, month, day) = (yyyy, 0, 0)
        case 2:
            guard let mm = monthLookup[parts[0]], let yyyy = namedYear(parts[1]) else { return nil }
            (year, month, day) = (yyyy, mm, 0)
        case 3:
            if let yyyy = number(parts[0], digits: 4...4) {
                guard let mm = number(parts[1], digits: 1...2), mm > 0,
                      let dd = number(parts[2], digits: 1...2), dd > 0 else { return nil }
                (year, month, day) = (yyyy, mm, dd)
            } else {
                guard let dd = number(parts[0], digits: 2...2), dd > 0,
                      let mm = monthLookup[parts[1]], let yyyy = namedYear(parts[2]) else { return nil }
                (year, month, day) = (yyyy, mm, dd)
            }
        default:
            return nil
        }
        guard catalogueYears.contains(year) else { return nil }
        return validated(day: day, month: month, year: year)
    }

    // Zero month and day preserve year precision. Zero day alone preserves month precision.
    static func validated(day: UInt, month: UInt, year: UInt) -> BaseDate? {
        guard catalogueYears.contains(year), month <= 12, day <= 31 else { return nil }
        if day != 0 {
            guard month != 0 else { return nil }
            var calendar = Calendar(identifier: .gregorian)
            calendar.timeZone = TimeZone(secondsFromGMT: 0)!
            let components = DateComponents(calendar: calendar, year: Int(year), month: Int(month), day: Int(day))
            guard components.isValidDate else { return nil }
        }
        return BaseDate(day: day, month: month, year: year)
    }
}
