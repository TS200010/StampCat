//
//  StampRecord.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/05/2023.
//

import Foundation


struct StampRecord: EnumAccessibleRecord, HasDiscriminator, /*HasSelector,*/ Equatable, Identifiable, Codable, Hashable {
    

    // MARK: --- Static Methods
    
    static func createStampItemRecordFromCompactCode( code: String ) -> StampRecord {
        
        decodeCompactCode(code) ?? StampRecord()
    }

    static func decodeCompactCode(_ code: String) -> StampRecord? {
        let parts = code.split(separator: ".", maxSplits: 5, omittingEmptySubsequences: false)
        guard (2...5).contains(parts.count) else { return nil }
        var codes: [UInt64] = []
        for part in parts {
            guard let word = part.trimmingCharacters(in: .whitespacesAndNewlines).decodedCompactWord()
            else { return nil }
            codes.append(word)
        }
        var rec = StampRecord()
        // Identification
        do {
            let x = codes[0]
            let identificationMask = FaceValue.fullMask | countries.mask | StampColour.mask
            guard x & ~identificationMask == 0 else { return nil }
            rec.denomination = denominations.reCreateFromCompactCode(val: x.getBits(mask: denominations.mask))
            rec.faceValue = FaceValue.reCreateFromCompactCode(val: x & FaceValue.fullMask)
            rec.country = countries.reCreateFromCompactCode(val: x.getBits(mask: countries.mask))
            rec.colour = StampColour.reCreateFromCompactCode(val: x.getBits(mask: StampColour.mask))
        }

        // MARK: --- Dates
        do {
            let x = codes[1]
            rec.issueDate = StampCatDate.reCreateIssueDateFromCompactCode(
                val: x.getBits(mask: StampCatDate.issueDateMask))
            rec.withdrawalDate = StampCatDate.reCreateWithdrawalDateFromCompactCode(
                val: x.getBits(mask: StampCatDate.withdrawalDateMask))
            rec.barCodeDate = StampCatDate.reCreateBarCodeDateFromCompactCode(
                val: x.getBits(mask: StampCatDate.barCodeDateMask))
        }
        
        // MARK: --- Features 1
        if codes.count >= 3 {
            let x = codes[2]
            rec.gum                = gums.reCreateFromCompactCode(                val: x.getBits( mask: gums.mask ) )
            rec.paper              = papers.reCreateFromCompactCode(              val: x.getBits( mask: papers.mask ) )
            rec.phLayout           = phLayouts.reCreateFromCompactCode(       val: x.getBits( mask: phLayouts.mask ) )
            rec.phInk             = phInks.reCreateFromCompactCode(         val: x.getBits( mask: phInks.mask ) )
            rec.phWidth            = phWidths.reCreateFromCompactCode(        val: x.getBits( mask: phWidths.mask ) )
            rec.printer            = printers.reCreateFromCompactCode(            val: x.getBits( mask: printers.mask ) )
            rec.printingMethod     = printingMethods.reCreateFromCompactCode(     val: x.getBits( mask: printingMethods.mask ) )
        }
            
        // MARK: --- Features 2
        if codes.count >= 4 {
            let x = codes[3]
            rec.backPrint = backPrints.reCreateFromCompactCode(val: x.getBits(mask: backPrints.mask))
            rec.ellipticalPerfType = ellipticalPerfTypes.reCreateFromCompactCode(val: x.getBits(mask: ellipticalPerfTypes.mask))
            rec.perforation = perforations.reCreateFromCompactCode(val: x.getBits(mask: perforations.mask))
            rec.portrait = portraits.reCreateFromCompactCode(val: x.getBits(mask: portraits.mask))
            rec.securityCode = securityCodes.reCreateFromCompactCode(val: x.getBits(mask: securityCodes.mask))
            rec.size = sizes.reCreateFromCompactCode(val: x.getBits(mask: sizes.mask))
            rec.varnish = varnishes.reCreateFromCompactCode(val: x.getBits(mask: varnishes.mask))
        }

        // MARK: --- Production variants
        if codes.count >= 5 {
            let x = codes[4]
            rec.dop = dops.reCreateFromCompactCode(val: x.getBits(mask: dops.mask))
            rec.font = fonts.reCreateFromCompactCode(val: x.getBits(mask: fonts.mask))
            rec.headType = headTypes.reCreateFromCompactCode(val: x.getBits(mask: headTypes.mask))
            rec.perfEdgesStyle = PerfEdgesStyle.reCreateFromCompactCode(val: x.getBits(mask: PerfEdgesStyle.mask))
            rec.phScreen = phScreens.reCreateFromCompactCode(val: x.getBits(mask: phScreens.mask))
            rec.regionalSymbolType = regionalSymbolTypes.reCreateFromCompactCode(val: x.getBits(mask: regionalSymbolTypes.mask))
            rec.screenedValue = screenedValues.reCreateFromCompactCode(val: x.getBits(mask: screenedValues.mask))
            rec.valuePositionHorizontal = valuePositionsHorizontal.reCreateFromCompactCode(val: x.getBits(mask: valuePositionsHorizontal.mask))
            rec.valuePositionVertical = valuePositionsVertical.reCreateFromCompactCode(val: x.getBits(mask: valuePositionsVertical.mask))
            rec.valueShape = valueShapes.reCreateFromCompactCode(val: x.getBits(mask: valueShapes.mask))
        }

        // MARK: --- Errors
        if codes.count >= 6 {
            // TODO: Missing Phosphor
            // TODO: Imperforate
            // TODO: Displaced Phosphor
            // TODO: Minor Constant Flaw
        }
        return rec
    }

