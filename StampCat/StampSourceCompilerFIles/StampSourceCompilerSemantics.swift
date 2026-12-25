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
    
    private var _itemWIP = SourceRecord( sourceType: .unset)
    
    private var _itemWIPSave = SourceRecord( sourceType: .unset)
    
    private var _itemRecordKeyWIP = ""
    

    // MARK: --- Initialisers

    init( ){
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
            let s = "Error: \(_itemWIP.recordKey) - " + message
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
            return false
        }
        return true
    }
    
    
    private func _saveItemWIP()->Void {
        
        // Only add new records if the _itemWIP is actually defining a new pane
        // ... rather than an existing source (eg booklet) with a pane that was defined before
        // If just a skeleton then add a reference to an earlier record
        // JUST SAVE THE FIRST OCCURANCE OF THE PANE
//        if _itemWIP.isSkeleton( ) {
//            _sourceRecordsCollectionWIP.addItemReference( from: _itemWIP )
//        } else {
//            _sourceRecordsCollectionWIP.add( record: _itemWIP )
//        }
        
        _sourceRecordsCollectionWIP.add( record: _itemWIP )
        let s = "Source Record created: \(_itemWIP.recordKey) with pane \(_itemWIP.paneID)"
        StampCatApp.gGlobalAlert.publish( alert: s, type: .information)
        
    }
    
    
    private func _startNewItem( type: sourceTypes ){
        
        _itemWIP = SourceRecord(initValues: _defaultsItem)
//        _itemWIP.subSources.initSubSources()
        _itemWIP.sourceFileName = myCompiler?.fileBeingCompiled ?? gUnset
        _itemWIP.sourceType = type
        _itemWIP.recordKey = myCompiler!.semStack.popAsString()
        myCompiler!.semStack.discardTop()
    }
    
    
    private func _startNewItemFrom( base: SourceRecord, newRecordKey: String ){
        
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
        _defaultsItem = _itemWIP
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
        if let rec = _sourceRecordsCollectionWIP.paneAlreadyDefined( pane: _itemWIP.paneID ) {
            _itemWIP.copyUnsetFields( from: rec )
        }
        
        // Initial checks
        if _itemWIP.sourceType != .defaults {
            
            // Check SourceLayout is 1x1 for Stamps
            if _itemWIP.sourceType == .sheet {
                _check( testAttempted: !_itemWIP.subSources.isOneByOne(), message: "Stamp Layout must be 1x1 for sheets.")
            }
            
            // Check a SourceLayout is specified for Sources with multiple stamps
            if _itemWIP.sourceType == .bookletPane || _itemWIP.sourceType == .prestigeBookletPane || _itemWIP.sourceType == .multiValueBookletPane || _itemWIP.sourceType == .multiValueCoil {
//                _check( testAttempted: ( (_itemWIP.subSources.columns == 0) || (_itemWIP.subSources.rows == 0) ), message: "Source Layout is not a valid layout ... (rows=\(_itemWIP.subSources.rows ) columns=\(_itemWIP.subSources.columns )) \n")
                if !(_check( testAttempted: ( (_itemWIP.subSources.columns == 0) || (_itemWIP.subSources.rows == 0) ), message: "Stamp Layout must be specified for multi-value sources.") ) {
                        // RECOVERY: Put in 1x1 block so that we can proceed
                    _itemWIP.subSources.initSubSources()
                        // Make sure it worked
                    _check( testAttempted: ( (_itemWIP.subSources.columns == 0) || (_itemWIP.subSources.rows == 0) ), message: "Error recovery did not succeed.")
                }
                
            }
            
            // Check that a Face Value is set
            _check( testAttempted: !_itemWIP.faceValue.isSet(), message: "Face Value not set.")
            
            // Check the Colour is set
            _check( testAttempted: !_itemWIP.colour.isSet(), message: "Colour not set.")
        }
        
        // If its not a multi-value item then use the value and colour for all the stamps
        if !_itemWIP.sourceType.isMultiValue && _itemWIP.sourceType != .defaults {
            var s = SourceRecord()
            // FIXME: As we add more fields we need to add fields copied here (I think)
            s.colour = _itemWIP.colour
            s.faceValue = _itemWIP.faceValue
            try _itemWIP.subSources.addIdenticalSubSources(subSource: s)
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
        
        // Run remaining checks
        if _itemWIP.sourceType != .defaults {
            if _itemWIP.subSources.isOneByOne() {
                _check( testAttempted: !_itemWIP.denomination.isSet(), message: "Denomination not set.")
                _check( testAttempted: !_itemWIP.colour.isSet(), message: "Colour not set.")
            }
            _check( testAttempted: !_itemWIP.country.isSet(), message: "Country not set.")
            _check( testAttempted: !_itemWIP.currency.isSet(), message: "Currency not set.")
            _check( testAttempted: !_itemWIP.printer.isSet(), message: "Printer not set.")
            _check( testAttempted: !_itemWIP.printingMethod.isSet(), message: "PrintingMethod not set.")
            _check( testAttempted: !_itemWIP.gum.isSet(), message: "Gum not set.")
            
            if _itemWIP.paper.mayHavePhBands() {
                _check( testAttempted: !_itemWIP.phLayout.isSet(), message: "Phosphor Layout not set.")
                _check( testAttempted: !_itemWIP.phInk.isSet(), message: "Phosphor Ink not set.")
                _check( testAttempted: !_itemWIP.phWidth.isSet(), message: "Phosphor Width not set.")
                _check( testAttempted: !_itemWIP.phScreen.isSet(), message: "Phosphor Screen not set.")
            }
            _check( testAttempted: !_itemWIP.size.isSet(), message: "Size not set.")
            _check( testAttempted: !_itemWIP.perforation.isSet(), message: "Perforations not set.")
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
        let columns = Int( myCompiler!.semStack.popAsString() ) ?? 1
        myCompiler!.semStack.discardTop() // COLUMNS token
        let rows = Int( myCompiler!.semStack.popAsString() ) ?? 1
        _itemWIP.subSources.createSourceLayout(rows: rows, columns: columns)
        myCompiler!.semStack.discardTop() // ROWS token
        myCompiler!.semStack.discardTop() // LAYOUT token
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
        _itemWIP.issueDate.setIssueDateFromString( from: s )
        myCompiler!.semStack.discardTop() // ISSUEDATE token
        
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
    
    
    func _semSubSourceEnd() throws ->Void {
        
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        
        myCompiler!.semStack.discardTop() // END token
        
        // ROW and COLUMN were left on the stack so we process them here
        
//        print( _itemWIPSave.subSources )
        
        var val = myCompiler!.semStack.popAsString()
        let column = Int( val )
        if (column==nil){
            let s = "Error: Source Layout Item for a Column index (\(val)) cannot be converted to an Int."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
        if (column! > _itemWIPSave.subSources.columns) {
            let s = "Error: Source Layout Column Index(\(column!)) out of range (1...\(_itemWIPSave.subSources.columns))."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
        myCompiler!.semStack.discardTop() // COLUMN token
        
        val = myCompiler!.semStack.popAsString()
        let row = Int( val )
        if (row==nil){
            let s = "Error: Source Layout Item for a Row index (\(val)) cannot be converted to an Int."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
        if (row! > _itemWIPSave.subSources.rows) {
            let s = "Error: Source Layout Row Index(\(row!)) out of range (1...\(_itemWIPSave.subSources.rows))."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
        
        myCompiler!.semStack.discardTop() // ROW token
        myCompiler!.semStack.discardTop() // STAMP token
        
        try _itemWIPSave.subSources.addSubSource( subSource: _itemWIP, row: row!, column: column! )
        
        _itemWIP = _itemWIPSave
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
        
        // FIXME: I wish we didnt have to do this but I cannot find a way out without infinite recursion
        _itemWIP.subSources.initSubSources()
        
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
        if _itemWIP.currency == .unset {
            let s = "Error: Currency has not been defined. Cannot process a Face Value before the Currency is set."
            StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
        }
        let fv = myCompiler!.semStack.popAsString()
        _itemWIP.denomination = denominations.createEnum( from: myCompiler!.semStack.popAsString() )
        if ( _itemWIP.denomination != .vi ) {
            _itemWIP.currency = .decimal
        }
        _itemWIP.faceValue = FaceValue.constructFaceValue(from: fv, currency: _itemWIP.currency, denomination: _itemWIP.denomination )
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

    
