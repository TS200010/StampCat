//
//  ArrarBool+CountTrue.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/07/2023.
//

import Foundation

extension [ Bool ] {
    
    /// Returns a count of the numer of elements that are `true`
    var trueCount: Int { get {
        
        var temp = 0
        for b in self where b { temp += 1 }
        return temp
    }}
}