    static func selectedCompare( lhs: Self, rhs: Self, fields: [ EnumAccessibleFieldID ] ) -> Bool {

        for i in 0...fields.count-1 {
            if lhs.getFieldValueAsStringFromEnum(field: fields[i]) != rhs.getFieldValueAsStringFromEnum(field: fields[i]) {
                return false
            }
        }
        return true
    }
    
    
    // MARK: --- Public

    // MARK: --- Internal Properties

    // New stored properties participate in philatelic comparison by default.
    // If a field is philatelically irrelevant, reset it on the copy in `philatelicSignature`.
    
    var aliases = Aliases()
    
    var backPrint = backPrints()
    
    var barCodeDate = StampCatDate()
    
    var catalogueEntry = StringList()
    
    var colour = StampColour()
    
    var country = countries()

// Try removing this for Stamps as its encoded in the FaceValue
//    var currency = currencies()

    var denomination = denominations()
    
    var dop = dops()
      
    var ellipticalPerfType = ellipticalPerfTypes()
    
    var faceValue = FaceValue()
    
    var font = fonts()
    
    var gum = gums()
    
    var headType = headTypes()
    
    var issueDate = StampCatDate()
    
    var notes = String("")
    
    var paper = papers()
    
    var perfEdgesStyle = PerfEdgesStyle()
    
    var perforation = perforations()
    
    var phScreen = phScreens()
    
    var phInk = phInks()

    var phLayout = phLayouts()
    
    var phWidth = phWidths()
    
    var portrait = portraits()
    
    var printer = printers()
    
    var printingMethod = printingMethods()
    
    var referenceEntry = StringList()
    
    var regionalSymbolType = regionalSymbolTypes()
    
    var screenedValue = screenedValues()
    
    var securityCode = securityCodes()
    
    var size = sizes()
    
    var sourceList = StringList()
    
    var sourceName = String("")
    
    var valuePositionHorizontal = valuePositionsHorizontal()
    
    var valuePositionVertical = valuePositionsVertical()
    
    var valueShape = valueShapes()
    
    var varnish = varnishes()
    
