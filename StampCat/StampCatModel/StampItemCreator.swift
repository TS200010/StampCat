//
//  StampSourceAnalyser.swift
//  StampCat
//
//  Created by Anthony Stanners on 09/08/2023.
//

import Foundation

struct StampItemCreator {
    
    // MARK: --- Static properties and methods
    
    // MARK: --- Public properties and methods
    
    // MARK: --- Internal properties
    
    // MARK: --- Internal methods
    
    mutating func createStampsFromSources( sourceRecordsCollection: SourceRecordsCollection ) ->  StampRecordsCollection {
        
        guard sourceRecordsCollection.records.count != 0 else {
            let error = StampCatError.attemptedToCreateStampsFromNoSourceRecords
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error )
            return StampRecordsCollection(name: "Empty Stamp Store")
        }
        
        for i in 0...sourceRecordsCollection.records.count-1 {

            guard sourceRecordsCollection.records[i].subSources.isSet() else {
                let s = "Error: Source \(sourceRecordsCollection.records[i].recordKey) has no valid stamp layout."
                StampCatApp.gGlobalAlert.publish(alert: s, type: .error)
                continue
            }

            switch sourceRecordsCollection.records[i].sourceType{
                case .bookletPane:
                    let paneVarieties = _createDOPScreenComboList( record: sourceRecordsCollection.records[i] )
                    for pv in paneVarieties {
                        sourceRecordsCollection.records[i].dop = pv.dop
                        sourceRecordsCollection.records[i].phScreen = pv.phScreen
                        _createStampsFromBookletPane( using: &sourceRecordsCollection.records[i] )
                    }

                case .sheet:
                    _createStampsFromSheet( using: &sourceRecordsCollection.records[i] )
                    
                case .coil:
                    _createStampsFromCoil( using: &sourceRecordsCollection.records[i] )
                    assert(false)
                    
                case .prestigeBookletPane:
                    assert(false)
                    
                case .defaults:
                    assert(false)
                    
                case .unset:
                    assert(false)
                    
                case .multiValueBookletPane:
                    let dopSave = sourceRecordsCollection.records[i].dop
                    let phScreenSave = sourceRecordsCollection.records[i].phScreen
                    let paneVarieties = _createDOPScreenComboList( record: sourceRecordsCollection.records[i] )
                    for pv in paneVarieties {
                        sourceRecordsCollection.records[i].dop = pv.dop
                        sourceRecordsCollection.records[i].phScreen = pv.phScreen
                        _createStampsFromMultiValueBookletPane( using: &sourceRecordsCollection.records[i] )
                    }
                    sourceRecordsCollection.records[i].dop = dopSave
                    sourceRecordsCollection.records[i].phScreen = phScreenSave
                    
                case .multiValueCoil:
                _createStampsFromMultiValueCoil( using: &sourceRecordsCollection.records[i] )
            }
            
            let s = "Source record processed: \(sourceRecordsCollection.records[i].recordKey)"
            StampCatApp.gGlobalAlert.publish(alert: s, type: .information )
        }
        
