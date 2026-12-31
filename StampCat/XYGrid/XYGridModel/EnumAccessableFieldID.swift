//
//  EnumAccessibleFieldID.swift
//
//  Created by Anthony Stanners on 29/05/2023.
//

import Foundation

// MARK: --- EnumAccessibleFieldID
///
/// An enumeration of all the EnumAccessibleFields.
///
/// An EnumAccessibleFieldID is an identifier for a field in an EnumAccessibleRecord
/// This enumeration is a superset of all the possible fields that may be in any EnumAccessibleRecord
enum EnumAccessibleFieldID: String, CaseIterable, Identifiable, CustomStringConvertible, Codable, Equatable, Hashable {
    
    // MARK: --- Public
    
    static let fieldNotUsed: String = "FieldNotUsed"
    
    case recordKey                  = "Key"
    
    case aliases                    = "Aliases"
    case backPrint                  = "Back Print"
    case barCodeDate                = "BarCode Date"
    case catalogueEntry             = "Catalogue Refs"
    case colour                     = "Colour"
    case country                    = "Country"
    case currency                   = "Currency"
    case denomination               = "Denomination"
    case dop                        = "Dir of Print"
    case ellipticalPerfType         = "Elliptical Perf Type"
    case equivalentSourceList       = "Equivalent Sources"
    case faceValue                  = "Face Value"
    case font                       = "Font"
    case gum                        = "Gum"
    case headType                   = "Head Type"
    case issueDate                  = "Date Issued"
    case notes                      = "Notes"
    case paneID                     = "Pane/Source ID"
    case paper                      = "Paper"
    case perforation                = "Perforation"
    case perfEdgesStyle             = "Edges (LRTB)"
    case phLayout                   = "Ph Layout"
    case phInk                      = "Ph Ink"
    case phScreen                   = "Ph Screen"
    case phWidth                    = "Ph Width"
    case portrait                   = "Portrait"
    case printer                    = "Printer"
    case printingMethod             = "Printing Method"
    case referencesEntry            = "References"
    case regionalSymbolType         = "Regnl Symbol Type"
    case screenedValue              = "Screened Value"
    case securityCode               = "Security Code"
    case size                       = "Size"
    case sourceClass                = "Source Class"
    case sourceFileName             = "Source Filename"
    case sourceName                 = "Source Name"
    case sourceType                 = "Source Type"
    case sourceList                 = "Sources List"
    case sourceLayout               = "Source Layout"
    case stampsCreated              = "Stamps Created"
    case valuePositionHorizontal    = "Value Pos Horiz"
    case valuePositionVertical      = "Value Pos Vert"
    case valueShape                 = "Value Shape"
    case varnish                    = "Varnish"
    case withdrawalDate             = "Date Withdrawn"
    case empty                      = "Empty"

    
    // MARK: --- Identifiable conformance
    
    var id: Self { return self }
    
    // MARK: --- CustomStringConvertable conformance
    
    var description: String { return self.rawValue }
    
}


extension EnumAccessibleFieldID {
    
    // MARK: --- Public Static properties
    
//    static var allFields: [ EnumAccessibleFieldID ] = [
//    ]
    
    static var possibleStampSelectorFieldsMint: [ EnumAccessibleFieldID ] = [
        
        .recordKey,
        .backPrint,
        .barCodeDate,
        .colour,
        .country,
//      .currency,       Currency is encoded in FaceValue for Stamps
        .denomination,
        .dop,
        .ellipticalPerfType,
        .faceValue,
        .font,
        .gum,
        .headType,
        .paper,
        .perforation,
        .perfEdgesStyle,
        .phLayout,
        .phScreen,
        .phInk,
        .phWidth,
        .portrait,
        .printingMethod,
        .regionalSymbolType,
        .screenedValue,
        .securityCode,
        .size,
        .valuePositionHorizontal,
        .valuePositionVertical,
        .valueShape,
        .varnish
    ]
    
    
    static var possibleStampSelectorFieldsUsed: [ EnumAccessibleFieldID ] = [
        .recordKey,
        // Leave the commented out lines so we know what is not included
//        .backPrint,
            .barCodeDate,
        .colour,
        .country,
//        .currency,       Currency is encoded in FaceValue for Stamps
        .denomination,
        .dop,
        .ellipticalPerfType,
        .faceValue,
        .font,
//        .gum,
        .headType,
        .paper,
        .perforation,
        .perfEdgesStyle,
        .phLayout,
        .phScreen,
        .phInk,
        .phWidth,
        .portrait,
        .printingMethod,
        .regionalSymbolType,
        .screenedValue,
        .securityCode,
        .size,
//        .sourceType,
        .valuePositionHorizontal,
        .valuePositionVertical,
        .valueShape,
        .varnish
    ]
    
