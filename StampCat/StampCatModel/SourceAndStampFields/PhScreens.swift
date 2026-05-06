//
//  PhScreens.swift
//  StampCat
//
//  Created by Anthony Stanners on 26/12/2023.
//

import Foundation

// https://www.gbps.org.uk/displays/britains-marvelous-machins/synopsis.pdf

enum phScreens: String, EnumAccessible {
    
    typealias T = Self
    
    case unset       = "Unset"
    case dpi150      = "150dpi"         // Normal (250 is a variarty)
    case dpi250      = "250dpi"
    case dpi150250   = "150 and 250dpi" // Only in Source Records (2-3 stamps are generated)
    case notRelavent = "Not Relavent"
}

extension phScreens { init(){ self = .unset } }

extension phScreens: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension phScreens {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension phScreens {
    static func createEnum( from: String ) -> phScreens {
        switch from {
        case "DPI-150":      return .dpi150
        case "DPI-250":      return .dpi250
        case "DPI-150-250":  return .dpi150250
        case "NOT-RELAVENT": return .notRelavent
        case "NOTRELAVENT":  return .notRelavent
        default:
            let error = "Cannot create enum phScreens, \(from) is an invalid value of a phScreens"
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error)
            return .unset
        }
    }
}




