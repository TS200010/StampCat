//
//  SourceRecord.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/05/2023.
//

import Foundation

struct SourceRecord: EnumAccessibleRecord, Equatable, Identifiable, Codable {
    
    // MARK: --- Public
    
    // MARK: --- Internal Properties

    // New stored properties participate in philatelic comparison by default.
    // If a field is philatelically irrelevant, reset it on the copy in `philatelicSignature`.
    
    var backPrint = backPrints()
    
    var barCodeDate = StampCatDate()
    
    var catalogueEntry = StringList()
    
    var colour = StampColour()
    
    var country = countries()
    
    var currency = currencies()
    
    var denomination = denominations()
    
    var dop = dops()
    
    var ellipticalPerfType = ellipticalPerfTypes()
    
    var equivalentSourceList = StringList()
    
    var faceValue = FaceValue()
    
    var font = fonts()
    
    var gum = gums()
    
    var headType = headTypes()
    
    var issueDate = StampCatDate()
    
    var notes = String("")
    
    var paneID = PaneID( gUnset )
    
    var paper = papers()
    
    var perfEdgesStyle = PerfEdgesStyle()
    
    var perforation = perforations()
    
    var phLayout = phLayouts()
    
    var phScreen = phScreens()
    
    var phInk = phInks()

    var phWidth = phWidths()
    
    var portrait = portraits()
    
    var printer = printers()
    
    var printingMethod = printingMethods()
    
    var referencesEntry = StringList()
    
    var regionalSymbolType = regionalSymbolTypes()
    
    var screenedValue = screenedValues()
    
    var securityCode = securityCodes()
    
    var size = sizes()
    
    var sourceClass = sourceClasses()

    var sourceFileName = String( gUnset )
    
    var sourceName = String( gUnset )
    
    var sourceType = sourceTypes()

    var stampsCreated = StampsCreated()

    // Position-specific stamp records; the layout starts unset.
    var subSources = SubSourceStore()
    
    var valuePositionHorizontal = valuePositionsHorizontal()
    
    var valuePositionVertical = valuePositionsVertical()
    
    var valueShape = valueShapes()
    
    var varnish = varnishes()
    
    var withdrawalDate = StampCatDate()
    
    
    // MARK: --- Initialisers
    
    init(){}

    init( initValues: SourceRecord ) {
    
        self = initValues
    }

    init( sourceType: sourceTypes ) {
    
        self.sourceType = sourceType
    }
    
    
    // MARK: --- Internal Methods
    
