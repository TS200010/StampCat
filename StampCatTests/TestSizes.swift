//
//  TestSizes.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 06/05/2023.
//

import XCTest

@testable import StampCat

final class TestSizes: XCTestCase {
    
    func testSizes() -> Void {
#if DEBUG
gRunningTests = true
#endif
        
        func t(s:String, errorExpected:Bool){
            do {
                try ssDBFactory.initStampSourcesFactory()
                try ssDB = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: s, type: inputType.string) )
            } catch {
                print("\(error)")
                if !errorExpected {
                    XCTAssert(false)
                }
            }
            ssDBref = SourceStore(/*name: ""*/)
        }
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB = SourceStore(/*name: ""*/)
        var ssDBref = SourceStore(/*name: ""*/)
        var testStr: String = ""
        
        print("-------------------------START OF SIZES TESTS---------------------------")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ20x24
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz20x24
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="20x24mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz20x24
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz20x24
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="20x24mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ24x20
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz24x20
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="24x20mm")

    
        testStr =
    """
    BOOKLET bref
    SIZE SZ29x34
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz29x34
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="29½x34½mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz29x34
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz29x34
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="29½x34½mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ29x40
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz29x40
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="29½x40mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz29x40
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz29x40
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="29½x40mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ24x24
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz24x24
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="24x24mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz24x24
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz24x24
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="24x24mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ29x24
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz29x24
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="29½x24mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz29x24
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz29x24
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="29½x24mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ38x30
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz38x30
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="38½x30mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz38x30
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz38x30
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="38½x30mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ30x35
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz30x35
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="30x35½mm")
       
        testStr =
    """
    BOOKLET bref
    SIZE Sz30x35
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz30x35
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="30x35½mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE SZ59x65
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz59x65
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="59x65mm")
        
        testStr =
    """
    BOOKLET bref
    SIZE Sz59x65
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.size = .sz59x65
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].size.description
        XCTAssert(s1=="59x65mm")
    }
}
