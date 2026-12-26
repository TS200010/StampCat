//
//  FaceValue.swift
//  StampCat
//
//  Created by Anthony Stanners on 13/04/2023.
//

import Foundation

enum FaceValue: Equatable, HasMask /*, EnumAccessible, CompactCodeable*/, Codable, Hashable {
    
    case unset(String)
    case viValue(CurrencyVal)
    case nviValue(NVIValues)
    case siValue(SIValues)
}

// MARK: --- Initialiser
extension FaceValue {
    init(){
        self = .unset( gUnset )
    }
}

// MARK: --- CustomStringconvertible conformance
extension FaceValue: CustomStringConvertible{
    var description: String { get {
        switch self {
        case .unset(_):
            return gUnset
        case .viValue( let v ):
            return v.description
        case .nviValue( let v ):
            return v.description
        case .siValue( let v ):
            return v.description
        }
    } }
}

// MARK: --- CompactCoded conformance (cannot override defaults so Protocol conformance not called out)
extension FaceValue {
    var compactCodedValue: UInt64 { checkedCompactCode ?? 0 }

    var checkedCompactCode: UInt64? {
        switch self {
        case .unset(_):
            return 0
        case .viValue( let v ):
            return v.compactMoneyCode
        case .nviValue( let v ):
            return v.compactCodedNVI
        case .siValue( let v ):
            return v.compactCodedSI
        }
    }

    static func reCreateFromCompactCode( val: UInt64 ) -> FaceValue {
        var fvWIP = FaceValue()
        let denom = denominations.reCreateFromCompactCode(val: val.getBits(mask: denominations.mask))
        let curr  = currencies.reCreateFromCompactCode(val: val.getBits(mask: currencies.mask))
        let halfP = val.getBits(mask: halfPenny.mask) ==  1 ? true : false
        // Without a currency tag, the record carries only a standalone denomination.
        guard curr != .unset else { return FaceValue() }
        let value = val.getBits(mask: FaceValue.mask)
        switch denom {
        case .unset:
            fvWIP = .unset( gUnset )
            return fvWIP
        case .vi:
            switch curr {
            case .unset:
                fvWIP = .unset( gUnset )
                return fvWIP
            case .lsd:
                let pounds: Int = Int( value/240 )
                let shillings: Int = Int( value%240/12 )
                let pence: Int = Int( value%240%12 )
                let currVal = lsdValue(pounds: pounds, shillings: shillings, pence: pence, halfPenny: halfP)
                fvWIP = .viValue( CurrencyVal.lsd( currVal ) )
                return fvWIP
            case .decimal:
                let pounds: Int = Int( value/100 )
                let pence: Int = Int( value%100)
                let currVal = decimalValue(pounds: pounds, pence: pence, halfPenny: halfP)
                fvWIP = .viValue(CurrencyVal.decimal( currVal ))
                return fvWIP
            }
            
        case .nvi:
            let value = val.getBits(mask: FaceValue.mask)
            fvWIP = .nviValue( NVIValues.reCreateFromCompactCode(val: value) )
            return fvWIP
            
        case .si:
            let value = val.getBits(mask: FaceValue.mask)
            fvWIP = .siValue( SIValues.reCreateFromCompactCode(val: value) )
            return fvWIP
        }
    }
}

// MARK: --- ConstructFaceValue(from:currency:denomination)->FaceValue
extension FaceValue {
    static func constructFaceValue( from: String, currency: currencies, denomination: denominations ) -> FaceValue {
        var fvWIP = FaceValue()
        switch denomination {
        case .vi:
            switch currency {
            case .lsd:
                fvWIP = FaceValue.viValue( CurrencyVal.lsd( lsdValue(s: from) ) )
                break
            case .decimal:
                fvWIP = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: from) ) )
                break
            case .unset:
                let s1 = "Error: Need to set the Currency before entering a Face Value.\n"
                StampCatApp.gGlobalAlert.publish( alert: s1, type: .error)
            }
            
        case .nvi:
            let nvi = NVIValues.createEnum( from: from)
            fvWIP = FaceValue.nviValue(nvi)
        case .si:
            let si = SIValues.createEnum( from: from)
            fvWIP = FaceValue.siValue(si)
        case .unset:
            let s1 = "Error: Need to set the Denomination before entering a Face Value.\n"
            StampCatApp.gGlobalAlert.publish( alert: s1, type: .error)
        }
        return fvWIP
    }
}

// MARK: --- isSet()->Bool
extension FaceValue {
    func isSet() -> Bool {
        return self != .unset( gUnset )
    }
}



