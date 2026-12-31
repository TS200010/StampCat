//
//  SourceClasses.swift
//  StampCat
//

import Foundation

enum sourceClasses: String, EnumAccessible {

    typealias T = Self

    case unset                  = "Unset"
    case barcode                = "Barcode"
    case counter                = "Counter"
    case miniature              = "Miniature"
    case stitched               = "Stitched"
    case window                 = "Window"

    static var name: String     = "Source Class"
}

extension sourceClasses { init(){ self = .unset } }

extension sourceClasses: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension sourceClasses {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension sourceClasses {
    static func createEnum( from: String ) -> sourceClasses {
        switch from {
        case "BARCODE":         return .barcode
        case "COUNTER":         return .counter
        case "MINIATURE":       return .miniature
        case "STITCHED":        return .stitched
        case "WINDOW":          return .window
        default:                return .unset
        }
    }
}
