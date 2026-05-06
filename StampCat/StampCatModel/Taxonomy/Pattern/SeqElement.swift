//
//  SeqElement.swift
//  StampCat
//
//  Created by Anthony Stanners on 20/10/2023.
//

import Foundation

enum SeqTypes: Codable {
    case integer
    case alphaUpperCase
    case alphaLowerCase
    case romanUpperCase
    case romanLoserCase
}

enum BracketTypes: String, CaseIterable, Identifiable, Codable {
    case none = "None"
    case round = "Round"
    case square = "Square"
    case curly = "Curly"
    var id: BracketTypes { self }
}

struct SeqElement: Sequence, Equatable, Hashable, IteratorProtocol, CustomStringConvertible, Codable {
    
    typealias Element = Int
    
    var seqNumber: Int = 0
    
    var brackets: BracketTypes = .curly
    
    var type: SeqTypes = .integer
    
    mutating func next() -> Int? {
        seqNumber += 1
        return seqNumber
    }
    
    
    private func _addBrackets( _ s: String ) -> String {
        
        var open: String
        var close: String
        switch brackets {
        case .none:
            open = ""
            close = ""
        case .round:
            open = "("
            close = ")"
        case .square:
            open = "["
            close = "]"
        case .curly:
            open = "{"
            close = "}"
        }
        return open + s + close
    }
    
    
    var description: String {
        
        switch type {
            
        case .integer:
            return _addBrackets( String( seqNumber ) )
            
        case .alphaUpperCase:
            let s = Int(("A" as UnicodeScalar).value)
            return _addBrackets( String(UnicodeScalar(seqNumber + s)!) )
            
        case .alphaLowerCase:
            let s = Int(("a" as UnicodeScalar).value)
            return _addBrackets( String(UnicodeScalar(seqNumber + s)!) )
             
        case .romanUpperCase:
            return "RomanUpperCase to do"
            
        case .romanLoserCase:
            return "RomanLowerCase to do"
        }
    }
}
