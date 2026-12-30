//
//  StampCatSemantics.swift
//  StampCat
//
//  Created by Anthony Stanners on 07/04/2023.
//

import Foundation

// FIXME: REVIEW HOW SEMANTICS ERRORS ARE DISCOVERED AND REPORTED - eg in PHOSPHOR

// FIXME: All enum creation from input strigs need to be tested for success and errors
// ... presented if the creation failed.

// This Semantic Analyser implements the semantics for StampCat
// ... and generates the target.

class StampSourceCompilerSemantics : SemAnalyser {
    
    // MARK: --- Internal Properties
    
    // MARK: --- SemAnalyser Protocol Conformance - Properties
    
    var myCompiler: Compiler?
    
    var semActions: [ String: ( )throws->Void ] = [:]
    
    
    // MARK: --- Private Properties
    
    private var _sourceRecordsCollectionWIP = SourceRecordsCollection( )
    
    private var _defaultsItem = SourceRecord( sourceType: .defaults)
    
    // Shared by the entry and its STAMP actions until the next entry starts.
    private var _itemHasErrors = false
    private var _itemWIP = SourceRecord( sourceType: .unset)
    
    private var _itemWIPSave = SourceRecord( sourceType: .unset)
    
    private var _itemRecordKeyWIP = ""
    

    // MARK: --- Initialisers

    enum Validation {
        case researchImport
        case finalCompilation
    }

    private let validation: Validation

