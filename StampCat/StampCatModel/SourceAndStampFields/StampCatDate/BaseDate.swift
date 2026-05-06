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
    
    private static let firstMachinYear = 1967
    private static let lastMachinYear = 2023
    
    static let monthFromNumber = [ "000", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" ]
    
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

    // MARK: *** Required for using types to be CompactCodeableEnum conformanant
    public var compactCodedDate: UInt64 { get {
        var ccidWIP: UInt64 = 0
        ccidWIP.setBits(mask: scDay.mask,   newValue: UInt64( day ) )
        ccidWIP.setBits(mask: scMonth.mask, newValue: UInt64( month ) )
        ccidWIP.setBits(mask: scYear.mask,  newValue: UInt64( year ) )
        return ccidWIP
    }}
    
    // Only used in Unit Testing and recreating
    // MARK: *** createDateFromUInts(UInt:UInt:UInt:)BaseDate
    public static func createDateFromUInts( day: UInt, month: UInt, year: UInt ) -> BaseDate {
        var dateWIP = BaseDate()
        dateWIP.day = day
        dateWIP.month = month
        dateWIP.year = year
        return dateWIP
    }
    
    
    // MARK: createDateFromString(_:String)BaseDate
    public static func createDateFromString(_ str: String ) -> BaseDate {
        // Date in to following formats are processed:
        //  yyyy-mm-dd (format1)
        //  dd-mmm-yy  (format2)
        //  mmm-yy     (format3)
        
        var dateWIP = BaseDate()
        
        let dateElements = str.split(separator: "-")
        if (dateElements.count < 2 ) {
            let s = "Date is invalid (\(str))"
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
            return dateWIP
        }
        
        enum dateFormats { case format1, format2, format3 }
        
        // Assume .format1
        var format: dateFormats = .format1
        
        // If first element not a number then must be .format3
        if UInt(dateElements[0]) ?? 0 == 0 {
            format = .format3
        }
        
        // If second element not a number must be .format2
        if UInt(dateElements[1]) ?? 0 == 0 {
            format = .format2
        }

        switch format {
            
        case .format1:
            dateWIP.year = UInt(dateElements[ 0 ]) ?? 0
            dateWIP.month = UInt(dateElements[ 1 ]) ?? 0
            dateWIP.day = UInt(dateElements[ 2 ]) ?? 0
            if !dateWIP._isValid(){
                let s = "Date is invalid (\(str))"
                StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
            }
            
        case .format2:
            dateWIP.day = UInt(dateElements[ 0 ]) ?? 0
            dateWIP.month = monthLookup[ String( dateElements[ 1 ] ) ] ?? 0
            do {
                try dateWIP.year = _process2DigitYear( yearIn: String( dateElements[ 2 ] ) )
            } catch {
                let s = "Date is invalid (\(str))"
                StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
            }
            
        case .format3:
            dateWIP.day = 0
            dateWIP.month = monthLookup[ String( dateElements[ 0 ] ) ] ?? 0
            do {
                try dateWIP.year = _process2DigitYear( yearIn: String( dateElements[ 1 ] ) )
            } catch {
                let s = "Date is invalid (\(str))"
                StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
            }
            
        }
    
        return dateWIP
    }
    
    // MARK: *** Helpers
    
    // MARK: _process2DigitYear(String:)UInt
    private static func _process2DigitYear( yearIn: String ) throws ->  UInt {
        var yearWIP: UInt
        if let val = UInt( yearIn ) {
            yearWIP = val + 2000
            // Range is 00 to 99 so we have to convert this to 19xx to 20xx
            if yearWIP > BaseDate.lastMachinYear {
                yearWIP = yearWIP - 100
            }
        } else {
            throw StampCatError.invalidDate( yearIn )
        }
        return yearWIP
    }
    
    // MARK: *** _isValid()Bool
    private mutating func _isValid()->Bool{
        if !(year>=BaseDate.firstMachinYear && year<=BaseDate.lastMachinYear) {
            _resetDate()
            return false
        }
        switch month {
        case 0:
            if day>0 { _resetDate(); return false }
        case 1:
            if day>31 { _resetDate(); return false }
        case 2:
            // TODO: non leap year test
            if day>29 { _resetDate(); return false }
        case 3:
            if day>31 { _resetDate(); return false }
        case 4:
            if day>30 { _resetDate(); return false }
        case 5:
            if day>31 { _resetDate(); return false }
        case 6:
            if day>30 { _resetDate(); return false }
        case 7:
            if day>31 { _resetDate(); return false }
        case 8:
            if day>31 { _resetDate(); return false }
        case 9:
            if day>30 { _resetDate(); return false }
        case 10:
            if day>31 { _resetDate(); return false }
        case 11:
            if day>30 { _resetDate(); return false }
        case 12:
            if day>31 { _resetDate(); return false }
        default:
            _resetDate()
            return false
        }
     return true
    }
    
    private mutating func _resetDate(){
        day = 0
        month = 0
        year = 0
    }
    
}


