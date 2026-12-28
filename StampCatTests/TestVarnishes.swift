//
//  TestVarnishes.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 25/04/2023.
//

import XCTest

@testable import StampCat

final class TestVarnishes: XCTestCase {
    
    func testVarnishes() throws -> Void {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        
        func t(s: String, errorExpected: Bool) throws {
            ssDBref = SourceStore()
            let result = try compileStampTestDSL(s)
            XCTAssertEqual(result.rejected, errorExpected, result.diagnosticText)
            if errorExpected {
                ssDB = SourceStore()
            } else {
                let records = try XCTUnwrap(result.records, result.diagnosticText)
                _ = try XCTUnwrap(records.records.first, result.diagnosticText)
                ssDB = SourceStore(recordsCollection: records)
            }
        }
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        var ssDB = SourceStore(/*name: ""*/)
        var ssDBref = SourceStore(/*name: ""*/)
        var testStr: String = ""
        
        print("-------------------------START OF VARNISHES TESTS---------------------------")
        print("---------------------------VARNISH WITH PHOSPHOR----------------------------")
        
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH NONE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .none
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="No Varnish")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH ALLOVER
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH ALL-OVER
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH AllOver
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH All-Over
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH UNDERPB-2MM
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .underPB2mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="2mm Under Bands")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH UnderPB-2mm
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .underPB2mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="2mm Under Bands")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH UNDERPB-4MM
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .underPB4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="4mm Under Bands")
        
        testStr =
    """
    BOOKLET bref
    PHLAYOUT CB PHWIDTH 9mm PHINK JET VARNISH UnderPB-4mm
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .greenYellow
        ssDBrec.varnish = .underPB4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="4mm Under Bands")
        
        print("-------------------------VARNISH WITHOUT PHOSPHOR---------------------------")
        
        testStr =
    """
    BOOKLET bref
    VARNISH NONE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .none
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="No Varnish")
        
        
        testStr =
    """
    BOOKLET bref
    VARNISH ALLOVER
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    VARNISH AllOver
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    VARNISH All-Over
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="All Over Varnish")
        
        testStr =
    """
    BOOKLET bref
    VARNISH UNDERPB-2MM
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .underPB2mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="2mm Under Bands")
        
        testStr =
    """
    BOOKLET bref
    VARNISH UnderPB-2mm
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .underPB2mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="2mm Under Bands")
        
        testStr =
    """
    BOOKLET bref
    VARNISH UNDERPB-4MM
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .underPB4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="4mm Under Bands")
        
        testStr =
    """
    BOOKLET bref
    VARNISH UnderPB-4mm
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .underPB4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="4mm Under Bands")
        
        print("-------------------------NOT RELAVENT---------------------------")
        
        testStr =
    """
    BOOKLET bref
    VARNISH NOT-RELAVENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="Not Relavent")
        
        testStr =
    """
    BOOKLET bref
    VARNISH NOTRELAVENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.varnish = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].varnish.description
        XCTAssert(s1=="Not Relavent")
        
    
    }
    

}