    func isEmpty()->Bool {
        
        return sourceType == .unset
    }
    
    
    func isSkeleton() -> Bool {
        
        // FIXME: This is a bit of a hack that is going to break at some point
        return issueDate.description != gUnset && printer.description != gUnset && printer == .unset && gum == .unset && paper == .unset
    }
    
    
   mutating func copyUnsetFields ( from: SourceRecord ) -> Void {
        
        for field in EnumAccessibleFieldID.sourceRecordFields {
            
            switch field {
                
            case .recordKey:
                // Should never happen!
                if recordKey == gUnset {
                    assert( false)
                }
                    
            case .aliases:
                // Not implemented for SourceRecord
                break
                
            case .backPrint:
                if backPrint == .unset { backPrint = from.backPrint }
                
            case .barCodeDate:
                if !barCodeDate.isSet() { barCodeDate = from.barCodeDate }
                
            case .catalogueEntry:
                if !catalogueEntry.isSet() { catalogueEntry = from.catalogueEntry }
                
            case .colour:
                if !colour.isSet() { colour = from.colour }
                
            case .country:
                if !country.isSet() { country = from.country }
            
            case .currency:
                if !currency.isSet() { currency = from.currency }
                
            case .denomination:
                if !denomination.isSet() { denomination = from.denomination }
                
            case .dop:
                if !dop.isSet() { dop = from.dop }
                
            case .ellipticalPerfType:
                if !ellipticalPerfType.isSet() { ellipticalPerfType = from.ellipticalPerfType }
                
            case .equivalentSourceList:
                if !equivalentSourceList.isSet() { equivalentSourceList = from.equivalentSourceList }
                
            case .faceValue:
                if !faceValue.isSet() { faceValue = from.faceValue }
                
            case .font:
                if !font.isSet() { font = from.font }
                
            case .gum:
                if !gum.isSet() { gum = from.gum }
                
            case .headType:
                if !headType.isSet() { headType = from.headType }
                
            case .issueDate:
                if !issueDate.isSet() { issueDate = from.issueDate }
                
            case .notes:
                if !notes.isSet() { notes = from.notes }
                
            case .paneID:
                if !paneID.isSet() { paneID = from.paneID }
                
            case .paper:
                if !paper.isSet() { paper = from.paper }
                
            case .perforation:
                if !perforation.isSet() { perforation = from.perforation }
                
            case .perfEdgesStyle:
                if !perfEdgesStyle.isSet() { perfEdgesStyle = from.perfEdgesStyle }
                
            case .phLayout:
                if !phLayout.isSet() { phLayout = from.phLayout }
                
            case .phInk:
                if !phInk.isSet() { phInk = from.phInk }
                
            case .phScreen:
                if !phScreen.isSet() { phScreen = from.phScreen }
                
            case .phWidth:
                if !phWidth.isSet() { phWidth = from.phWidth }
                
            case .portrait:
                if !portrait.isSet() { portrait = from.portrait }
                
            case .printer:
                if !printer.isSet() { printer = from.printer }
                
            case .printingMethod:
                if !printingMethod.isSet() { printingMethod = from.printingMethod }
                
            case .referencesEntry:
                if !referencesEntry.isSet() { referencesEntry = from.referencesEntry }
                
            case .regionalSymbolType:
                if !regionalSymbolType.isSet() { regionalSymbolType = from.regionalSymbolType }
                
            case .screenedValue:
                if !screenedValue.isSet() { screenedValue = from.screenedValue }
                
            case .securityCode:
                if !securityCode.isSet() { securityCode = from.securityCode }
                
            case .size:
                if !size.isSet() { size = from.size }
                
            case .sourceClass:
                // A shared pane does not determine the class of the booklet containing it.
                break

            case .sourceFileName:
                if !sourceFileName.isSet() { sourceFileName = from.sourceFileName }
                
            case .sourceName:
                if !sourceName.isSet() { sourceName = from.sourceName }
                
            case .sourceType:
                if !sourceType.isSet() { sourceType = from.sourceType }
                
            case .sourceList:
                // Not implemented for SourceRecord
                break
                
            case .sourceLayout:
                if !subSources.isSet() { subSources = from.subSources }
                
            case .stampsCreated:
                // Values will not be set until Stamps are actually created.
                break
                
            case .valuePositionHorizontal:
                if !valuePositionHorizontal.isSet() { valuePositionHorizontal = from.valuePositionHorizontal }
                
            case .valuePositionVertical:
                if !valuePositionVertical.isSet() { valuePositionVertical = from.valuePositionVertical }
                
            case .valueShape:
                if !valueShape.isSet() { valueShape = from.valueShape }
                
            case .varnish:
                if !varnish.isSet() { varnish = from.varnish }
                
            case .withdrawalDate:
                if !withdrawalDate.isSet() { withdrawalDate = from.withdrawalDate }
                
            case .empty:
                break

            }
        }
    }
    
    
    func doesStampShareTopEdge(stampRow: Int, stampCol: Int)->Bool{
        
        return stampRow == 0
    }
    
    
    func doesStampShareLeftEdge(stampRow: Int, stampCol: Int)->Bool{
        
        return stampCol == 0
    }
    
    
    func doesStampShareRightEdge(stampRow: Int, stampCol: Int)->Bool{
        
        return stampCol==subSources.columns-1
    }
    
    
    func doesStampShareBottomEdge(stampRow: Int, stampCol: Int)->Bool{
        
        return stampRow==subSources.rows-1
    }
    
    
    mutating func addStampThisSourceHasMade( stamp: String ) {
        
        stampsCreated.append(stamp: stamp)
    }
    
    
    // Currently SourceRecord is not CompactCoded
    func getFieldMask(field: EnumAccessibleFieldID) -> UInt64 {
        
        return 0
    }

