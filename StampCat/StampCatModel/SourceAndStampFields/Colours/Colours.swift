//
//  Colours.swift
//  StampCat
//
//  Created by Anthony Stanners on 09/07/2023.
//

import Foundation


enum StampColour: Equatable, HasMask, Codable, Hashable {
    
    case unset( String )
    case colour( colourNames )
    
    private var colourName: colourNames {
        if case .colour(let name) = self { return name }
        return .unset
    }

    func isSet() -> Bool { colourName != .unset }

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.colourName == rhs.colourName
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(colourName)
    }
}

// MARK: --- Initialiser
extension StampColour {
    init() {
        self = .unset( gUnset )
    }
}

// MARK: --- CustomStringconvertible conformance
extension StampColour {
    var description: String { get {
        switch self {
        case .unset(_):
            return gUnset
        case .colour( let v ):
            return v.rawValue
        }
    }}
}

// MARK: --- CompactCoded conformance (cannot override defaults so protocol not mentioned)
extension StampColour {
    var compactCodedValue: UInt64 { colourName.getOrdinalValue }

    static func reCreateFromCompactCode( val: UInt64 ) -> StampColour {
        let name = colourNames.reCreateFromCompactCode(val: val)
        return name == .unset ? StampColour() : .colour(name)
    }
}

extension StampColour {
    static func createColourFromString( from: String ) -> StampColour {
        return .colour( colourNames.createEnum( from: from ) )
    }
}

// TODO: Implement a Translation function that takes a <FaceValue, Wiki stampColour>
// ... and returns a PO COlour, or Gibbons colour etc
enum colourGroup {
    case poColours
    case gibbonsColours
    case deegamColours
}

//struct ColourSet: Equatable, CustomStringConvertible/*, HasMask, CompactCodeableStruct*/ {
//
//    static var colourGroupInUse: colourGroup = .poColours
//
//    var colours: [ colourGroup: colours ]
////    var col: colours = .unset
//
//    var getCompactCodedValue: UInt64 { get {
//        return colours[ ColourSet.colourGroupInUse ]?.getCompactCodedValue ?? 0
//    }}
//
//    static func reCreateFromCompactCode( val: UInt64 ) -> ColourSet {
//        return ColourSet( colour: colours.reCreateFromCompactCode( val: val ) )
//    }
//
//    init(){ }
//
//    init(colour: colours) {
//        self.col = colour
//    }
//
//    var compactCodedValue: UInt64 { get {
//        return col.getCompactCodedValue
//    }
//    }
//
//    mutating func setColour( colour: colours ) -> Void {
//        self.col = colour
//    }
//
//    static func createColourFromString( from: String ) -> ColourSet {
//        let s = from.normalised( )
//        for c in colours.allCases {
//            if s == c.rawValue.normalised( ) {
//                return ColourSet( colour: c )
//            }
//        }
//        return ColourSet( colour: .unset )
//    }
//
//    func isSet() -> Bool {
//        return col != .unset
//    }
//
//    enum colourScheme {
//        case po
//        case gibbons
//        case deegam
//    }
//
//    static var colSchemeInUse: colourScheme = .po
//
//    private func asString()-> String {
//        return col.rawValue
//    }
//
//    var description: String { return asString() }
//    // If the implementation above changes Tests need revisiting.
//    // Only asString is tested exhaustively ... not .describing
//
//    static func == (lhs: ColourSet, rhs: ColourSet) -> Bool {
//        return lhs.col == rhs.col
//    }
//}

enum colourNames: String, CaseIterable, CompactCodeableEnum, HasOrdinalValue, EnumAccessible, Codable {
    
    init() {
        self = .unset
    }
    
    func isSet() -> Bool {
        self != .unset
    }
    
    typealias T = Self
    
    case unset              = "Unset"
    case multiStampPane     = "Multi Stamp Pane"
    
    // Wiki Colours - PreDecimal
    case blue               = "Blue"
    case blueAndDeepBlue    = "Blue and Deep Blue"
    case blueBlack          = "Blue Black"
    case brightVermillion   = "Bright Vermillion"
    case darkGreen          = "Dark Green"
    case deepSepia          = "Deep Sepia"               // Not in Wiki see 4d stamp
    case drab               = "Drab"
    case emerald            = "Emerald"
    case lakeBrown          = "Lake Brown"
    case lightTurquoiseBlue = "Light Turquoise Blue"
    case orangeAndBlack     = "Orange and Black"
    case orangeBrown        = "Orange Brown"
    case olive              = "Olive"
    case paleViolet         = "Pale Violet"
    case peatBrown          = "Peat Brown"
    case purple             = "Purple"
    case raspberryRed       = "Raspberry Red"
    case sapphireBlue       = "Sapphire Blue"
    case sepia              = "Sepia"
    case vermillion         = "Vermillion"
    case violet             = "Violet"
    
    // Wiki Colours - Decimal
    case black              = "Black"
    case blackAndCream      = "Black and Cream"
    case crimson            = "Crimson"
    case deepFlame          = "Deep Flame"      // Added by me as a listed colour variety
    case deepGreyGreen      = "Deep Grey-Green"
    case flame              = "Flame"
    case turquoise          = "Turquoise"
}

extension colourNames {
    static func createEnum(from: String) -> colourNames {
        switch from {
        case "Black":                   return .black
        case "Black&Cream":             return .blackAndCream
        case "BlackAndCream":           return .blackAndCream
        case "Blue":                    return .blue
        case "Blue&DeepBlue":           return .blueAndDeepBlue
        case "BlueAndDeepBlue":         return .blueAndDeepBlue
        case "BrightVermillion":        return .brightVermillion
        case "Crimson":                 return .crimson
        case "DarkGreen":               return .darkGreen
        case "Deep-Sepia":              return .deepSepia
        case "DeepFlame":               return .deepFlame
        case "DeepGreyGreen":           return .deepGreyGreen
        case "DeepSepia":               return .deepSepia
        case "Drab":                    return .drab
        case "Emerald":                 return .emerald
        case "Flame":                   return .flame
        case "LightTurquoiseBlue":      return .lightTurquoiseBlue
        case "Olive":                   return .olive
        case "Orange&Black":            return .orangeAndBlack
        case "OrangeAndBlack":          return .orangeAndBlack
        case "OrangeBrown":             return .orangeBrown
        case "PaleViolet":              return .paleViolet
        case "PeatBrown":               return .peatBrown
        case "Purple":                  return .purple
        case "RaspberryRed":            return .raspberryRed
        case "BlueBlack":               return .blueBlack
        case "SapphireBlue":            return .sapphireBlue
        case "Sepia":                   return .sepia
        case "Turquoise":               return .turquoise
        case "LakeBrown":               return .lakeBrown
        case "Vermillion":              return .vermillion
        case "Violet":                  return .violet
            
        default:                        return .unset
        }
    }
    
    // TODO: *** Implement this check
//    static func isWikiColour( col: colourNames ) -> Bool {
//        return true
//    }
}