    // These are the base FieldsDpeths. They are hard coded
    // ... arrays for Mint. Used arrays are subsequently created
    static var minimalFieldsDepth: [ EnumAccessibleFieldID ] = [
        .recordKey,
        .faceValue,
        .colour,
        .country,
    ]
    
    static var averageFieldsDepth: [ EnumAccessibleFieldID ] = [
        .recordKey,
        .faceValue,
        .colour,
        .country,
        .denomination,
        .perforation,
        .phLayout,
        .phWidth,
        .phInk,
        .portrait,
        .printingMethod,
        .size,
    ]
    
    
    static var comprehensiveFieldsDepth: [ EnumAccessibleFieldID ] = [
        .recordKey,
        .faceValue,
        .colour,
        .country,
        .dop,
        .denomination,
        .gum,
        .perforation,
        .phLayout,
        .phWidth,
        .phInk,
        .phScreen,
        .portrait,
        .printingMethod,
        .backPrint,
        .ellipticalPerfType,
        .font,
        .headType,
        .paper,
        .size,
        .sourceType
    ]
    
    
    static var maximumFieldsDepth: [ EnumAccessibleFieldID ] = [
        .recordKey,
        .faceValue,
        .colour,
        .country,
        .denomination,
        .dop,
        .backPrint,
        .barCodeDate,
        .ellipticalPerfType,
        .font,
        .gum,
        .headType,
        .paper,
        .perforation,
        .perfEdgesStyle,
        .phLayout,
        .phScreen,
        .phInk,
        .phWidth,
        .portrait,
        .printingMethod,
        .regionalSymbolType,
        .screenedValue,
        .securityCode,
        .size,
        .sourceType,
        .valuePositionHorizontal,
        .valuePositionVertical,
        .valueShape,
        .varnish
    ]
    
    static var subSourceFields: [ EnumAccessibleFieldID ] = [
        .recordKey,
        .faceValue,
        .colour,
        .barCodeDate,
        .font,
        .phInk,
        .phWidth,
        .phScreen,
        .portrait,
        .valuePositionVertical,
        .valuePositionHorizontal,
        .valueShape
    ]
    
    
    static var sourceRecordFields: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.allCases.filter( { let s = SourceRecord(); return s.getFieldValueAsStringFromEnum(field: $0) != EnumAccessibleFieldID.fieldNotUsed } )
    }}
    
    
    // Arrays for Mint and Used
    static var minimumFieldsDepthMint: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.minimalFieldsDepth.filter( { possibleStampSelectorFieldsMint.contains( $0 ) } )
    }}
    
    
    static var minimumFieldsDepthUsed: [ EnumAccessibleFieldID ] { get {
        
        return  EnumAccessibleFieldID.minimalFieldsDepth.filter( { possibleStampSelectorFieldsUsed.contains( $0 ) } )
    }}
    
    
    static var averageFieldsDepthMint: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.averageFieldsDepth.filter( { possibleStampSelectorFieldsMint.contains( $0 ) } )
    }}
    
    
    static var averageFieldsDepthUsed: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.averageFieldsDepth.filter( { possibleStampSelectorFieldsUsed.contains( $0 ) } )
    }}
    
    
    static var maximumFieldsDepthMint: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.maximumFieldsDepth.filter( { possibleStampSelectorFieldsMint.contains( $0 ) } )
    }}
    
    
    static var maximumFieldsDepthUsed: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.maximumFieldsDepth.filter( { possibleStampSelectorFieldsUsed.contains( $0 ) } )
    }}
    
    
    static var comprehensiveFieldsDepthMint: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.comprehensiveFieldsDepth.filter( { possibleStampSelectorFieldsMint.contains( $0 ) } )
    }}
    
    
    static var comprehensiveFieldsDepthUsed: [ EnumAccessibleFieldID ] { get {
        
        return EnumAccessibleFieldID.comprehensiveFieldsDepth.filter( { possibleStampSelectorFieldsUsed.contains( $0 ) } )
    }}
    
    
}




