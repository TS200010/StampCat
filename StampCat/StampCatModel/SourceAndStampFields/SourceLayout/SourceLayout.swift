//
//  SourceLayout.swift
//  StampCat
//
//  Created by Anthony Stanners on 20/06/2024.
//

import Foundation

enum sourceLayout: Equatable, HasMask /*EnumAccessible, CompactCodeableEnum*/ {
    case unset(String)
    case layout( SubSourceStore )
}

// MARK: --- Initialiser
extension sourceLayout {
    init(){
        self = .unset( gUnset )
    }
}

// MARK: --- CustomStringConvertible conformance
extension sourceLayout {
    var description: String { get {
        switch self {
        case .unset(_):
            return gUnset
        case .layout( let v ):
            return v.description
        }
    }}
}

// MARK: --- CompactCoded conformance (cannot override defaults so protocol not mentioned)
extension sourceLayout {
    var compactCodedValue: UInt64 { get {
        switch self {
        case .unset(_):
            return 0
        case .layout( let v ):
            let nv = v.compactCodedSourceLayout
            return nv
        }
    }}
    
    static func reCreateFromCompactCode( val: UInt64 ) -> sourceLayout {
        return .layout( SubSourceStore.reCreateFromCompactCode(val: val) )
    }
}
