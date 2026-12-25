//
//  TestScreenedValues.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 06/06/2023.
//

import XCTest

final class TestScreenedValues: XCTestCase {

    func testScreenedValues() -> Void {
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
        
        print("-------------------------START OF SCREENEDVALUE TESTS---------------------------")
        
        
        testStr =
    """
    BOOKLET bref
    SCREENED-VALUE: SCREENED
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.screenedValue = .screened
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].screenedValue.description
        XCTAssert(s1=="Screened")
        s1 = ssDB.recordsCollection[0].screenedValue.description
        var testPassed = s1=="Screened"
        XCTAssert( testPassed )
        if !testPassed {
            print( "Value found: \(s1)" )
        }
        
        testStr =
    """
    BOOKLET bref
    SCREENED-VALUE: YES
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.screenedValue = .screened
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].screenedValue.description
        XCTAssert(s1=="Screened")
        s1 = ssDB.recordsCollection[0].screenedValue.description
        testPassed = s1=="Screened"
        XCTAssert( testPassed )
        if !testPassed {
            print( "Value found: \(s1)" )
        }
        
        testStr =
    """
    BOOKLET bref
    SCREENED-VALUE: NOTSCREENED
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.screenedValue = .notScreened
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].screenedValue.description
        XCTAssert(s1=="Not Screened")
        
        testStr =
    """
    BOOKLET bref
    SCREENED-VALUE: NO
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.screenedValue = .notScreened
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].screenedValue.description
        XCTAssert(s1=="Not Screened")
        
        testStr =
    """
    BOOKLET bref
    SCREENED-VALUE: NOT-SCREENED
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.screenedValue = .notScreened
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].screenedValue.description
        XCTAssert(s1=="Not Screened")
        
  
        
        testStr =
    """
    BOOKLET bref
    SCREENED-VALUE: NOT-RELAVENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.screenedValue = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].screenedValue.description
        XCTAssert(s1=="Not Relavent")
    
    }
}