    init(validation: Validation = .finalCompilation) {
        self.validation = validation
        self.myCompiler = nil
        semActions["SemAddBackPrint"]                   = { ()->() in self._semAddBackPrint( ) }
        semActions["SemAddBarCodeDate"]                 = { ()->() in self._semAddBarCodeDate( ) }
        semActions["SemAddCatalogueEntry"]              = { ()->() in self._semAddCatalogueEntry( ) }
        semActions["SemAddColour"]                      = { ()->() in self._semAddColour( ) }
        semActions["SemAddCountry"]                     = { ()->() in self._semAddCountry( ) }
        semActions["SemAddCurrency"]                    = { ()->() in self._semAddCurrency( ) }
        semActions["SemAddDOPEntry"]                    = { ()->() in self._semAddDOPEntry( ) }
        semActions["SemAddEllipticalPerfType"]          = { ()->() in self._semAddEllipticalPerfType( ) }
        semActions["SemAddFont"]                        = { ()->() in self._semAddFont( ) }
        semActions["SemAddGum"]                         = { ()->() in self._semAddGum( ) }
        semActions["SemAddHeadType"]                    = { ()->() in self._semAddHeadType( ) }
        semActions["SemAddIssueDate"]                   = { ()->() in self._semAddIssueDate( ) }
        semActions["SemAddNotes"]                       = { ()->() in self._semAddNotes( ) }
        semActions["SemAddPaneID"]                      = { ()->() in self._semAddPaneID( ) }
        semActions["SemAddPaper"]                       = { ()->() in self._semAddPaper( ) }
        semActions["SemAddPerforation"]                 = { ()->() in self._semAddPerforation( ) }
        semActions["SemAddPerforationEdges"]            = { ()->() in self._semAddPerforationEdges( ) }
        semActions["SemAddPhosphorLayout"]              = { ()->() in self._semAddPhosphorLayout( ) }
        semActions["SemAddPhosphorScreen"]              = { ()->() in self._semAddPhosphorScreen( ) }
        semActions["SemAddPhosphorInk"]                 = { ()->() in self._semAddPhosphorInk( ) }
        semActions["SemAddPhosphorWidth"]               = { ()->() in self._semAddPhosphorWidth( ) }
        semActions["SemAddPortrait"]                    = { ()->() in self._semAddPortrait( ) }
        semActions["SemAddPrinter"]                     = { ()->() in self._semAddPrinter( ) }
        semActions["SemAddPrintingMethod"]              = { ()->() in self._semAddPrintingMethod( ) }
        semActions["SemAddReferenceEntry"]              = { ()->() in self._semAddReferenceEntry( ) }
        semActions["SemAddRegionalSymbolType"]          = { ()->() in self._semAddRegionalSymbolType( ) }
        semActions["SemAddScreenedValue"]               = { ()->() in self._semAddScreenedValue( ) }
        semActions["SemAddSecurityCode"]                = { ()->() in self._semAddSecurityCode( ) }
        semActions["SemAddSize"]                        = { ()->() in self._semAddSize( ) }
        semActions["SemAddSourceName"]                  = { ()->() in self._semAddSourceName( ) }
        semActions["SemAddSubSourceStart"]              = { () throws ->() in try self._semAddSubSourceStart( ) }
        semActions["SemAddSubSourceEnd"]                = { () throws ->() in try self._semSubSourceEnd( ) }
        semActions["SemAddValue"]                       = { () throws ->() in try self._semAddValue( ) }
        semActions["SemAddValuePosition"]               = { ()->() in self._semAddValuePosition( ) }
        semActions["SemAddValueShape"]                  = { ()->() in self._semAddValueShape( ) }
        semActions["SemAddVarnish"]                     = { ()->() in self._semAddVarnish( ) }
        semActions["SemAddWithdrawalDate"]              = { ()->() in self._semAddWithdrawalDate( ) }
        semActions["SemBookletStart"]                   = { ()->() in self._semBookletStart( ) }
        semActions["SemBookletEnd"]                     = { ()->() in self._semBookletEnd( ) }
        semActions["SemCoilStart"]                      = { ()->() in self._semCoilStart( ) }
        semActions["SemCoilEnd"]                        = { ()->() in self._semCoilEnd( ) }
        semActions["SemDefaultsStart"]                  = { ()->() in self._semDefaultsStart( ) }
        semActions["SemDefaultsEnd"]                    = { ()->() in self._semDefaultsEnd( ) }
        semActions["SemDefineSourceLayout"]             = { ()->() in self._semDefineSourceLayout( ) }
        semActions["SemEnd"]                            = { ()->() in self._semEnd( ) }
        semActions["SemEntryEnd"]                       = { () throws ->() in try self._semEntryEnd( ) }
        semActions["SemPushStringHack"]                 = { ()->() in self._semPushStringHack( ) }
        semActions["SemMultiValueBookletStart"]         = { ()->() in self._semMultiValueBookletStart( ) }
        semActions["SemMultiValueBookletEnd"]           = { ()->() in self._semMultiValueBookletEnd( ) }
        semActions["SemMultiValueCoilStart"]            = { ()->() in self._semMultiValueCoilStart( ) }
        semActions["SemMultiValueCoilEnd"]              = { ()->() in self._semMultiValueCoilEnd( ) }
        semActions["SemPrestigeBookletStart"]           = { ()->() in self._semPrestigeBookletStart( ) }
        semActions["SemPrestigeBookletEnd"]             = { ()->() in self._semPrestigeBookletEnd( ) }
        semActions["SemSheetStart"]                     = { ()->() in self._semSheetStart( ) }
        semActions["SemSheetEnd"]                       = { ()->() in self._semSheetEnd( ) }
        semActions["SemStart"]                          = { ()->() in self._semStart( ) }
        semActions["SemVariantStart"]                   = { () throws ->() in try self._semVariantStart( ) }
        semActions["SemVariantEnd"]                     = { ()->() in self._semVariantEnd( ) }
    }
    
    
    // MARK: --- Internal Methods
    
    func setCompiler( compiler: Compiler ) {
        self.myCompiler = compiler
    }
    
    func getTargetAsConstructed() -> CompilerConstructable? {
        return _sourceRecordsCollectionWIP
    }
    
    
    // MARK: --- SemAnalyser Protocol Conformance - Methods
    
    func semDispatchStart() {
//        assert(false)
    }
    
    func semDispatchEnd() {
//        assert(false)
    }
    
    
    // MARK: --- Private Methods
    
    @discardableResult func _check( testAttempted: Bool, message: String ) -> Bool {
        
        if testAttempted {
            _itemHasErrors = true
            let s = "Error: \(_itemWIP.recordKey) - " + message
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
            return false
        }
        return true
    }
    
    
    /// A sheet represents its common stamp characteristics with one logical position.
    private func _setDefaultSheetLayoutIfNeeded() throws {
        if _itemWIP.sourceType == .sheet && !_itemWIP.subSources.isSet() {
            try _itemWIP.subSources.createSourceLayout(rows: 1, columns: 1)
        }
    }