    var withdrawalDate = StampCatDate()
    
    
    // MARK: --- Initialisers
    
    init(){}
    
    init( initValues: StampRecord )
    {
        self = initValues
        self.id = UUID()
    }
    
    func isEmpty() -> Bool {
        philatelicSignature == Self.signatureDefaults.philatelicSignature
    }

    func possibleSourceTypes(in sources: SourceRecordsCollection) -> Set<sourceTypes> {
        let keys = Set(sourceList.elements)
        return Set(sources.records.lazy.filter { keys.contains($0.recordKey) }.map { $0.sourceType })
    }

    public func getCompactCodedRepresentation( form: CompactCodeableForms ) -> String {
        
        // TODO: Implement CompactCodeableForms
        assert( form == .full )
        
        // Construct Identification
        // A populated face value owns its denomination. Otherwise retain the standalone field.
        guard var identWIP = faceValue.checkedCompactCode else { return "" }
        if identWIP == 0 {
            identWIP.setBits(mask: denominations.mask, newValue: denomination.getOrdinalValue)
        }
        identWIP.setBits(mask: countries.mask, newValue: country.getOrdinalValue)
        identWIP.setBits(mask: StampColour.mask, newValue: colour.compactCodedValue)

        // Construct Dates
        var datesWIP: UInt64 = 0
        datesWIP.setBits(mask: StampCatDate.issueDateMask, newValue: issueDate.compactCodedValue)
        datesWIP.setBits(mask: StampCatDate.withdrawalDateMask, newValue: withdrawalDate.compactCodedValue)
        datesWIP.setBits(mask: StampCatDate.barCodeDateMask, newValue: barCodeDate.compactCodedValue)

        // Construct Features1
        var feat1WIP: UInt64 = 0
        feat1WIP.setBits( mask: gums.mask,                newValue: gum.getOrdinalValue )
        feat1WIP.setBits( mask: papers.mask,              newValue: paper.getOrdinalValue )
        feat1WIP.setBits( mask: phLayouts.mask,           newValue: phLayout.getOrdinalValue )
        feat1WIP.setBits( mask: phInks.mask,              newValue: phInk.getOrdinalValue )
        feat1WIP.setBits( mask: phWidths.mask,            newValue: phWidth.getOrdinalValue )
        feat1WIP.setBits( mask: printers.mask,            newValue: printer.getOrdinalValue )
        feat1WIP.setBits( mask: printingMethods.mask,     newValue: printingMethod.getOrdinalValue )

        // Features 2
        var feat2WIP: UInt64 = 0
        feat2WIP.setBits(mask: backPrints.mask, newValue: backPrint.getOrdinalValue)
        feat2WIP.setBits(mask: ellipticalPerfTypes.mask, newValue: ellipticalPerfType.getOrdinalValue)
        feat2WIP.setBits(mask: perforations.mask, newValue: perforation.getOrdinalValue)
        feat2WIP.setBits(mask: portraits.mask, newValue: portrait.getOrdinalValue)
        feat2WIP.setBits(mask: securityCodes.mask, newValue: securityCode.getOrdinalValue)
        feat2WIP.setBits(mask: sizes.mask, newValue: size.getOrdinalValue)
        feat2WIP.setBits(mask: varnishes.mask, newValue: varnish.getOrdinalValue)

        // Production variants
        var pVarWIP: UInt64 = 0
        pVarWIP.setBits(mask: dops.mask, newValue: dop.getOrdinalValue)
        pVarWIP.setBits(mask: fonts.mask, newValue: font.getOrdinalValue)
        pVarWIP.setBits(mask: headTypes.mask, newValue: headType.getOrdinalValue)
        pVarWIP.setBits(mask: PerfEdgesStyle.mask, newValue: perfEdgesStyle.compactCodedPerfEdgesStyle)
        pVarWIP.setBits(mask: phScreens.mask, newValue: phScreen.getOrdinalValue)
        pVarWIP.setBits(mask: regionalSymbolTypes.mask, newValue: regionalSymbolType.getOrdinalValue)
        pVarWIP.setBits(mask: screenedValues.mask, newValue: screenedValue.getOrdinalValue)
        pVarWIP.setBits(mask: valuePositionsHorizontal.mask, newValue: valuePositionHorizontal.getOrdinalValue)
        pVarWIP.setBits(mask: valuePositionsVertical.mask, newValue: valuePositionVertical.getOrdinalValue)
        pVarWIP.setBits(mask: valueShapes.mask, newValue: valueShape.getOrdinalValue)

        return [identWIP, datesWIP, feat1WIP, feat2WIP, pVarWIP]
            .map { $0.encode64() }.joined(separator: " . ")
    }

