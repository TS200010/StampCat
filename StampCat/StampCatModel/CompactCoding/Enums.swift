//
//  CompactCodedMachin.swift
//  StampCat
//
//  Created by Anthony Stanners on 01/07/2023.
//
import Foundation


// MARK: --- Enums solely used to hold Masks
// The enums below are not enum used in Source and Stamp fields - they are sub-parts
// of the fields - but nonttheless settable using the same mechanism. We set them up here
// so that we can set a mask later in a consistent fashion
enum halfPenny: String, HasMask {
    case unset     = "Unset"
}

enum scDay: String, HasMask {
    case unset     = "Unset"
}

enum scMonth: String, HasMask {
    case unset     = "Unset"
}

enum scYear: String, HasMask {
    case unset     = "Unset"
}

enum perfLeft: String, HasMask {
    case unset     = "Unset"
}

enum perfRight: String, HasMask {
    case unset     = "Unset"
}

enum perfTop: String, HasMask {
    case unset     = "Unset"
}

enum perfBottom: String, HasMask {
    case unset     = "Unset"
}
