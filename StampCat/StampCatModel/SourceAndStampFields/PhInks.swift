//
//  PhInks.swift
//  StampCat
//
//  Created by Anthony Stanners on 20/06/2023.
//

import Foundation

// https://www.gbps.org.uk/displays/britains-marvelous-machins/synopsis.pdf

// Observational PHINK vocabulary; catalogue/designation cross-reference.
// Preserve the ink distinctions listed by collectors without adding a separate
// fluorescence characteristic. VIOLET describes the short-wave afterglow;
// Y/B/YG/GY refer to yellow, blue, yellow-green and green-yellow fluorescence.
// The "2" designations retain the catalogued A2 formulations as separate types.
//
// DSL                 Gibbons / MCC             Deegam
// BLUE-GREEN          B1                         B1
// BLUE                B2                         B2
// VIOLET              B3                         B3 / SA
// VIOLET-FAINT        NPI / A                    A
// VIOLET-Y            C                          AY (formerly C)
// VIOLET-YG                                     AY2
// VIOLET-GY                                     AY3
// VIOLET2-Y                                     A2Y
// VIOLET-B            b                          AB
// VIOLET2-B                                     A2B (dull or brightness unspecified)
// VIOLET2-B-BRIGHT                              A2B bright fluorescence
// GREEN-YELLOW                                  JET
//
// B1 is greenish-blue; recorded on the 1972 2½p phosphor error. B2 is
// bright blue, retained for completeness although not recorded on Machins.
// B3/SA: Deegam C6-6 and C6-28 (table, note 3) distinguish gravure B3
// from the lithographic equivalent SA (sulphanilic acid activator). Their
// listed UV reactions are the same; printing process is recorded separately.
// NPI (Harrison B8) is A: its bands are less visible in daylight, not
// necessarily weaker in UV afterglow.
// Deegam C6-12 renames C as AY; these are not separate inks.
// A2Y is recorded on the 38p Enschede issue (Novaglow).
// AB and A2B are retained even where a single stamp cannot be assigned
// confidently to one or the other by inspection alone.
// JET is a greenish-yellow afterglow, distinct from the fluorescence of AY3.
// Sources differ on whether JET was an error; retain it as a variety.
// Do not use the unsupported former D and D2 classifications.
//

enum phInks: String, EnumAccessible {
    
    typealias T = Self
    
    case unset               = "Unset"
    case blueGreen           = "Blue-Green"
    case blue                = "Blue"
    case violet              = "Violet"
    case violetFaint         = "Violet-Faint"
    case violetYellow        = "Violet-Y"
    case violetYellowGreen   = "Violet-YG"
    case violetGreenYellow   = "Violet-GY"
    case violet2Yellow       = "Violet2-Y"
    case violetBlue          = "Violet-B"
    // Deegam C6-14/15: in September 2015 the A2B pigment changed from
    // bright to duller blue fluorescence; the phosphor specification was unchanged.
    // VIOLET2-B covers standard A2B (dull or brightness unspecified);
    // VIOLET2-B-BRIGHT identifies explicitly recorded bright A2B.
    // No separate dull designation or fluorescence field: unspecified brightness
    // must not be interpreted as confirmed dull fluorescence.
    case violet2Blue         = "Violet2-B"
    case violet2BlueBright   = "Violet2-B-Bright"
    case greenYellow         = "Green-Yellow"
    case notRelavent         = "Not Relavent"
    case none                = "None"
}

extension phInks { init(){ self = .unset } }

extension phInks: CustomStringConvertible{
    var description: String { return self.rawValue }
}

extension phInks {
    func isSet() -> Bool {
        return self != .unset
    }
}

extension phInks {
    static func createEnum( from: String ) -> phInks {
        switch from.uppercased() {
        case "BLUE-GREEN", "B1", "PH-B1": return .blueGreen
        case "BLUE", "B2", "PH-B2": return .blue
        case "VIOLET", "B3", "PH-B3", "SA": return .violet
        case "VIOLET-FAINT", "PH-A", "NPI", "A": return .violetFaint
        case "VIOLET-Y", "AY", "PH-C", "C": return .violetYellow
        case "VIOLET-YG", "AY2": return .violetYellowGreen
        case "VIOLET-GY", "AY3": return .violetGreenYellow
        case "VIOLET2-Y", "A2Y": return .violet2Yellow
        case "VIOLET-B", "AB": return .violetBlue
        case "VIOLET2-B", "A2B": return .violet2Blue
        case "VIOLET2-B-BRIGHT": return .violet2BlueBright
        case "GREEN-YELLOW", "JET": return .greenYellow
        case "NOT-RELAVENT", "NOTRELAVENT", "NOT RELAVENT": return .notRelavent
        case "NONE": return .none
        default: return .unset
        }
    }
}
