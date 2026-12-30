//
//  Sizes.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/05/2023.
//

import Foundation

enum sizes: String, EnumAccessible {
    
    typealias T = Self
    
    case unset   = "Unset"
    case sz20x24 = "20x24mm"
    case sz24x20 = "24x20mm"
    case sz24x24 = "24x24mm"
    case sz29x34 = "29½x34½mm"
    case sz29x40 = "29½x40mm"
    case sz29x24 = "29½x24mm"
    case sz38x30 = "38½x30mm"
    case sz30x35 = "30x35½mm"
    case sz59x65 = "59x65mm"
}

extension sizes { init(){ self = .unset } }

extension sizes: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension sizes {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension sizes {
    static func createEnum( from: String ) -> sizes {
        switch from {
        case "SZ20x24": return .sz20x24
        case "Sz20x24": return .sz20x24
        case "SZ21x24": return .sz20x24
        case "Sz21x24": return .sz20x24
        case "SZ24x20": return .sz24x20
        case "Sz24x20": return .sz24x20
        case "SZ24x24": return .sz24x24
        case "Sz24x24": return .sz24x24
        case "SZ29x34": return .sz29x34
        case "Sz29x34": return .sz29x34
        case "SZ29x40": return .sz29x40
        case "Sz29x40": return .sz29x40
        case "SZ29x24": return .sz29x24
        case "Sz29x24": return .sz29x24
        case "SZ38x30": return .sz38x30
        case "Sz38x30": return .sz38x30
        case "SZ30x35": return .sz30x35
        case "Sz30x35": return .sz30x35
        case "SZ59x65": return .sz59x65
        case "Sz59x65": return .sz59x65
        default:        return .unset
        }
    }
}
