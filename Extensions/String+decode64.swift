//
//  String+decode64.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/07/2023.
//

import Foundation

extension String {
    // StampCat uses digits, lowercase, uppercase, $ and - in that order.
    func decodedCompactWord() -> UInt64? {
        guard !isEmpty, utf8.count <= 11 else { return nil }
        var word: UInt64 = 0
        for byte in utf8 {
            let digit: UInt8
            switch byte {
            case 48...57: digit = byte - 48
            case 97...122: digit = byte - 97 + 10
            case 65...90: digit = byte - 65 + 36
            case 36: digit = 62
            case 45: digit = 63
            default: return nil
            }
            guard word <= UInt64.max >> 6 else { return nil }
            word = (word << 6) | UInt64(digit)
        }
        return word
    }

    func decode64() -> UInt64 {
        decodedCompactWord() ?? 0
    }
}
