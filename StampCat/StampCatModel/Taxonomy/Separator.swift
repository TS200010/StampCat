//
//  NumSysSeparators.swift
//  StampCat
//
//  Created by Anthony Stanners on 10/10/2023.
//

import Foundation

enum Separator: String, Equatable, Codable {
    
    case space = " "
    case asterix = "*"
    case hyphen = "-"
    case fullStop = "."
    case none = ""
}

extension Separator: CustomStringConvertible{

    var decoratedDescription: String { get {
        
        if (self == Separator.space) {
            return "\u{25BC}"
        }
        
        if (self == Separator.none) {
            return "\u{00A4}"
        }
        
        return self.rawValue
    }}
    
    var description: String { get {
        
        return self.rawValue
    }}
    
}
