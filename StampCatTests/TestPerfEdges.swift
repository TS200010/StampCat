//
//  TestPerfEdges.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 14/06/2023.
//

import XCTest

@testable import StampCat

final class TestPerfEdges: XCTestCase {

    func testFonts() -> Void {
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
    PERFEDGES: ALLCUT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perfEdgesStyle.left = .cut
        ssDBrec.perfEdgesStyle.right = .cut
        ssDBrec.perfEdgesStyle.top = .cut
        ssDBrec.perfEdgesStyle.bottom = .cut
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].perfEdgesStyle.description
        XCTAssert(s1=="Cut Cut Cut Cut")
        
        testStr =
    """
    BOOKLET bref
    PERFEDGES: LEFT CUT RIGHT IMPERF TOP CUT BOTTOM IMPERF
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perfEdgesStyle.left = .cut
        ssDBrec.perfEdgesStyle.right = .imperf
        ssDBrec.perfEdgesStyle.top = .cut
        ssDBrec.perfEdgesStyle.bottom = .imperf
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perfEdgesStyle.description
        XCTAssert(s1=="Cut Imperf Cut Imperf")
        
        testStr =
    """
    BOOKLET bref
    PERFEDGES: LEFT TORN RIGHT IMPERF TOP CUT BOTTOM IMPERF
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perfEdgesStyle.left = .torn
        ssDBrec.perfEdgesStyle.right = .imperf
        ssDBrec.perfEdgesStyle.top = .cut
        ssDBrec.perfEdgesStyle.bottom = .imperf
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perfEdgesStyle.description
        XCTAssert(s1=="Torn Imperf Cut Imperf")
        
        testStr =
    """
    BOOKLET bref
    PERFEDGES: LEFT CUT RIGHT TORN TOP IMPERF BOTTOM CUT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perfEdgesStyle.left = .cut
        ssDBrec.perfEdgesStyle.right = .torn
        ssDBrec.perfEdgesStyle.top = .imperf
        ssDBrec.perfEdgesStyle.bottom = .cut
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perfEdgesStyle.description
        XCTAssert(s1=="Cut Torn Imperf Cut")
        
        testStr =
    """
    BOOKLET bref
    PERFEDGES: LEFT IMPERF RIGHT CUT TOP TORN BOTTOM CUT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.perfEdgesStyle.left = .imperf
        ssDBrec.perfEdgesStyle.right = .cut
        ssDBrec.perfEdgesStyle.top = .torn
        ssDBrec.perfEdgesStyle.bottom = .cut
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].perfEdgesStyle.description
        XCTAssert(s1=="Imperf Cut Torn Cut")
    }
}
