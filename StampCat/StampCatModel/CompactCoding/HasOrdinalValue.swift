//
//  HasOrdinalValue.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/12/2023.
//

import Foundation

protocol HasOrdinalValue {
    
    associatedtype T where T:CaseIterable,  T:Equatable
    
    var getOrdinalValue: UInt64 { get }
}

extension HasOrdinalValue {
    
    var getOrdinalValue: UInt64 { get {
        
        // FIXME: Could this forced unwrapping here ever cause an error?
        let i = T.allCases.firstIndex(of: self as! Self.T)!
        let index: Int = T.allCases.distance(from: T.allCases.startIndex, to: i)
        return UInt64(index)
    } }
}
