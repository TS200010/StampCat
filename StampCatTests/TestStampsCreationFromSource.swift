//
//  TestStampsCreationFromSource.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 13/06/2023.
//

import XCTest

@testable import StampCat

final class TestStampsCreationFromSource: XCTestCase {

     
    func testStampsCreationFromSource() throws -> Void{
#if DEBUG
gRunningTests = true
#endif
        // FIXME: Need to rewrite for SubSource implementation
        
/*
        func t(s:String){
            do {
                try ssDBFactory.initStampSourcesFactory()
                try ssDB = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: s, type: inputType.string) )
            } catch {
                print("\(error)")
                XCTAssert(false)
            }
            ssDBref = SourceStore(/*name: ""*/)
        }
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB = SourceStore(/*name: ""*/)
        var ssDBref = SourceStore(/*name: ""*/)
        
        var sDBrec = StampRecord()
        var sDBRef = StampStore()
        var sDB = StampStore()

        var testStr: String = ""
        
        print("-------------------------START OF SOURCE LAYOUTS TESTS---------------------------")
        
        
        testStr =
    """
    BOOKLET bref
        CURRENCY DECIMAL
        LAYOUT ROWS 1 COLUMNS 1
            STAMP ROW 1 COLUMN 1 VI 3p Olive
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey  = "bref"
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        var sl = SourceLayout( )
        sl.createSourceLayout(rows: 1, columns: 1)
        var v = "3p"
        var fv = FaceValue()
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        do { try fv = FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) ) } catch { XCTAssert(false) }
        var ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        do { try sl.addStamp( stamp: ss, row: 1, column: 1) } catch { XCTAssert(false) }
        ssDBrec.subSources = sl
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        // Create a StampsDB from ssDB above
//        sDB.createStampItems( fromSourceModel: ssDB )

        // Set up a Stamp and add to a StampsDB
        sDBrec.recordKey = "bref"
        sDBrec.denomination = .vi
//        sDBrec.currency = .decimal
        sDBrec.faceValue = fv
        sDBrec.colour = .colour( .olive  )
        sDBRef.appendRecord( record: sDBrec )
        XCTAssert(sDB.recordsCollection == sDBRef.recordsCollection)
        
        testStr =
    """
    BOOKLET bref
        CURRENCY DECIMAL
        LAYOUT ROWS 2 COLUMNS 1
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            STAMP ROW 2 COLUMN 1 VI 5p Sepia
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey  = "bref"
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        sl = SourceLayout( )
        sl.createSourceLayout(rows: 2, columns: 1)
//        sl.rows = 2
//        sl.columns = 1

        v = "3p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 1)
        
        v = "5p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .sepia  )
        try sl.addStamp( stamp: ss, row: 2, column: 1)
        
        ssDBrec.sourceLayout = sl
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        // Create a StampsDB from ssDB above
        sDB = StampStore()
//        sDB.createStampItems( fromSourceModel: ssDB )
       
        // Add another stamp to sDBRef
        sDBrec.recordKey = "bref"
        sDBrec.denomination = .vi
//        sDBrec.currency = .decimal
        sDBrec.faceValue = fv
        sDBrec.colour = .colour( .sepia  )
        sDBRef.appendRecord( record: sDBrec )
        XCTAssert(sDB.recordsCollection == sDBRef.recordsCollection)
        
        testStr =
    """
    BOOKLET bref
        CURRENCY DECIMAL
        LAYOUT ROWS 1 COLUMNS 2
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            STAMP ROW 1 COLUMN 2 VI 5p Sepia
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey  = "bref"
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        sl = SourceLayout( )
        sl.createSourceLayout(rows: 1, columns: 2)
//        sl.rows = 1
//        sl.columns = 2
        
        v = "3p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 1)
        
        v = "5p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .sepia  )
        try sl.addStamp( stamp: ss, row: 1, column: 2)
        
        ssDBrec.sourceLayout = sl
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        // Create a StampsDB from ssDB above
        sDB = StampStore()
//        sDB.createStampItems( fromSourceModel: ssDB )
       
        // This SSDB should produce the same sDB as before
        XCTAssert(sDB.recordsCollection == sDBRef.recordsCollection)
        
        testStr =
    """
    BOOKLET bref
        CURRENCY DECIMAL
        LAYOUT ROWS 2 COLUMNS 2
            STAMP ROW 1 COLUMN 1 VI 11p Olive
            STAMP ROW 1 COLUMN 2 VI 12p Olive
            STAMP ROW 2 COLUMN 1 VI 21p Olive
            STAMP ROW 2 COLUMN 2 VI 22p Olive
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        sDBRef = StampStore()
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey  = "bref"
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        sl = SourceLayout( )
        sl.createSourceLayout(rows: 2, columns: 2)
