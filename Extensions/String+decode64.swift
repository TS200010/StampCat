//
//  String+decode64.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/07/2023.
//

import Foundation

extension String {
    func decode64() -> UInt64 {
        var nWIP: UInt64 = 0
        var order: Int = 0
        var selfRev = ""
        for ch in self {
            selfRev.insert( ch, at: self.startIndex)
        }

        // TODO: Fix crash when too long a string is entered eg ----------- (11x)
        // TODO: Can also be caused by adding spaces around "dots"
        for ch in selfRev.utf8 {
            if ch == 36 /*$*/ {
                nWIP += 62 * UInt64(pow( Double(64), Double(order) ))
            } else
            if ch == 45 /*-*/ {
                nWIP += 63 * UInt64(pow( Double(64), Double(order) ))
            } else
            if ch <= 57 {
                let mult = UInt64(pow( Double(64), Double(order) ))
                nWIP += (UInt64(ch)-48) * mult
            } else
            if ch <= 90 {
                let mult = UInt64(pow( Double(64), Double(order) ))
                nWIP += (UInt64(ch)-65+36 ) * mult
            } else
            if ch <= 122 {
                let mult = UInt64(pow( Double(64), Double(order) ))
                nWIP += (UInt64(ch)-97+10 ) * mult
            } else {
                assert(false)
            }
            order += 1
        }
        return nWIP
    }
}
