//
//  TestReferenceEntry.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 13/06/2024.
//

import XCTest

final class TestReferenceEntry: XCTestCase {

    func testReferenceEntry() throws {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        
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
        var testStr: String = ""
        
        print("-------------------------START OF REFERENCE ENTRY TESTS---------------------------")
        
        testStr =
    """
    BOOKLET bref
    MBPCREF Pg23
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.referencesEntry.add(element: "Pg23" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].referencesEntry.description
        XCTAssert(s1=="Pg23")
        
        testStr =
    """
    BOOKLET bref
    MBPCREF DB101
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.referencesEntry.add(element: "DB101" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].referencesEntry.description
        XCTAssert(s1=="DB101")
        
        testStr =
    """
    BOOKLET bref
    MBPCREF DB101
    MBPCREF DB101(1)
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.referencesEntry.add(element: "DB101, DB101(1)" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].referencesEntry.description
        XCTAssert(s1=="DB101, DB101(1)")
        
        testStr =
    """
    BOOKLET bref
    MBPCREF DB101(1)
    SGSHEETREF pg123
    SGBOOKREF pg435
    DGREF DGN1-13
    GJBREF gjb123
    MYREF my123
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.referencesEntry.add(element: "DB101(1), pg123, pg435, DGN1-13, gjb123, my123" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].referencesEntry.description
        XCTAssert(s1=="DB101(1), pg123, pg435, DGN1-13, gjb123, my123")
    }

}
