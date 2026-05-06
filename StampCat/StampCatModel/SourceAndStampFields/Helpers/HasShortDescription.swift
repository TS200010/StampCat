//
//  HasShortDescriptions.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/10/2023.
//

import Foundation

protocol HasShortDescription: CustomStringConvertible, Hashable {
    
//    associatedtype U where U: Hashable
    
    // Dictionary we look up the shortDescription from itself
    static var shortDescriptions: [ Self : String ] { get set }
    
    var shortDescription: String { get }
    
    static func create() -> Self
    
    init()
    
}

// To check if an instance conforms to protocol ... use ...
// if let _ = self as? HasShortDescriptions {
//  match
// }
// Except this does not seem to work!

extension HasShortDescription {
    
    
    static func create() -> Self {
        return self.init()
    }
    
    
    func getShortString( index: Self ) -> String {
        
        return Self.shortDescriptions[ index ] ?? "NoString"
    }
    
    func setShortString( index: Self, value: String ) -> Void {
        
        Self.shortDescriptions[ index ] = value
    }
}

