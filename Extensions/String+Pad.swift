//
//  String+Pad.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/06/2024.
//

import Foundation

extension String {
    
    mutating func pad( padChar: String, padCount: Int ) {
        for _ in 0...padCount-1 {
            self.append( padChar )
        }
    }
}

