//
//  TestValueShape.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 12/01/2024.
//

import XCTest

final class TestValueShape: XCTestCase {

    func testValueShape() throws {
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
        
        print("-------------------------START OF VALUEPOSITION TESTS---------------------------")
        
        
        testStr =
    """
    BOOKLET bref
    VALUE-SHAPE THICK
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valueShape = .thick
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].valueShape.description
        XCTAssert(s1=="Thick")
        
        testStr =
"""
BOOKLET bref
VALUESHAPE THIN
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valueShape = .thin
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valueShape.description
        XCTAssert(s1=="Thin")
        
        testStr =
"""
BOOKLET bref
VALUESHAPE LARGE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valueShape = .large
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valueShape.description
        XCTAssert(s1=="Large")
     
        testStr =
"""
BOOKLET bref
VALUESHAPE NOT-RELAVENT
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valueShape = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valueShape.description
        XCTAssert(s1=="Not Relavent")
        
        testStr =
"""
BOOKLET bref
VALUESHAPE NOTRELAVENT
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valueShape = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valueShape.description
        XCTAssert(s1=="Not Relavent")
        
    }

    func testNormalValueShape() throws {
        for keyword in ["VALUESHAPE", "VALUE-SHAPE"] {
            let record = try compileStampTestDSL(stampAttributeTestDSL("\(keyword) NORMAL")).requireSingleRecord()
            XCTAssertEqual(record.valueShape, .normal, keyword)
            XCTAssertEqual(record.valueShape.description, "Normal", keyword)
        }
    }

}
