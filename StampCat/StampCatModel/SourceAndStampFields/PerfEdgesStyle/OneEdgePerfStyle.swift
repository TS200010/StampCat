//
//  PerfEdge.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/06/2023.
//

// Note this enum is used to describe both stamps and panes

import Foundation

enum onePerfEdgeStyle: String, CaseIterable, CompactCodeableEnum, HasOrdinalValue, Codable {
    typealias T = Self
    
    case unset = "Unset"
    case torn = "Torn"
    case cut = "Cut"
    case imperf = "Imperf"
}

extension onePerfEdgeStyle { init(){ self = .unset } }

extension onePerfEdgeStyle: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension onePerfEdgeStyle {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension onePerfEdgeStyle {
    static func createEnum( from: String ) -> onePerfEdgeStyle {
        switch from {
        case "TORN": return .torn
        case "CUT": return .cut
        case "IMPERF": return .imperf
        default:return.unset
        }
    }
}

