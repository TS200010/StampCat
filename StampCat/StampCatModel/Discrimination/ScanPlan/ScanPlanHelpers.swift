//
//  ScanPlanHelpers.swift
//  StampCat
//
//  Created by Anthony Stanners on 27/07/2023.
//

import Foundation

precedencegroup PowerPrecedence {
    associativity: left
    higherThan: MultiplicationPrecedence
}

infix operator ^^ : PowerPrecedence
func ^^ (radix: Int, power: Int) -> UInt64 {
    return UInt64(Int(pow(Double(radix), Double(power))))
}

extension UInt64 {
    func minBitWidth() -> Int {
        for i in 0...63 {
            if self < 2^^i {
                return i
            }
        }
        return 64
    }
}
