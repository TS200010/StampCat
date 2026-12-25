//
//  TestCatalogueEntry.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 13/06/2024.
//

import XCTest

final class TestCatalogueEntry: XCTestCase {


    func testCAtalogueEntry() throws {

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
        
        print("-------------------------START OF CATALOGUE ENTRY TESTS---------------------------")
        
        testStr =
    """
    BOOKLET bref
    MBPCCAT Pg23
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.catalogueEntry.add(element: "Pg23")
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].catalogueEntry.description
        XCTAssert(s1=="Pg23")
        
        testStr =
    """
    BOOKLET bref
    MBPCCAT DB101
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.catalogueEntry.add(element: "DB101" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].catalogueEntry.description
        XCTAssert(s1=="DB101")
        
        testStr =
    """
    BOOKLET bref
    MBPCCAT DB101
    MBPCCAT DB101(1)
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.catalogueEntry.add(element: "DB101, DB101(1)" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].catalogueEntry.description
        XCTAssert(s1=="DB101, DB101(1)")
        
        testStr =
    """
    BOOKLET bref
    MBPCCAT DB101(1)
    MBPCPANECAT DB102
    SGSHEETCAT UIPW7a
    SGBOOKCAT HA1
    DGCAT DGN1-16
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.catalogueEntry.add(element: "DB101(1), DB102, UIPW7a, HA1, DGN1-16" )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].catalogueEntry.description
        XCTAssert(s1=="DB101(1), DB102, UIPW7a, HA1, DGN1-16")
    }
                
}
