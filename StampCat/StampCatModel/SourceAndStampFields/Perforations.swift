//
//  Perforations.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/05/2023.
//

import Foundation

enum perforations: String, EnumAccessible {
    
    typealias T = Self
    
    case unset      = "Unset"
    case perf15x14  = "15x14"
    case perf15x14E = "15x14E"
    case perf14x14  = "14x14"
    case perf14x14E = "14x14E"
    case perf13x13  = "13x13"
}

extension perforations { init(){ self = .unset } }

extension perforations: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension perforations {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension perforations {
    static func createEnum( from: String ) -> perforations {
        switch from {
        case "P15x14":      return .perf15x14
        case "P15x14E":     return .perf15x14E
        case "P14x14":      return .perf14x14
        case "P14x14E":     return .perf14x14E
        case "P13x13":      return .perf13x13
        case "P15X14":      return .perf15x14
        case "P15X14E":     return .perf15x14E
        case "P14X14":      return .perf14x14
        case "P14X14E":     return .perf14x14E
        case "P13X13":      return .perf13x13
        case "PERF15x14":   return .perf15x14
        case "PERF15x14E":  return .perf15x14E
        case "PERF14x14":   return .perf14x14
        case "PERF14x14E":  return .perf14x14E
        case "PERF13x13":   return .perf13x13
        case "PERF15X14":   return .perf15x14
        case "PERF15X14E":  return .perf15x14E
        case "PERF14X14":   return .perf14x14
        case "PERF14X14E":  return .perf14x14E
        case "PERF13X13":   return .perf13x13
        default:            return .unset
        }
    }
}


