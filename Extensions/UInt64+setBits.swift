//
//  UInt64+setBits.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/07/2023.
//

import Foundation

extension UInt64 {
    mutating func setBits( mask: UInt64, newValue: UInt64 ) -> Void {
        let fsbit = ffsll(Int64( mask ))-1
        self = ( self & ~mask ) | (( UInt64(newValue) << fsbit) & mask )
    }
    
    func getBits( mask: UInt64 ) -> UInt64 {
        let fsbit = ffsll(Int64( mask ))-1
        return (self & mask) >> fsbit
    }
}
