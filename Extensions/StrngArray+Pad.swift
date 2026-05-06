//
//  StringArray+Pad.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/06/2024.
//

import Foundation

extension [ String ] {
    mutating func pad( addChar padChar: String, toLength length: Int) {
        guard self.count != 0 else { return }
        for i in 0...self.count-1 {
            let padCount = length - self[i].count
            self[i].pad( padChar: padChar, padCount: padCount )
//            print( self[i].count )
        }
    }
}
