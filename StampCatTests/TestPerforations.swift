//
//  TestPerforations.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 04/06/2023.
//

import XCTest

final class TestPerforations: XCTestCase {

    func testPerforations() throws -> Void {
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
        
        print("------------------------START OF PERFORATIONS TESTS-------------------------")
        
        testStr =
    """
    BOOKLET bref
    PERF P15X14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14")
        
        testStr =
    """
    BOOKLET bref
    PERF P15x14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF15X14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF15x14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14")
        
        
        testStr =
    """
    BOOKLET bref
    PERF P14X14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14")
        
        testStr =
    """
    BOOKLET bref
    PERF P14x14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF14X14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF14x14
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14")
        
        testStr =
    """
    BOOKLET bref
    PERF P15X14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF P15x14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF15X14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF15x14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf15x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="15x14E")
        
        
        testStr =
    """
    BOOKLET bref
    PERF P14X14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF P14x14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF14X14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF14x14E
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf14x14E
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="14x14E")
        
        testStr =
    """
    BOOKLET bref
    PERF P13x13
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf13x13
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="13x13")
        
        testStr =
    """
    BOOKLET bref
    PERF P13X13
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf13x13
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="13x13")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF13x13
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf13x13
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="13x13")
        
        testStr =
    """
    BOOKLET bref
    PERF PERF13X13
    END-OF-ENTRY
    END-OF-STAMPS
    """
        try t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perforation = .perf13x13
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perforation.description
        XCTAssert(s1=="13x13")
        
    }
}


