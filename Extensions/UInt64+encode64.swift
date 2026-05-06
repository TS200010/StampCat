//
//  UInt64+encode64.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/07/2023.
//

import Foundation

extension UInt64 {
    func encode64( ) -> String {
        var strWIP = ""
        var noOfChars = 0
        var temp = self
        while temp > 0 {
            noOfChars+=1
            temp = temp>>6
        }
        if noOfChars == 0 {
            return "0"
        }
        var numRemaining = self
        for _ in 0...noOfChars-1 {
            let numToConvert = numRemaining & 0b111111
            numRemaining = numRemaining >> 6
            if numToConvert<=9 {
                strWIP = String(numToConvert) + strWIP
            } else
            if numToConvert<=35 {
                let a = [ UnicodeScalar( UInt8( numToConvert+97-10 ) ) ]
                let s = String(a.map{Character($0)})
                strWIP = s + strWIP
            } else
            if numToConvert<=61 {
                let a = [ UnicodeScalar( UInt8( numToConvert+65-36 ) ) ]
                let s = String(a.map{Character($0)})
                strWIP = s + strWIP
            } else
            if numToConvert==62 {
                strWIP = "$" + strWIP
            } else
            if numToConvert==63 {
                strWIP = "-" + strWIP
            }
        }
        return strWIP
    }
}
