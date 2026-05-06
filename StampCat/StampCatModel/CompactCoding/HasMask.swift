//
//  HasMask.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/12/2023.
//

import Foundation

protocol HasMask{
    
    static var mask: UInt64 { get }
}

extension HasMask {
    
    func getMask()->UInt64 {
        
        return Self.mask
    }
    
    static var mask: UInt64 { get {
        
        return Self.mask
    }}
}