    // Currently SourceRecord is not CompactCoded
    func getCompactCodedRepresentation(form: CompactCodeableForms) -> String {
        
        return "Not implemented for Source Records"
    }

    // TODO: Can we put this in EnumAccessibleRecord?
    mutating func setFieldValueFromStringFromEnum( field: EnumAccessibleFieldID, to value: String ) -> Void {
        // The other string setters are still untested.
        assert(field == .sourceClass)
        switch field {
            
        case .recordKey:
            recordKey = value
            
        case .aliases:
            // Not implemented for SourceRecord
            break
            
        case .backPrint:
            backPrint = backPrints.createEnum( from: value )
            
        case .barCodeDate:
            barCodeDate = StampCatDate()
            barCodeDate.setBarCodeDateFromString( from: value )
            
        case .catalogueEntry:
            catalogueEntry = StringList( from: value )
            
        case .colour:
            colour = StampColour.createColourFromString( from: value )
            
        case .country:
            country = countries.createEnum( from: value )
            
        case .currency:
            currency = currencies.createEnum( from: value )
            
        case .denomination:
            denomination = denominations.createEnum( from: value )
            
        case .dop:
            dop = dops.createEnum( from: value )
            
        case .ellipticalPerfType:
            ellipticalPerfType = ellipticalPerfTypes.createEnum( from: value )
            
        case .equivalentSourceList:
            equivalentSourceList = StringList( from: value )
            
        case .faceValue:
            // Need to think about how we do this one as we need denomination and currency to be set before we can create
            assert(true)
            
        case .font:
            font = fonts.createEnum( from: value )
            
        case .gum:
            gum = gums.createEnum( from: value )
            
        case .headType:
            headType = headTypes.createEnum( from: value )
            
        case .issueDate:
            issueDate = StampCatDate()
            issueDate.setIssueDateFromString( from: value )
            
        case .notes:
            notes = String( value )
            
        case .paneID:
            paneID = value
            
        case .paper:
            paper = papers.createEnum( from: value )
            
        case .perforation:
            perforation = perforations.createEnum( from: value )
            
        case .perfEdgesStyle:
            perfEdgesStyle = PerfEdgesStyle()
            perfEdgesStyle.setFromString( from: value )
            
        case .phLayout:
            phLayout = phLayouts.createEnum( from: value )
            
        case .phInk:
            phInk = phInks.createEnum( from: value )
            
        case .phScreen:
            phScreen = phScreens.createEnum( from: value )
            
        case .phWidth:
            phWidth = phWidths.createEnum( from: value )
            
        case .portrait:
            portrait = portraits.createEnum(from: value)
            
        case .printer:
            printer = printers.createEnum(from: value)
            
        case .printingMethod:
            printingMethod = printingMethods.createEnum(from: value)
            
        case .referencesEntry:
            referencesEntry = StringList( from: value )
            
        case .regionalSymbolType:
            regionalSymbolType = regionalSymbolTypes.createEnum(from: value)
            
        case .screenedValue:
            screenedValue = screenedValues.createEnum(from: value)
            
        case .securityCode:
            securityCode = securityCodes.createEnum(from: value)
            
        case .size:
            size = sizes.createEnum(from: value)
            
        case .sourceClass:
            sourceClass = sourceClasses.createEnum( from: value.trimmingCharacters(in: .whitespacesAndNewlines).uppercased() )

        case .sourceFileName:
            sourceFileName = value
            
        case .sourceName:
            sourceName = value
            
        case .sourceType:
            sourceType = sourceTypes.createEnum( from: value )
            
        case .sourceList:
            // Not implemented for SourceRecord
            break
            
        case .sourceLayout:
            // Not implemented yet
            assert( false )
            break
            
        case .stampsCreated:
            // Not implemented for SourceRecord
            assert( false )
            break
            
        case .valuePositionHorizontal:
            valuePositionHorizontal = valuePositionsHorizontal.createEnum( from: value )
            
        case .valuePositionVertical:
            valuePositionVertical = valuePositionsVertical.createEnum( from: value )
            
        case .valueShape:
            valueShape = valueShapes.createEnum( from: value )
            
        case .varnish:
            varnish = varnishes.createEnum( from: value )
            
        case .withdrawalDate:
            withdrawalDate = StampCatDate()
            withdrawalDate.setWithdrawalDateFromString( from: value )
            
        case .empty:
            assert( false )
            break
        }
    }

