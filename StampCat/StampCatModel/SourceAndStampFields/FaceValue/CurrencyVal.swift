//
//  CurrencyVal.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/07/2023.
//

import Foundation

enum CurrencyVal:  CaseIterable, Equatable, CompactCodeableEnum, HasOrdinalValue, Codable, Hashable {
    typealias T = CurrencyVal
    static var allCases = [CurrencyVal.lsd(lsdValue(s: "0")), CurrencyVal.decimal(decimalValue(s: "0"))]
    
    case unset(String)
    case lsd(lsdValue)
    case decimal(decimalValue)
    case multiValue(String)
    // FIXME: Add MultiValue here so the in Source Records value does not simply show as "p"
    
    init(){
        self = .unset( gUnset )
    }
}

// MARK: *** Equatable Conformance
extension CurrencyVal {
    static func == (lhs: CurrencyVal, rhs: CurrencyVal) -> Bool {
        switch (lhs, rhs) {
        case ( let .lsd(vlhs), let .lsd(vrhs) ):
            return vlhs == vrhs
        case ( let .decimal(vlhs), let .decimal(vrhs)):
            return vlhs == vrhs
        case ( .unset(_), .unset(_) ):
            return true
        case ( .multiValue(_), .multiValue(_) ):
            return true
        default:
            return false
        }
    }
}

// MARK: --- CompactCodable Conformance
extension CurrencyVal {
    var getOrdinalValue: UInt64 { get {
        var ccvWIP: UInt64 = 0
        switch self {
        case .lsd( let v ):
            // FIXME: Start of Hack - caused by multiple sources of the truth
            let d = denominations.vi
            ccvWIP.setBits( mask: denominations.mask, newValue: d.getOrdinalValue )
            let c = currencies.lsd
            ccvWIP.setBits( mask: currencies.mask, newValue: c.getOrdinalValue )
            // End of Hack
            ccvWIP.setBits( mask: halfPenny.mask, newValue: v.halfPenny.UInt64Value )
            let pence: UInt64 = UInt64( v.pounds*240 + v.shillings*12 + v.pence )
            ccvWIP.setBits( mask: FaceValue.mask, newValue: pence )
            
        case .decimal( let v ):
            // FIXME: Start of Hack - caused by multiple sources of the truth
            let d = denominations.vi
            ccvWIP.setBits( mask: denominations.mask, newValue: d.getOrdinalValue )
            let c = currencies.decimal
            ccvWIP.setBits( mask: currencies.mask, newValue: c.getOrdinalValue )
            // End of Hack
            ccvWIP.setBits( mask: halfPenny.mask, newValue: v.halfPenny.UInt64Value )
            let pence: UInt64 = UInt64( v.pounds*100 + v.pence )
            ccvWIP.setBits( mask: FaceValue.mask, newValue: pence )
            
        case .multiValue(_):
            ccvWIP = 0
            
        case .unset(_):
            let s1 = "Attempted to get the CompactCode of an Unset Value."
            StampCatApp.gGlobalAlert.publish( alert: s1, type: .error)
        }
        return ccvWIP
    }}
}
    
// MARK: --- CustomStringconvertible Conformance and Helper
extension CurrencyVal {
    var description: String { get {
        return _asString()
    }}
    
    private func _asString()->String{
        switch self {
            
        case .lsd( let v ):
            // Note this is not exhaustive, only cater for £sd as found on stamps
            if v.halfPenny {return "½d"}
            if (v.pounds == 0 && v.shillings == 0 && v.pence == 0 ) { return "No Value" }
            if (v.pounds == 0 && v.pence == 0) { return "\(v.shillings)/-" }
            if (v.pounds == 0 && v.shillings == 0) { return "\(v.pence)d" }
            if (v.pounds == 0 && v.shillings != 0 && v.pence != 0 ) { return "\(v.shillings)/\(v.pence)"}
            if (v.pounds != 0 && v.shillings == 0 && v.pence == 0 ) { return "£\(v.pounds)"}
            return "£\(v.pounds)/\(v.shillings)/\(v.pence)"
            
        case .decimal( let v ):
            var sWIP = ""
            if (v.pounds == 0 ) {
                if (v.pence>0){sWIP = "\(v.pence)"}
            } else {
                if (v.pence == 0) {sWIP = "£\(v.pounds)"; return sWIP
                } else {
                    sWIP = "£\(v.pounds)."
                    if (v.pence>0) {
                        if (v.pence <= 9) {sWIP += "0"}
                        sWIP += "\(v.pence)"
                    }
                }
            }
            if (v.halfPenny) {sWIP += "½"}
            if (v.pounds == 0) {sWIP += "p"}
            return sWIP
            
        case .multiValue( let v ):
            return v
            
        case .unset(_):
            // FIXME: Better error message needed
            let s1 = "Cannot call asString of an Unset Value in CurrencyVal"
            StampCatApp.gGlobalAlert.publish( alert: s1, type: .error)
            return "ERROR"
        }
    }
}