        return StampRecordsCollection( stamps: stampRecordsWIP )
    }
    
    
        // MARK: --- Private properties
    
    private var stampRecordsWIP: [ StampRecord ] = []
    
    
        // MARK: --- Private methods
    
    private func _findItem( stamp: StampRecord ) -> Bool {
        
        for item in stampRecordsWIP {
            if item.isPhilatelicallyIdentical(to: stamp) {
                return true
            }
        }
        return false
    }

    private func _createDOPScreenComboList( record: SourceRecord ) -> [ (dop:dops, phScreen:phScreens) ]{
        
        var result: [ (dops, phScreens) ] = []
        
        if record.dop == .dopUD {
            if record.phScreen == .dpi150250 {
                    // Do 4X with all combinations of .dopUD and .dpi150250
                result += [ (.dopU, .dpi150) ]
                result += [ (.dopD, .dpi150) ]
                result += [ (.dopU, .dpi250) ]
                result += [ (.dopD, .dpi250) ]
            } else {
                    // Do 2X with both values of .dopUD keeping value in record of .phScreen
                result += [ (.dopU, record.phScreen) ]
                result += [ (.dopD, record.phScreen) ]
            }
            
        } else if record.dop == .dopLR {
            if record.phScreen == .dpi150250 {
                // Do 4X with all combinations of .dopLR and .dpi150250
                result += [ (.dopL, .dpi150) ]
                result += [ (.dopR, .dpi150) ]
                result += [ (.dopL, .dpi250) ]
                result += [ (.dopR, .dpi250) ]
            } else {
                    // Do 2X with both values of .dopLR keeping value in record of .phScreen
                result += [ (.dopL, record.phScreen) ]
                result += [ (.dopR, record.phScreen) ]
            }
        } else if record.phScreen == .dpi150250 {
            // Do 2X with both values of .dpi150250 keeping value in record of .dop
            result += [ (record.dop, .dpi150) ]
            result += [ (record.dop, .dpi250) ]
        } else {
            result += [ (record.dop, record.phScreen) ]
        }

        return result
    }
    
    private mutating func _addAsSourceToExistingStamp( sourceID: String, stamp: StampRecord ) -> Void {
        
        for i in 0...stampRecordsWIP.count-1 {
            if stampRecordsWIP[i].isPhilatelicallyIdentical(to: stamp) {
                stampRecordsWIP[i].sourceList.add( element: sourceID )
                return
            }
        }
        // Should not get here
        // TODO: Better error handling
        assert(false)
    }
    
    
    private func _createEmptyStampItemArray( sourceLayout: SubSourceStore ) -> [[ StampRecord ]] {
        
        // Get the dimensions of the pane from the StampLayout
        let nCols = sourceLayout.columns
        let nRows = sourceLayout.rows
        
        // Create an array of empty stamps. The array corresponds to the stamps in the pane.
        return Array(repeating: Array( repeating: StampRecord(), count: nCols), count: nRows)
    }
    
    
    private func _copyAllCommonFieldsFromSource( source: SourceRecord, destination: inout [[ StampRecord ]] ) -> Void {
        
        let nCols = source.subSources.columns
        let nRows = source.subSources.rows
        // Copy all the fields from the Source that are the same in the individual Stamps
        for i in 0...nRows-1 {
            for j in 0...nCols-1 {
                _copyCommonFieldsFromSource( source: source, destination: &destination[i][j] )
                destination[i][j].sourceList.add(element: source.recordKey)
            }
        }
    }
    
    
    private func _setEdges( source: SourceRecord, destination: inout [[ StampRecord ]] ) -> Void {
        
        let nCols = source.subSources.columns
        let nRows = source.subSources.rows

        // Assume all adges torn to start with
        // TODO: This needs revisiting for Self-Adhesive stamps
        if source.gum == .selfAdhesive {
            assert(false)
        }
        for i in 0...nRows-1 {
            for j in 0...nCols-1 {
                destination[i][j].perfEdgesStyle.top    = .torn
                destination[i][j].perfEdgesStyle.bottom = .torn
                destination[i][j].perfEdgesStyle.left   = .torn
                destination[i][j].perfEdgesStyle.right  = .torn
            }
        }
        
        // Now copy the relavent style from the source
        for i in 0...nRows-1 {
            for j in 0...nCols-1 {
                // Will be false for DEBUG builds and thus only one stamp ends up being created
                if gIncludeEdgePerfs {
                    if source.doesStampShareTopEdge(stampRow: i, stampCol: j){
                        destination[i][j].perfEdgesStyle.top = source.perfEdgesStyle.top
                    }
                    if source.doesStampShareBottomEdge(stampRow: i, stampCol: j){
                        destination[i][j].perfEdgesStyle.bottom = source.perfEdgesStyle.bottom
                    }
                    if source.doesStampShareLeftEdge(stampRow: i, stampCol: j){
                        destination[i][j].perfEdgesStyle.left = source.perfEdgesStyle.left
                    }
                    if source.doesStampShareRightEdge(stampRow: i, stampCol: j){
                        destination[i][j].perfEdgesStyle.right = source.perfEdgesStyle.right
                    }
                }
            }
        }
    }
    
    
    fileprivate func _applySubSources(source: SourceRecord, destination: inout [[StampRecord]]) {
        let nCols = source.subSources.columns
        let nRows = source.subSources.rows
        guard nRows > 0, nCols > 0, nRows == destination.count,
              destination.allSatisfy({ $0.count == nCols }) else {
            let s = "Fatal Error: Error in Row/Column counts for source items rows-\(nRows) columns-\(nCols)."
            StampCatApp.gGlobalAlert.publish(alert: s, type: .fatalError)
            return
        }

        for i in 0..<nRows {
            for j in 0..<nCols {
                let subSource = source.subSources.getSubSource(row: i, column: j)
                if source.sourceType.isMultiValue {
                    // A multi-value source must explicitly define each stamp's value and colour.
                    destination[i][j].faceValue = subSource?.faceValue ?? FaceValue()
                    if !destination[i][j].faceValue.isSet() {
                        let s = "Error: FaceValue could not be set at row-\(i) column-\(j). Possibly duplicate row / column numbering."
                        StampCatApp.gGlobalAlert.publish(alert: s, type: .error)
                    }
                    destination[i][j].colour = subSource?.colour ?? StampColour()
                    if !destination[i][j].colour.isSet() {
                        let s = "Error: Colour could not be set at row-\(i) column-\(j). Possibly duplicate row / column numbering."
                        StampCatApp.gGlobalAlert.publish(alert: s, type: .error)
                    }
                }
                if let subSource {
                    // Common source fields have already been copied; apply only set attributes.
                    _copyCommonFieldsFromSource(source: subSource, destination: &destination[i][j])
                }
            }
        }
    }


    fileprivate mutating func _addStampsToStampStore( source: inout SourceRecord, stampsToAdd: inout [[StampRecord]]) {
        
        // TODO: Passing in the SourceModel here is poor design
        // Add the stamps (or just a reference if they already exist)
        let nCols = source.subSources.columns
        let nRows = source.subSources.rows
        for i in 0...nRows-1 {
            for j in 0...nCols-1 {
                if ( _findItem(stamp: stampsToAdd[i][j] ) ){
//                    print( "Added to existing Stamp" )
                    _addAsSourceToExistingStamp( sourceID: source.recordKey, stamp: stampsToAdd[i][j] )
                } else {
//                    print( "New Stamp added" )
                    stampsToAdd[i][j].recordKey = StampRecordsCollection.createNewStampRef()
                    stampRecordsWIP.append( stampsToAdd[i][j] )
//                    print( stampRecordsWIP.count )
                }
                source.addStampThisSourceHasMade(stamp: stampsToAdd[i][j].recordKey)
            }
        }
    }
    
    
    mutating fileprivate func _createStampsFromBookletPane( using source: inout SourceRecord ) -> /*[[ StampRecord ]]*/ Void {
        
//        print( source.recordKey )
        var stampsWIP = _createEmptyStampItemArray( sourceLayout: source.subSources )
        _copyAllCommonFieldsFromSource( source: source, destination: &stampsWIP )
        _setEdges(source: source, destination: &stampsWIP)
        _applySubSources(source: source, destination: &stampsWIP)
        _addStampsToStampStore(source: &source, stampsToAdd: &stampsWIP)
//         return stampsWIP
    }
    
    mutating fileprivate func _createStampsFromSheet( using source: inout SourceRecord ) -> /*[[ StampRecord ]]*/ Void {
        
//        print( source.recordKey )
        var stampsWIP = _createEmptyStampItemArray( sourceLayout: source.subSources ) // Will be 1x1 as this is a sheet
        _copyAllCommonFieldsFromSource( source: source, destination: &stampsWIP )
//        _setEdges(source: source, destination: &stampsWIP)
        _applySubSources(source: source, destination: &stampsWIP)
        _addStampsToStampStore(source: &source, stampsToAdd: &stampsWIP)
//        return stampsWIP
    }
    
    mutating fileprivate func _createStampsFromCoil( using source: inout SourceRecord ) -> /*[[ StampRecord ]]*/ Void {
        
        print( source.recordKey )
        var stampsWIP = _createEmptyStampItemArray( sourceLayout: source.subSources ) // Will be 1x1 as this is a sheet
        _copyAllCommonFieldsFromSource( source: source, destination: &stampsWIP )
        _setEdges(source: source, destination: &stampsWIP)
        _applySubSources(source: source, destination: &stampsWIP)
        _addStampsToStampStore(source: &source, stampsToAdd: &stampsWIP)
//        return stampsWIP
    }
    
    mutating fileprivate func _createStampsFromMultiValueCoil( using source: inout SourceRecord ) -> /*[[ StampRecord ]]*/ Void {
        
//        print( source.recordKey )
        var stampsWIP = _createEmptyStampItemArray( sourceLayout: source.subSources ) // Will be 1x1 as this is a sheet
        _copyAllCommonFieldsFromSource( source: source, destination: &stampsWIP )
        _setEdges(source: source, destination: &stampsWIP)
        _applySubSources(source: source, destination: &stampsWIP)
        _addStampsToStampStore(source: &source, stampsToAdd: &stampsWIP)
//        return stampsWIP
    }
    
    
    
    mutating fileprivate func _createStampsFromMultiValueBookletPane( using source: inout SourceRecord ) -> /*[[ StampRecord ]]*/ Void {
        
        var stampsWIP = _createEmptyStampItemArray( sourceLayout: source.subSources )
        _copyAllCommonFieldsFromSource( source: source, destination: &stampsWIP )
        _setEdges(source: source, destination: &stampsWIP)
        _applySubSources(source: source, destination: &stampsWIP)
        _addStampsToStampStore(source: &source, stampsToAdd: &stampsWIP)
//        return stampsWIP
    }
    
    
    fileprivate func _copyCommonFieldsFromSource(source: SourceRecord, destination: inout StampRecord ) -> Void {
        
        if source.backPrint                 != .unset       { destination.backPrint = source.backPrint }
        if source.barCodeDate.isSet()                         { destination.barCodeDate = source.barCodeDate }
        if source.catalogueEntry.isSet()                    { destination.catalogueEntry = source.catalogueEntry }
        if source.country                   != .unset       { destination.country = source.country }
        // Encoded in the faceValue
        // if source.currency               != .unset       { destination.currency = source.currency }
        
        if source.colour.isSet()                            { destination.colour = source.colour }
        if source.denomination              != .unset       { destination.denomination = source.denomination }
        if source.dop                       != .unset       { destination.dop = source.dop }
        if source.ellipticalPerfType        != .unset       { destination.ellipticalPerfType = source.ellipticalPerfType }
        if source.faceValue.isSet()                         { destination.faceValue = source.faceValue }
        if source.font                      != .unset       { destination.font = source.font }
        if source.gum                       != .unset       { destination.gum = source.gum }
        if source.headType                  != .unset       { destination.headType = source.headType }
        if source.issueDate.isSet()                         { destination.issueDate = source.issueDate }
        if !source.notes.isEmpty && source.notes != gUnset  { destination.notes = source.notes }
        if source.sourceName                != gUnset       { destination.sourceName = source.sourceName }
        if source.paneID                    != gUnset       { destination.sourceName = source.paneID }
        if source.paper                     != .unset       { destination.paper = source.paper }
        if source.perfEdgesStyle.isSet()                    { destination.perfEdgesStyle = source.perfEdgesStyle }
        if source.perforation               != .unset       { destination.perforation = source.perforation }
        
        // TODO: --- Phosphor will need to be broken out when we implement Prestige Booklets
        if source.phInk                     != .unset       { destination.phInk = source.phInk }
        if source.phWidth                   != .unset       { destination.phWidth = source.phWidth }
        if source.phLayout                  != .unset       { destination.phLayout = source.phLayout }
        if source.phScreen                  != .unset       { destination.phScreen = source.phScreen }
 
        if source.portrait                  != .unset       { destination.portrait = source.portrait }
        if source.printer                   != .unset       { destination.printer = source.printer }
        if source.printingMethod            != .unset       { destination.printingMethod = source.printingMethod }
        if source.referencesEntry.isSet()                   { destination.referenceEntry = source.referencesEntry }
        if source.regionalSymbolType        != .unset       { destination.regionalSymbolType = source.regionalSymbolType }
        if source.screenedValue             != .unset       { destination.screenedValue = source.screenedValue }
        if source.securityCode              != .unset       { destination.securityCode = source.securityCode }
        if source.size                      != .unset       { destination.size = source.size }
        if source.sourceType                != .unset       { destination.sourceType = source.sourceType }
        if source.valuePositionVertical     != .unset       { destination.valuePositionVertical = source.valuePositionVertical }
        if source.valuePositionHorizontal   != .unset       { destination.valuePositionHorizontal = source.valuePositionHorizontal }
        if source.valueShape                != .unset       { destination.valueShape = source.valueShape }
        if source.varnish                   != .unset       { destination.varnish = source.varnish }
        if source.withdrawalDate.isSet()                    { destination.withdrawalDate = source.withdrawalDate }
    }
    
}
