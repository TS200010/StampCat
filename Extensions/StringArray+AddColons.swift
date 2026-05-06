//
//  StringArray+AddColons.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/06/2024.
//

import Foundation

extension [ String ] {
    mutating func addColons() {
        guard self.count != 0 else { return }
        for i in 0...self.count-1 {
            self[ i ].append( ":" )
        }
    }
}
