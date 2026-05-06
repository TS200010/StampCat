//
//  EnumAccessible.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/07/2023.
//

import Foundation

protocol EnumAccessible: CaseIterable, Codable, CompactCodeableEnum, HasOrdinalValue, HasMask {
    
    static func createEnum( from: String ) -> Self
    
    func isSet() -> Bool
    
}