    mutating func unsetFieldValueFromEnum( field: EnumAccessibleFieldID ) {
        
        switch field{
            
        case .recordKey:                return // We never want to change this value
            
        // TODO: Think through if this should actually reset something
        case .aliases:                  return // Not sure this is correct
        case .backPrint:                backPrint = .unset
        case .barCodeDate:              barCodeDate = StampCatDate()
        case .catalogueEntry:           return // Not used by Stamps
        case .colour:                   colour = .unset("")
        case .country:                  country = .unset
        case .currency:                 return // Currency is a part of faceValue
        case .denomination:             denomination = .unset
        case .dop:                      dop = .unset
        case .ellipticalPerfType:       ellipticalPerfType = .unset
        case .equivalentSourceList:     return // Not used by Stamps
        case .faceValue:                faceValue = FaceValue()
        case .font:                     font = .unset
        case .gum:                      gum = .unset
        case .headType:                 headType = .unset
        case .issueDate:                issueDate = StampCatDate()
        case .notes:                    notes = gUnset
        case .paneID:                   return // Not used by Stamps
        case .paper:                    paper = .unset
        case .perforation:              perforation = .unset
        case .perfEdgesStyle:           perfEdgesStyle = PerfEdgesStyle()
        case .phLayout:                 phLayout = .unset
        case .phInk:                    phInk = .unset
        case .phWidth:                  phWidth = .unset
        case .phScreen:                 phScreen = .unset
        case .portrait:                 portrait = .unset
        case .printer:                  printer = .unset
        case .printingMethod:           printingMethod = .unset
        case .referencesEntry:          return // Not used by Stamps
        case .regionalSymbolType:       regionalSymbolType = .unset
        case .screenedValue:            screenedValue = .unset
        case .securityCode:             securityCode = .unset
        case .size:                     size = .unset
        case .sourceClass:              return // Not used by Stamps
        case .sourceFileName:           return // Not used by Stamps
        case .sourceName:               sourceName = gUnset
        case .sourceList:              return // Not used by Stamps
        case .sourceLayout:             return // Not used by Stamps
        case .sourceType:               return // Not used by Stamps
        case .stampsCreated:            return // Not used by Stamps
        case .valuePositionHorizontal:  valuePositionHorizontal = .unset
        case .valuePositionVertical:    valuePositionVertical = .unset
        case .valueShape:               valueShape = .unset
        case .varnish:                  varnish = .unset
        case .withdrawalDate:           withdrawalDate = StampCatDate()
            
        case .empty:                    return
        }
    }
    
    
    func getFieldValueAsStringFromEnum( field: EnumAccessibleFieldID ) -> String {
        
        switch field {
        case .recordKey:                return RecordKey( recordKey )
            
        case .aliases:                  return aliases.description
        case .backPrint:                return backPrint.description
        case .barCodeDate:              return barCodeDate.description
        case .catalogueEntry:           return EnumAccessibleFieldID.fieldNotUsed
        case .colour:                   return colour.description
        case .country:                  return country.description
        case .currency:                 return EnumAccessibleFieldID.fieldNotUsed
        case .denomination:             return denomination.description
        case .dop:                      return dop.description
        case .ellipticalPerfType:       return ellipticalPerfType.description
        case .equivalentSourceList:     return EnumAccessibleFieldID.fieldNotUsed
        case .faceValue:                return faceValue.description
        case .font:                     return font.description
        case .gum:                      return gum.description
        case .headType:                 return headType.description
        case .issueDate:                return issueDate.description
        case .notes:                    return notes
        case .paneID:                   return EnumAccessibleFieldID.fieldNotUsed
        case .paper:                    return paper.description
        case .perfEdgesStyle:           return perfEdgesStyle.description
        case .perforation:              return perforation.description
        case .phLayout:                 return phLayout.description
        case .phScreen:                 return phScreen.description
        case .phInk:                    return phInk.description
        case .phWidth:                  return phWidth.description
        case .portrait:                 return portrait.description
        case .printer:                  return printer.description
        case .printingMethod:           return printingMethod.description
        case .referencesEntry:          return EnumAccessibleFieldID.fieldNotUsed
        case .regionalSymbolType:       return regionalSymbolType.description
        case .securityCode:             return securityCode.description
        case .screenedValue:            return screenedValue.description
        case .size:                     return size.description
        case .sourceClass:              return EnumAccessibleFieldID.fieldNotUsed
        case .sourceFileName:           return EnumAccessibleFieldID.fieldNotUsed
        case .sourceName:               return sourceName
        case .sourceLayout:             return EnumAccessibleFieldID.fieldNotUsed
        case .sourceList:              return sourceList.description
        case .sourceType:               return EnumAccessibleFieldID.fieldNotUsed
        case .stampsCreated:            return EnumAccessibleFieldID.fieldNotUsed
        case .valuePositionVertical:    return valuePositionVertical.description
        case .valuePositionHorizontal:  return valuePositionHorizontal.description
        case .valueShape:               return valueShape.description
        case .varnish:                  return varnish.description
        case .withdrawalDate:           return withdrawalDate.description
            
        case .empty:                    return ""
        }
    }
    