    private func _saveItemWIP()->Void {
        
        guard !_itemHasErrors else {
            _sourceRecordsCollectionWIP.rejectedCount += 1
            return
        }
        _sourceRecordsCollectionWIP.acceptedCount += 1
        _sourceRecordsCollectionWIP.add( record: _itemWIP )
        let s = "Source Record created: \(_itemWIP.recordKey) with pane \(_itemWIP.paneID)"
        StampCatApp.gGlobalAlert.publish( alert: s, type: .information)
        
    }
    
    
    private func _startNewItem( type: sourceTypes ){
        
        _itemHasErrors = false
        _itemWIP = SourceRecord(initValues: _defaultsItem)
        _itemWIP.sourceFileName = myCompiler?.fileBeingCompiled ?? gUnset
        _itemWIP.sourceType = type
        _itemWIP.recordKey = myCompiler!.semStack.popAsString()
        myCompiler!.semStack.discardTop()
    }
    
    
    private func _startNewItemFrom( base: SourceRecord, newRecordKey: String ){
        
        _itemHasErrors = false
        _itemWIP = SourceRecord(initValues: base)
        _itemWIP.recordKey = newRecordKey
        myCompiler!.semStack.discardTop()
    }
    

    // MARK: --- SEM Methods
    
    func _semBookletStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .bookletPane )
    }
    
    
    func _semBookletEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            //        sourceRecordsCollectionWIP.add( record: itemWIP )
        _saveItemWIP()
    }
    
    func _semCoilEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            //        stampSourcesDBWIP.addItem( key: itemRecordKeyWIP, item: itemWIP )
            //        sourceRecordsCollectionWIP.add( record: itemWIP )
        _saveItemWIP()
    }
    
    
    func _semCoilStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .coil )
    }
    
    
    func _semDefaultsEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        if !_itemHasErrors { _defaultsItem = _itemWIP }
        myCompiler!.semStack.discardTop() // END-OF-ENTRY token
    }
    
    
    func _semEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
    }
    
    
    func _semEntryEnd() throws -> Void{
        
        // TODO: THere are a lot of heuristics in here that need to be tested formally
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            // Do none of this if we are running Unit Tests otherwise we mess up the test
        if gRunningTests {
            return
        }
        
        // Copy fields to _itemWIP if we are processing a skeleton record
        // FIXME: Hacky solution below. Ideally we should implement Source and Pane as different stores.
        // FIXME: Doing so however is expensive.
        // If we have a skeleton record we need to fill in fields from a previously defined pane.
        if _itemWIP.paneID.isSet(),
           let rec = _sourceRecordsCollectionWIP.paneAlreadyDefined( pane: _itemWIP.paneID ) {
            _itemWIP.copyUnsetFields( from: rec )
        }
        
        // Several checks can refer to the same CSV field (e.g. VALUE).
        var missingFields: [String] = []
        func require(_ field: String, isSet: Bool) {
            if !isSet && !missingFields.contains(field) {
                missingFields.append(field)
            }
        }

        // Initial checks
        if _itemWIP.sourceType != .defaults {
            
            // Sheets implicitly use one logical position; other sources still require a layout.
            if _itemWIP.sourceType == .sheet {
                try _setDefaultSheetLayoutIfNeeded()
                _check(testAttempted: !_itemWIP.subSources.isOneByOne(),
                       message: "Stamp Layout must be 1x1 for sheets.")
            } else if validation == .finalCompilation {
                _check(testAttempted: !_itemWIP.subSources.isSet(),
                       message: "Stamp Layout must be specified for this source.")
            }
            // Validate the actual layout after pane inheritance, before recovery.
            let layout = _itemWIP.subSources
            if validation == .finalCompilation && _itemWIP.sourceType.isMultiValue && layout.isSet() {
                for row in 0..<layout.rows {
                    for column in 0..<layout.columns {
                        _check(testAttempted: layout.getSubSource(row: row, column: column) == nil,
                               message: "Missing STAMP at ROW \(row + 1) COLUMN \(column + 1)")
                    }
                }
            }
            if validation == .finalCompilation && !_itemWIP.subSources.isSet() {
                try _itemWIP.subSources.createSourceLayout(rows: 1, columns: 1)
            }

            // Check that a Face Value is set
            require("VALUE", isSet: _itemWIP.faceValue.isSet())
            
            // Check the Colour is set
            require("COLOUR", isSet: _itemWIP.colour.isSet())
        }
        
        // Supply the common value and colour only at positions without an explicit STAMP.
        // An explicit subsource may override other fields even in a single-value source.
        if !_itemWIP.sourceType.isMultiValue && _itemWIP.sourceType != .defaults && _itemWIP.subSources.isSet() {
            var s = SourceRecord()
            s.colour = _itemWIP.colour
            s.faceValue = _itemWIP.faceValue
            try _itemWIP.subSources.fillMissingSubSources(with: s)
        }
        
        // DOP for Litho stamps (Check not set and default to NotRelavent
        if _itemWIP.printingMethod == .lithography {
            _check( testAttempted: ( !((_itemWIP.dop == .unset) || (_itemWIP.dop == .notRelavent )) && _itemWIP.printingMethod == .lithography ), message: "Direction of Print cannot be set for Lithographic stamps.")
            
            // Default DOP to NotRelavent
            _itemWIP.dop = .notRelavent
        }
        
        // Check Phosphor only on papers that have Phosphor Bands
        if !( (_itemWIP.phInk == .unset) || (_itemWIP.phInk == .notRelavent) ) {
            _check(testAttempted: !_itemWIP.paper.mayHavePhBands(), message: "Phosphor bands not permitted on \(_itemWIP.paper).")
        }
        
        func noPhBandItemTest( paper: papers ){
            
            // Phosphor for ACP Stamps (Check not set and default to NotRelavent)
            if _itemWIP.paper == paper {
                _check(testAttempted: (  _itemWIP.phLayout.isSet() && _itemWIP.phLayout != .noBands )  , message: "Phosphor Layout cannot be set for \(paper.description) Paper stamps (\(_itemWIP.phLayout)).")
                _check(testAttempted: (  _itemWIP.phInk.isSet() && _itemWIP.phInk != .notRelavent )  , message: "Phosphor Ink cannot be set for \(paper.description) Paper stamps.")
                _check(testAttempted: (  _itemWIP.phWidth.isSet() && _itemWIP.phWidth != .notRelavent ) , message: "Phosphor Width cannot be set for \(paper.description) Paper stamps.")
                _check(testAttempted: (  _itemWIP.phScreen.isSet() && _itemWIP.phScreen != .notRelavent ) , message: "Phosphor Screen cannot be set for \(paper.description) Paper stamps.")
                
                // Default all phosphor fields to NotRelavent 
                _itemWIP.phLayout = .noBands
                _itemWIP.phInk    = .notRelavent
                _itemWIP.phWidth  = .notRelavent
                _itemWIP.phScreen = .notRelavent
            }
        }
        
        noPhBandItemTest( paper: .acp )
        noPhBandItemTest( paper: .lowoba )
        noPhBandItemTest( paper: .ofpp )
        
        // If edgePerf not set default to torn
        // TODO: .....
        
        // CSV rows already have a validated source ID. Research may be incomplete.
        if validation == .researchImport && _itemWIP.sourceType != .defaults {
            require("ISSUEDATE", isSet: _itemWIP.issueDate.isSet())
        } else if _itemWIP.sourceType != .defaults {
            if _itemWIP.subSources.isOneByOne() {
                require("VALUE", isSet: _itemWIP.denomination.isSet())
                require("COLOUR", isSet: _itemWIP.colour.isSet())
            }
            require("COUNTRY", isSet: _itemWIP.country.isSet())
            require("CURRENCY", isSet: _itemWIP.currency.isSet())
            require("PRINTER", isSet: _itemWIP.printer.isSet())
            require("PRINTMETHOD", isSet: _itemWIP.printingMethod.isSet())
            require("GUM", isSet: _itemWIP.gum.isSet())
            
            if _itemWIP.paper.mayHavePhBands() {
                require("PHLAYOUT", isSet: _itemWIP.phLayout.isSet())
                require("PHINK", isSet: _itemWIP.phInk.isSet())
                require("PHWIDTH", isSet: _itemWIP.phWidth.isSet())
                require("PHSCREEN", isSet: _itemWIP.phScreen.isSet())
            }
            require("SIZE", isSet: _itemWIP.size.isSet())
            require("PERF", isSet: _itemWIP.perforation.isSet())
        }
        
        if !missingFields.isEmpty {
            let fields = missingFields.joined(separator: ", ")
            _check(testAttempted: true, message: "Rejected. Missing required fields: \(fields).")
        }

        myCompiler!.semStack.discardTop() // END-OF-ENTRY token
    }
    
    func _semPushStringHack() -> Void {
        // TODO: This is a hack to get round the problem that some Entries that are all Upper Case
        //    and look like Identifiers not AnyMixedCase to the Lexer.
        let s = myCompiler!.lexer.getRemainderOfCurrentLineAsString()
        var t = Token.terminalSymbol(TerminalSymbol.StringLiteral( s ) )
        myCompiler!.semStack.push( t )
    }
    
    func _semDefaultsStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .defaults )
    }
    
    
    func _semMultiValueBookletEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            //        sourceRecordsCollectionWIP.add( record: itemWIP )
        _saveItemWIP()
    }
    
    
    func _semMultiValueBookletStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .multiValueBookletPane )
        _itemWIP.faceValue = .viValue(.multiValue("Multiple"))
        _itemWIP.colour = .colour( .multiStampPane )
    }
    
    
    func _semMultiValueCoilStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .multiValueCoil )
        _itemWIP.faceValue = .viValue(.multiValue("Multiple"))
        _itemWIP.colour = .colour( .multiStampPane )
    }
    
    
    func _semMultiValueCoilEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            //        sourceRecordsCollectionWIP.add( record: itemWIP )
        _saveItemWIP()
    }
    
    
    func _semPrestigeBookletEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            //        sourceRecordsCollectionWIP.add( record: itemWIP )
        _saveItemWIP()
    }

    
    func _semPrestigeBookletStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .prestigeBookletPane )
    }
    
    func _semSheetEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            //        sourceRecordsCollectionWIP.add( record: itemWIP )
        _saveItemWIP()
    }
    
    
    func _semSheetStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _startNewItem( type: .sheet )
    }
    
    
    func _semStart() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
    }

    
    func _semVariantEnd() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _saveItemWIP()
    }
    
    
    func _semVariantStart() throws -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let newRecordKey = myCompiler!.semStack.popAsString()
        myCompiler!.semStack.discardTop() // TOCREATE token
        let baseRecordKey = myCompiler!.semStack.popAsString()
        let baseRec = _sourceRecordsCollectionWIP.findItem( key: baseRecordKey )
        if ((baseRec?.isEmpty()) == nil){
            _itemHasErrors = true
            let error = "Cannot create variant \(newRecordKey), base \(baseRecordKey) is not already defined."
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error)
            return
        }
        _startNewItemFrom( base: baseRec!, newRecordKey: newRecordKey )
        myCompiler!.semStack.discardTop() // VARIANT token
    }
    

    // MARK: --- Semantics ADD Methods

    func _semAddBackPrint() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.backPrint = backPrints.createEnum( from: s)
        myCompiler!.semStack.discardTop() // BACKPRINT token
    }
    
    func _semAddCatalogueEntry() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        print(s)
        _itemWIP.catalogueEntry.add( element: s )
        myCompiler!.semStack.discardTop() // CatalogueEntry token
    }
    
    
    func _semAddColour() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.colour = StampColour.createColourFromString( from: s )
        myCompiler!.semStack.discardTop() // COLOUR token
    }
    
    
    func _semAddCountry() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.country = countries.createEnum( from: myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // COUNTRY token
    }
    
    
    func _semAddCurrency() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.currency = currencies.createEnum( from: myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // CURRENCY token
    }
    
    
    func _semDefineSourceLayout() -> Void {

        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let columns = Int(myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // COLUMNS token
        let rows = Int(myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // ROWS token
        myCompiler!.semStack.discardTop() // LAYOUT token

        guard let rows, let columns, rows > 0, columns > 0 else {
            _check(testAttempted: true, message: "Source layout rows and columns must be positive integers.")
            _itemWIP.subSources = SubSourceStore()
            return
        }
        do {
            try _itemWIP.subSources.createSourceLayout(rows: rows, columns: columns)
        } catch {
            _check(testAttempted: true, message: "\(error)")
            _itemWIP.subSources = SubSourceStore()
        }
    }


    func _semAddDOPEntry() {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.dop = dops.createEnum( from: s )
        myCompiler!.semStack.discardTop() // DOP token
    }
    
    
    func _semAddEllipticalPerfType() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.ellipticalPerfType = ellipticalPerfTypes.createEnum( from: s)
        myCompiler!.semStack.discardTop() // ELLIPTICALPERF token
    }
    
    
    func _semAddFont() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.font = fonts.createEnum( from: s)
        myCompiler!.semStack.discardTop() // FONT token
    }
    
    
    func _semAddGum() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.gum = gums.createEnum( from: myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // GUM token
    }
    
    
    func _semAddHeadType() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.headType = headTypes.createEnum( from: s)
        myCompiler!.semStack.discardTop() // VALUETHICKNESS token
    }
    

    func _semAddBarCodeDate() -> Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.barCodeDate.setBarCodeDateFromString( from: s )
        myCompiler!.semStack.discardTop() // BARCODEDATE or BARCODE-DATE token
    }

    func _semAddIssueDate() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        myCompiler!.semStack.discardTop() // ISSUEDATE token
        guard let date = BaseDate.parseIssueDate(s) else {
            _check(testAttempted: true, message: "Rejected. Invalid ISSUEDATE '\(s)'.")
            return
        }
        _itemWIP.issueDate = .issueDate(date)
        
    }
    
    
    func _semAddNotes() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.notes = s
        myCompiler!.semStack.discardTop() // NOTES token
    }
    
    
    func _semAddPaneID() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.paneID = PaneID( s )
        myCompiler!.semStack.discardTop() // PANEID token
    }
    
    
    func _semAddPaper() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.paper = papers.createEnum( from: myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // PAPER token
    }

    
    func _semAddPerforation() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.perforation = perforations.createEnum( from: s)
        myCompiler!.semStack.discardTop() // PERFORATION token
    }
    
    
    func _semAddPerforationEdges() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        var s = myCompiler!.semStack.popAsString()
        if s == PerfEdgesStyle.allCut {
            _itemWIP.perfEdgesStyle.left = .cut
            _itemWIP.perfEdgesStyle.right = .cut
            _itemWIP.perfEdgesStyle.top = .cut
            _itemWIP.perfEdgesStyle.bottom = .cut
        } else {
            _itemWIP.perfEdgesStyle.bottom = onePerfEdgeStyle.createEnum( from: s)
            myCompiler!.semStack.discardTop() // BOTTOM token
            s = myCompiler!.semStack.popAsString()
            _itemWIP.perfEdgesStyle.top = onePerfEdgeStyle.createEnum( from: s)
            myCompiler!.semStack.discardTop() // TOP token
            s = myCompiler!.semStack.popAsString()
            _itemWIP.perfEdgesStyle.right = onePerfEdgeStyle.createEnum( from: s)
            myCompiler!.semStack.discardTop() // RIGHT token
            s = myCompiler!.semStack.popAsString()
            _itemWIP.perfEdgesStyle.left = onePerfEdgeStyle.createEnum( from: s)
            myCompiler!.semStack.discardTop() // LEFT token
        }
        myCompiler!.semStack.discardTop() // PERFEDGES token
    }
    
    
    func _semAddPhosphorLayout() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.phLayout = phLayouts.createEnum( from: s )
        
        switch _itemWIP.phLayout {
            
        case .noBands:
            _itemWIP.phWidth  = .notRelavent
            _itemWIP.phInk = .notRelavent
            _itemWIP.phScreen = .notRelavent
 
        case .allOver:
            _itemWIP.phWidth  = .allOver
            // TODO: Do we need to add values for...
//            _itemWIP.phInk = ???
//            _itemWIP.phScreen = ???
            
            
        default:
            break
        }
        
        myCompiler!.semStack.discardTop() // PHLAYOUT token
    }
    
    
    func _semAddPhosphorScreen() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.phScreen = phScreens.createEnum( from: s )
        myCompiler!.semStack.discardTop() // DOP token
    }
    
    
    func _semAddPhosphorInk() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
            // Note the PHINK will be an ExactKeyword token if all Uppercase
            // If initial capital then the token comes through as an identifier which
            // if correct will work. If not createEnum will fail.
            // THIS DOES NOT WORK AS STATED ABOVE - has to be all caps
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.phInk = phInks.createEnum( from: s.uppercased())
        _check(testAttempted: ( !_itemWIP.phInk.isSet() ), message: "Phosphor Ink invalid or unresolved: \(s).")
        myCompiler!.semStack.discardTop() // PHTYPE token
    }
    
    
    
    func _semAddPhosphorWidth() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
