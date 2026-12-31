//
//  Mask Extensions.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/12/2023.
//

import Foundation


// TODO: Set up so that all Masks and Group Associations can be readily parameterised
// MARK: --- Identification
extension denominations            { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011 }
extension currencies               { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1100 }
extension halfPenny                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_0000 }
extension FaceValue                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1111_1110_0000 }
// FIXME: Next line part of the FaceValue hack that needs fixing
extension FaceValue                { static let fullMask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1111_1111_1111 }
extension countries                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_1000_0000_0000_0000 }
extension StampColour              { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_1111_1100_0000_0000_0000_0000 }

// MARK: --- Dates
// Baseline Day, Month, Year Masks
extension scDay                    { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_1111 }
extension scMonth                  { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_1110_0000 }
extension scYear                   { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1111_1111_1110_0000_0000 }
// Three 20-bit dates occupy bits 0–59. Bits 60–63 are free.
extension StampCatDate             { static let issueDateMask:      UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1111_1111_1111_1111_1111 }
extension StampCatDate             { static let withdrawalDateMask: UInt64 = 0b0000_0000_0000_0000_0000_0000_1111_1111_1111_1111_1111_0000_0000_0000_0000_0000 }
extension StampCatDate             { static let barCodeDateMask:    UInt64 = 0b0000_1111_1111_1111_1111_1111_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }


// MARK: --- Features Group 1
extension gums                     { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111 }
extension papers                   { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1000 }
extension phLayouts                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1000_0000 }
extension phInks                   { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1000_0000_0000 }
extension phWidths                 { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1000_0000_0000_0000 }
extension printers                 { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1000_0000_0000_0000_0000 }
extension printingMethods          { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_1000_0000_0000_0000_0000_0000 }

// MARK: --- Features Group 2
extension backPrints               { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111 }
extension ellipticalPerfTypes      { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_1000 }
extension perforations             { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1110_0000 }
extension portraits                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_0000_0000 }
extension securityCodes            { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1100_0000_0000 }
extension sizes                    { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1111_0000_0000_0000 }
extension varnishes                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_0000_0000_0000_0000 }

// MARK: --- Production Variants
extension dops                     { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111 }
extension fonts                    { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_1000 }
extension headTypes                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_1110_0000 }
extension PerfEdgesStyle           { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0001_1111_1110_0000_0000 }
//extension perforator               { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_0000_0000_0000_0000 }
extension phScreens                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1110_0000_0000_0000_0000 }
extension regionalSymbolTypes      { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_0000_0000_0000_0000_0000 }
extension screenedValues           { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1100_0000_0000_0000_0000_0000 }
extension valuePositionsHorizontal { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_0000_0000_0000_0000_0000_0000 }
extension valuePositionsVertical   { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_1100_0000_0000_0000_0000_0000_0000 }
extension valueShapes              { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0111_0000_0000_0000_0000_0000_0000_0000 }

// MARK: --- Individual Perforation Edges
// Bits 0–7 form the value stored in bits 9–16 of the production variants word by PerfEdgesStyle.mask.
extension perfLeft                 { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011 }
extension perfRight                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1100 }
extension perfTop                  { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0011_0000 }
extension perfBottom               { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1100_0000 }

// MARK: --- To Categorise
// Source-only fields.
extension sourceClasses           { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0111_0000 }
extension sourceTypes             { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_1111 }


// MARK: --- Errors
//extension missingPh                { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
//extension displacedPh              { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
//extension narrowPh                 { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
//extension broadPh                  { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
//extension tintedPh                 { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
//extension imperforate              { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
//extension minorConstantFlaw        { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }


// MARK: --- Varieties
//extension pin17                    { static let mask: UInt64 = 0b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000 }
// Thin, thick, translucent and ribbed paper
// Glossy or Dull surface finish
// Coating (Silicone, Silicone Omitted)


