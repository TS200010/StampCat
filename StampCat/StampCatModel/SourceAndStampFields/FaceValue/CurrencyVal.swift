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
    // Equality ignores the payload of unset and multi-value markers.
    func hash(into hasher: inout Hasher) {
        switch self {
        case .unset: hasher.combine(0)
        case .multiValue: hasher.combine(1)
        case .lsd(let value):
            hasher.combine(2)
            hasher.combine(value)
        case .decimal(let value):
            hasher.combine(3)
            hasher.combine(value)
        }
    }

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
    var getOrdinalValue: UInt64 { compactMoneyCode ?? 0 }

    var compactMoneyCode: UInt64? {
        let width = FaceValue.mask.nonzeroBitCount
        let maximum = (1 << width) - 1
        let currency: currencies
        let pounds, remainder, scale: Int
        let half: Bool
        switch self {
        case .lsd(let v):
            guard (0...maximum).contains(v.pence),
                  (0...((maximum - v.pence) / 12)).contains(v.shillings) else { return nil }
            currency = .lsd
            (pounds, remainder, scale, half) = (v.pounds, v.shillings * 12 + v.pence, 240, v.halfPenny)
        case .decimal(let v):
            guard (0...maximum).contains(v.pence) else { return nil }
            currency = .decimal
            (pounds, remainder, scale, half) = (v.pounds, v.pence, 100, v.halfPenny)
        case .multiValue, .unset:
            return 0
        }

        // Check before multiplying, even for a programmatically constructed Int.max amount.
        guard pounds >= 0, pounds <= (maximum - remainder) / scale else { return nil }
        let pence = UInt64(pounds * scale + remainder)
        var word: UInt64 = 0
        word.setBits(mask: denominations.mask, newValue: denominations.vi.getOrdinalValue)
        word.setBits(mask: currencies.mask, newValue: currency.getOrdinalValue)
        word.setBits(mask: halfPenny.mask, newValue: half.UInt64Value)
        word.setBits(mask: FaceValue.mask, newValue: pence)
        return word
    }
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
