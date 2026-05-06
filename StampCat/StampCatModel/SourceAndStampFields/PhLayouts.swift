//
//  PhLayouts.swift
//  StampCat
//
//  Created by Anthony Stanners on 19/04/2023.
//

import Foundation

// http://machinmania.blogspot.com/2007/02/phosphor-bands.html

//              4mm     4.5mm      5mm     8mm
// 1SBL
// 1SBR
// 2PB                  x          x
// CB           x       x
// CB-Offset    x       x

// TODO: Consider another field to capture the Inset/Split

enum phLayouts: String, EnumAccessible {
    
    typealias T = Self
    
    case unset              = "Unset"
    case pbl1               = "1 Left"
    case pbr1               = "1 Right"
    case pb2                = "2 Bands"
    case pb2Split           = "2 Bands (Split)"
    case pb2InsetLR         = "2 Bands (Inset LR)"
    case pb2SplitInsetLR    = "2 Bands (Split and Inset LR)"
    case cb                 = "Centre"
    case allOver            = "All Over"
    case noBands            = "No Bands"
}

extension phLayouts { init(){ self = .unset } }

extension phLayouts: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension phLayouts {
    func isSet() -> Bool {
        return  self != .unset  
    }
}

extension phLayouts {
    static func createEnum( from: String ) -> phLayouts {
        switch from {
        case "PB1LEFT":             return .pbl1
        case "PB1L":                return .pbl1
        case "PB1RIGHT":            return .pbr1
        case "PB1R":                return .pbr1
        case "PB2":                 return .pb2
        case "PB2SPLIT":            return .pb2Split
        case "PB2-SPLIT":           return .pb2Split
        case "PB2-INSETLR":         return .pb2InsetLR
        case "PB2-SPLIT-INSETLR":   return .pb2SplitInsetLR
        case "PBC":                 return .cb
        case "CB":                  return .cb
        case "ALL-OVER":            return .allOver
        case "ALLOVER":             return .allOver
        case "NO-BANDS":            return .noBands
        case "NOBANDS":             return .noBands
//        case "NOT-RELAVENT":        return .notRelavent
//        case "NOTRELAVENT":         return .notRelavent
        default:                    return .unset
        }
    }
}