//        sl.rows = 2
//        sl.columns = 2

        v = "11p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 1)
        sDBrec = StampRecord()
        sDBrec.recordKey = "bref"
        sDBrec.denomination = .vi
//        sDBrec.currency = .decimal
        sDBrec.faceValue = fv
        sDBrec.colour = .colour( .olive  )
        sDBRef.appendRecord( record: sDBrec )
        
        v = "12p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 2)
        sDBrec = StampRecord()
        sDBrec.recordKey = "bref"
        sDBrec.denomination = .vi
//        sDBrec.currency = .decimal
        sDBrec.faceValue = fv
        sDBrec.colour = .colour( .olive  )
        sDBRef.appendRecord( record: sDBrec )
        
        v = "21p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 2, column: 1)
        sDBrec = StampRecord()
        sDBrec.recordKey = "bref"
        sDBrec.denomination = .vi
//        sDBrec.currency = .decimal
        sDBrec.faceValue = fv
        sDBrec.colour = .colour( .olive  )
        sDBRef.appendRecord( record: sDBrec )
        
        v = "22p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 2, column: 2)
        sDBrec = StampRecord()
        sDBrec.recordKey = "bref"
        sDBrec.denomination = .vi
//        sDBrec.currency = .decimal
        sDBrec.faceValue = fv
        sDBrec.colour = .colour( .olive  )
        sDBRef.appendRecord( record: sDBrec )
        
        ssDBrec.sourceLayout = sl
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        // Create a StampsDB from ssDB above
        sDB = StampStore()
//        sDB.createStampItems( fromSourceModel: ssDB )

        XCTAssert(sDB.recordsCollection == sDBRef.recordsCollection)

        testStr =
    """
    BOOKLET bref
        CURRENCY DECIMAL
        LAYOUT ROWS 3 COLUMNS 3
            STAMP ROW 1 COLUMN 1 VI 11p Olive
            STAMP ROW 1 COLUMN 2 VI 12p Olive
            STAMP ROW 1 COLUMN 3 VI 13p Olive
            STAMP ROW 2 COLUMN 1 VI 21p Olive
            STAMP ROW 2 COLUMN 2 VI 22p Olive
            STAMP ROW 2 COLUMN 3 VI 23p Olive
            STAMP ROW 3 COLUMN 1 VI 31p Olive
            STAMP ROW 3 COLUMN 2 VI 32p Olive
            STAMP ROW 3 COLUMN 3 VI 33p Olive
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey  = "bref"
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        sl = SourceLayout( )
        sl.createSourceLayout(rows: 3, columns: 3)
//        sl.rows = 3
//        sl.columns = 3

        v = "11p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 1)
        
        v = "12p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 2)
        
        v = "13p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 1, column: 3)
        
        
        v = "21p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 2, column: 1)
        
        v = "22p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 2, column: 2)
        
        v = "23p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 2, column: 3)
        
        v = "31p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 3, column: 1)
        
        v = "32p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 3, column: 2)
        
        v = "33p"
        fv = FaceValue.viValue( CurrencyVal.decimal( decimalValue(s: v) ) )
//        fv = try FaceValue(value: .viValue( .decimal( decimalValue(s: v) ) ) )
        ss = SourceStamp( )
        ss.value = fv
        ss.colour = .colour( .olive  )
        try sl.addStamp( stamp: ss, row: 3, column: 3)
        
        ssDBrec.sourceLayout = sl
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
 */
    }

}