//        switch s {
//            case "NONE":
//                _itemWIP.phWidth  = .noBands
//                _itemWIP.phLayout = phLayouts.createEnum( from: s )
//                
//            case "ALL-OVER": fallthrough
//            case "ALLOVER":
//                _itemWIP.phWidth  = .allOver
//                _itemWIP.phLayout = phLayouts.createEnum( from: s )
//            
//            default:
                _itemWIP.phWidth  = phWidths.createEnum( from: s)
        if _itemWIP.phWidth == .unset {
            _itemHasErrors = true
            let s = "Error: Illegal phosphor width \(s)."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
//                _itemWIP.phLayout = phLayouts.createEnum( from: myCompiler!.semStack.popAsString() )
//        }
        myCompiler!.semStack.discardTop() // PHWIDTH token
    }
    
    func _semAddPortrait() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.portrait = portraits.createEnum( from: s)
        myCompiler!.semStack.discardTop() // PORTRAIT token
    }
    
    
    func _semAddPrinter() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.printer = printers.createEnum( from: myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // PRINTER token
    }
    
    
    func _semAddPrintingMethod() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.printingMethod = printingMethods.createEnum( from: myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // PRINTINGMETHOD token
    }
    
    func _semAddReferenceEntry() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.referencesEntry.add( element: s )
        myCompiler!.semStack.discardTop() // ReferenceEntry token
    }
    
    
    
    func _semAddRegionalSymbolType() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.regionalSymbolType = regionalSymbolTypes.createEnum( from: s)
        myCompiler!.semStack.discardTop() // SYMBOLTYPE token
    }
    
    
    func _semAddScreenedValue() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.screenedValue = screenedValues.createEnum( from: s)
        myCompiler!.semStack.discardTop() // SCREENEDVALUE token
    }
    
    
    func _semAddSecurityCode() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.securityCode = securityCodes.createEnum( from: s)
        myCompiler!.semStack.discardTop() // SECURITY token
    }
    
    
    func _semAddSize() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.size = sizes.createEnum( from: s)
        myCompiler!.semStack.discardTop() // SIZE token
    }
    
    
    func _semSubSourceEnd() throws -> Void {

        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        myCompiler!.semStack.discardTop() // END token

        let column = Int(myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // COLUMN token
        let row = Int(myCompiler!.semStack.popAsString())
        myCompiler!.semStack.discardTop() // ROW token
        myCompiler!.semStack.discardTop() // STAMP token

        // Restore the parent even when this STAMP has invalid coordinates.
        let subSource = _itemWIP
        _itemWIP = _itemWIPSave

        // Allow an explicit STAMP at (1,1) in a sheet without a LAYOUT clause.
        try _setDefaultSheetLayoutIfNeeded()
        guard let row, let column,
              row > 0, row <= _itemWIP.subSources.rows,
              column > 0, column <= _itemWIP.subSources.columns else {
            _check(testAttempted: true,
                   message: "STAMP row or column is outside the source layout (one-based coordinates).")
            return
        }

        // The DSL is one-based; the in-memory layout is zero-based.
        try _itemWIP.subSources.addSubSource(subSource: subSource,
                                             row: row - 1, column: column - 1)
    }


    func _semAddSourceName() {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        _itemWIP.sourceName = myCompiler!.semStack.popAsString()
        myCompiler!.semStack.discardTop() // SOURCE_NAME token
    }
    
    
    func _semAddSubSourceStart() throws -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        
        // We are going to save the current itemWIP for now and use the full power of the semantic actions
        // to create fully flexible subSources - potentially allowing any of the <ItemsDataOpts> to be added to a sub-source
        
        _itemWIPSave = _itemWIP
        _itemWIP = SourceRecord( )
        
        _itemWIP.currency = _itemWIPSave.currency
        
        let s = myCompiler!.semStack.popAsString()          // The colour
        _itemWIP.colour = StampColour.createColourFromString( from: s )
        
        let faceValue = myCompiler!.semStack.popAsString() // The faceValue
        let denom = denominations.createEnum( from: myCompiler!.semStack.popAsString())
        _itemWIP.denomination = denom
        _itemWIP.faceValue = FaceValue.constructFaceValue(from: faceValue, currency: _itemWIP.currency, denomination: _itemWIP.denomination )
        
        // We leave ROW and COLUMN on the stack for processing in semSubSourceEnd()
    }
    
    
    func _semAddValue() throws -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        if validation == .finalCompilation && _itemWIP.currency == .unset {
            _itemHasErrors = true
            let s = "Error: Currency has not been defined. Cannot process a Face Value before the Currency is set."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
        let fv = myCompiler!.semStack.popAsString()
        _itemWIP.denomination = denominations.createEnum( from: myCompiler!.semStack.popAsString() )
        if ( _itemWIP.denomination != .vi ) {
            _itemWIP.currency = .decimal
        }
        // Decode the amount without recording an inferred currency as research data.
        var valueCurrency = _itemWIP.currency
        if validation == .researchImport && valueCurrency == .unset {
            valueCurrency = fv.hasSuffix("d") || (fv.contains("/") && !fv.hasSuffix("p")) ? .lsd : .decimal
        }
        _itemWIP.faceValue = FaceValue.constructFaceValue(from: fv, currency: valueCurrency, denomination: _itemWIP.denomination)
        myCompiler!.semStack.discardTop() // VALUE token
    }

    
    func _semAddValuePosition() -> Void{
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        
            // Assume middle/middle
        _itemWIP.valuePositionHorizontal = .middle
        _itemWIP.valuePositionVertical = .middle
        
        let s = myCompiler!.semStack.popAsString()
        let v = valuePositionsVertical.createEnum( from: s)
        let h = valuePositionsHorizontal.createEnum( from: s)
        let s1 = myCompiler!.semStack.popAsString()
        let v1 = valuePositionsVertical.createEnum( from: s1)
        let h1 = valuePositionsHorizontal.createEnum( from: s1)
        
            // We ignore everything except Left, Right, High, Low
        if v  == .high { _itemWIP.valuePositionVertical = .high }
        if v  == .low  { _itemWIP.valuePositionVertical = .low }
        if v1 == .high { _itemWIP.valuePositionVertical = .high }
        if v1 == .low  { _itemWIP.valuePositionVertical = .low }
        
        if h  == .left  { _itemWIP.valuePositionHorizontal = .left }
        if h  == .right { _itemWIP.valuePositionHorizontal = .right }
        if h1 == .left  { _itemWIP.valuePositionHorizontal = .left }
        if h1 == .right { _itemWIP.valuePositionHorizontal = .right }
        
        myCompiler!.semStack.discardTop() // VALUEPOSITION token
    }
    
    
    func _semAddValueShape() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.valueShape = valueShapes.createEnum( from: s)
        myCompiler!.semStack.discardTop() // VALUETHICKNESS token
    }
    
    
    func _semAddVarnish() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.varnish = varnishes.createEnum( from: s.uppercased())
        myCompiler!.semStack.discardTop() // VARNISH token
    }
    
    
    func _semAddWithdrawalDate() -> Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        let s = myCompiler!.semStack.popAsString()
        _itemWIP.withdrawalDate.setWithdrawalDateFromString( from: s )
        myCompiler!.semStack.discardTop() // WITHDRAWAL-DATE token
    }
    
    
//    private func _reverseStack( backTo token: Token ) -> TokenStack {
//        var revStack: TokenStack = TokenStack()
//        var t = myCompiler!.semStack.pop()
//        if (token == .noToken) {
//            while !myCompiler!.semStack.isEmpty {
//                revStack.push( t! )
//                t = myCompiler!.semStack.pop()
//            }
//            revStack.push( t! )
//        } else {
//            while (t != token && t != nil ) {
//                revStack.push( t! )
//                t = myCompiler!.semStack.pop()
//            }
//        }
//        return revStack
//    }
    
}

    