    func getFieldValueAsStringFromEnum( field: EnumAccessibleFieldID ) -> String {
        
        switch field {
            
        case .aliases:                  return EnumAccessibleFieldID.fieldNotUsed
            
        case .recordKey:                return RecordKey( recordKey )
            
        case .backPrint:                return backPrint.description
            
        case .barCodeDate:              return barCodeDate.description
            
        case .catalogueEntry:           return catalogueEntry.description
            
        case .colour:                   return colour.description
            
        case .country:                  return country.description
            
        case .currency:                 return currency.description
            
        case .denomination:             return denomination.description
            
        case .dop:                      return dop.description
            
        case .ellipticalPerfType:       return ellipticalPerfType.description
            
        case .equivalentSourceList:     return equivalentSourceList.description
            
        case .faceValue:                return faceValue.description
            
        case .font:                     return font.description
            
        case .gum:                      return gum.description
            
        case .headType:                 return headType.description
            
        case .issueDate:                return issueDate.description
            
        case .notes:                    return String( notes )
            
        case .paneID:                   return String ( paneID )
            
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
            
        case .referencesEntry:           return referencesEntry.description
            
        case .regionalSymbolType:       return regionalSymbolType.description
            
        case .screenedValue:            return screenedValue.description
            
        case .securityCode:             return securityCode.description
            
        case .sourceClass:              return sourceClass.description

        case .sourceFileName:           return String( sourceFileName )
                
        case .sourceName:               return String( sourceName )
            
        case .size:                     return size.description
            
        case .sourceLayout:             return subSources.description
            
        case .sourceList:               return EnumAccessibleFieldID.fieldNotUsed
            
        case .sourceType:               return sourceType.description
            
        case .stampsCreated:            return stampsCreated.description
            
        case .valuePositionHorizontal:  return valuePositionHorizontal.description
            
        case .valuePositionVertical:    return valuePositionVertical.description
            
        case .valueShape:               return valueShape.description
            
        case .varnish:                  return varnish.description
            
        case .withdrawalDate:           return withdrawalDate.description
            
        case .empty:                    return ""
        
        }
    }
    
    private static let signatureDefaults = SourceRecord()

    /// Clears identity, metadata and derived links on a temporary copy so that
    /// `==` compares the remaining philatelic fields without changing the original.
    /// The same rules apply recursively to each subsource.
    var philatelicSignature: SourceRecord {
        let defaults = Self.signatureDefaults
        var copy = self
        copy.recordKey = defaults.recordKey
        copy.name = defaults.name
        copy.sourceClass = defaults.sourceClass
        copy.sourceName = defaults.sourceName
        copy.notes = defaults.notes
        copy.catalogueEntry = defaults.catalogueEntry
        copy.sourceFileName = defaults.sourceFileName
        copy.equivalentSourceList = defaults.equivalentSourceList
        copy.referencesEntry = defaults.referencesEntry
        copy.stampsCreated = defaults.stampsCreated
        copy.subSources = subSources.philatelicSignature
        return copy
    }

    // MARK: --- Identifiable conformance
    var id: RecordKey { recordKey }
    
    
    // MARK: --- EnumAccessibleRecord conformance
    var recordKey = RecordKey( gUnset)
    
    var name: String = gUnset
    
    
    // MARK: --- HasDiscriminatorPolicy conformance
    // Not actually used yet for Source Records ... not sure we ever will!

    
    // MARK: --- Private

}

// Earlier source records omitted this key when the class was unknown.
extension KeyedDecodingContainer {
    func decode(_ type: sourceClasses.Type, forKey key: Key) throws -> sourceClasses {
        try decodeIfPresent(type, forKey: key) ?? .unset
    }
}
