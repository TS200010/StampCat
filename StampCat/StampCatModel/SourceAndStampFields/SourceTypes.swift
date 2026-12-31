//
//  SourceTypes.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/04/2023.
//

import Foundation

enum sourceTypes: String, EnumAccessible {
    
    typealias T = Self
    
    case unset                  = "Unset"
    case bookletPane            = "Booklet Pane"
    case multiValueBookletPane  = "MultiValue Booklet Pane"
    case sheet                  = "Sheet"
    case coil                   = "Coil"
    case multiValueCoil         = "MultiValue Coil"
    case prestigeBookletPane    = "Prestige Booklet Pane"
    case defaults               = "Defaults"                // Used Internally
    
    static var name: String     = "Source Type"
    
    var isMultiValue: Bool {
        get {
        return (self == .multiValueBookletPane) || (self == .multiValueCoil) || (self == .prestigeBookletPane)
        }
    }
}

extension sourceTypes { init(){ self = .unset } }

extension sourceTypes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension sourceTypes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension sourceTypes {
    static func createEnum( from: String ) -> sourceTypes {
        switch from {
        case "BOOKLET":             return .bookletPane
        case "MULTIVALUEBOOKLET":   return .multiValueBookletPane
        case "MVBOOKLET":           return .multiValueBookletPane
        case "SHEET":               return .sheet
        case "COIL":                return .coil
        case "MULTIVALUECOIL":      return .multiValueCoil
        case "MVCOIL":              return .multiValueCoil
        case "PRESTIGEBOOKLET":     return .prestigeBookletPane
        default:                    return .unset
        }
    }
}

/// Optional classification within a source type. The raw values match the workbook vocabulary.
enum SourceClass: String, CaseIterable, Codable {
    case barcode = "BARCODE"
    case counter = "COUNTER"
    case miniature = "MINIATURE"
    case stitched = "STITCHED"
    case window = "WINDOW"
}
