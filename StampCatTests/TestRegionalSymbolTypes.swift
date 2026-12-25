//
//  TestRegionalSymbolTypes.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 05/06/2023.
//

import XCTest

final class TestRegionalSymbolTypes: XCTestCase {

    func testRegionalSymbolTypes() -> Void {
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
        
        print("-------------------------START OF FONTS TESTS---------------------------")
        
        
        testStr =
    """
    BOOKLET bref
    REGIONALSYMBOLTYPE: TYPE-1
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.regionalSymbolType = .type1
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].regionalSymbolType.description
        XCTAssert(s1=="Type 1")
        
        testStr =
    """
    BOOKLET bref
    REGIONAL-SYMBOL-TYPE: TYPE-2
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.regionalSymbolType = .type2
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].regionalSymbolType.description
        XCTAssert(s1=="Type 2")
        
        testStr =
    """
    BOOKLET bref
    REGIONALSYMBOLTYPE: NOT-RELAVENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.regionalSymbolType = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].regionalSymbolType.description
        XCTAssert(s1=="Not Relavent")
        
    }
    
}