    // TODO: I wish this could be abstracted to a protocol but I can't figure out how!
    // TODO: Furthermore, this can't be in the extension  as extensions cannot have var's
//    var codedFeatures: [[EnumAccessibleFieldID]] =
//    [
//        [.denomination, .currency, .faceValue, .country, .colour],
//        [.size],
//        [.phInk]
//    ]
    
    // Reuse one default stamp so all comparison copies share the same UUID.
    private static let signatureDefaults = StampRecord()

    /// Clears identity, metadata and derived links on a temporary copy so that
    /// `==` compares the remaining philatelic fields without changing the original.
    /// The selector also uses this copy to detect duplicates before adding aliases.
    var philatelicSignature: StampRecord {
        let defaults = Self.signatureDefaults
        var copy = self
        copy.recordKey = defaults.recordKey
        copy.name = defaults.name
        copy.sourceName = defaults.sourceName
        copy.notes = defaults.notes
        copy.catalogueEntry = defaults.catalogueEntry
        copy.id = defaults.id
        copy.aliases = defaults.aliases
        copy.sourceList = defaults.sourceList
        copy.referenceEntry = defaults.referenceEntry
        copy.issueDate = defaults.issueDate
        copy.withdrawalDate = defaults.withdrawalDate
        copy.discriminator = defaults.discriminator
        return copy
    }

    // MARK: --- Identifiable conformance
    
    var id = UUID()
    
    
    // MARK: --- EnumAccessableRecord conformance
    
    var recordKey = RecordKey( gUnset )
    
    var name: String = gUnset
    
    
    // MARK: --- HasDiscriminator conformance
    
    var discriminator: Discriminator = Discriminator()
    
    
    // MARK: --- HasSelector conformance
    
//    var stampSelector: StampSelector = StampSelector()
}
