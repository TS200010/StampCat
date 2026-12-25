//
//  TestValuePosition.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 05/06/2023.
//

import XCTest

final class TestValuePosition: XCTestCase {

    func testValuePosition() -> Void {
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
    VALUEPOSITION MIDDLE MIDDLE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valuePositionVertical = .middle
        ssDBrec.valuePositionHorizontal = .middle
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].valuePositionVertical.description
        XCTAssert(s1=="Middle")
        var s2 = ssDBrec.valuePositionHorizontal.description
        XCTAssert(s2=="Middle")
        
        testStr =
    """
    BOOKLET bref
    VALUEPOS HIGH MIDDLE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valuePositionVertical = .high
        ssDBrec.valuePositionHorizontal = .middle
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valuePositionVertical.description
        XCTAssert(s1=="High")
        s2 = ssDBrec.valuePositionHorizontal.description
        XCTAssert(s2=="Middle")
        
        testStr =
    """
    BOOKLET bref
    VALPOS LOW MIDDLE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valuePositionVertical = .low
        ssDBrec.valuePositionHorizontal = .middle
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valuePositionVertical.description
        XCTAssert(s1=="Low")
        s2 = ssDBrec.valuePositionHorizontal.description
        XCTAssert(s2=="Middle")
        
        testStr =
    """
    BOOKLET bref
    VALUE-POSITION MIDDLE LEFT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valuePositionVertical = .middle
        ssDBrec.valuePositionHorizontal = .left
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valuePositionVertical.description
        XCTAssert(s1=="Middle")
        s2 = ssDBrec.valuePositionHorizontal.description
        XCTAssert(s2=="Left")
        
        testStr =
    """
    BOOKLET bref
    VALUE-POSITION MIDDLE RIGHT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valuePositionVertical = .middle
        ssDBrec.valuePositionHorizontal = .right
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valuePositionVertical.description
        XCTAssert(s1=="Middle")
        s2 = ssDBrec.valuePositionHorizontal.description
        XCTAssert(s2=="Right")
        
        testStr =
    """
    BOOKLET bref
    VALUEPOSITION MIDDLE MIDDLE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.valuePositionVertical = .middle
        ssDBrec.valuePositionHorizontal = .middle
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].valuePositionVertical.description
        XCTAssert(s1=="Middle")
        s2 = ssDBrec.valuePositionHorizontal.description
        XCTAssert(s2=="Middle")
        
    }
    
}
