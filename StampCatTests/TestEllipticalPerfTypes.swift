//
//  TestEllipticalPerfTypes.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 06/06/2023.
//

import XCTest

final class TestEllipticalPerfTypes: XCTestCase {

    func testEllipticalPerfTypes() -> Void {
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
        
        print("-------------------------START OF ELLIPTICALPERF TESTS---------------------------")
        
        
        testStr =
    """
    BOOKLET bref
    ELLIPTICALPERFTYPE: RUGBYBALL
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .rugbyBall
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Rugby Ball")
        
        testStr =
    """
    BOOKLET bref
    ELLIPTICAL-PERF-TYPE: RUGBYBALL
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .rugbyBall
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Rugby Ball")
        
        testStr =
    """
    BOOKLET bref
    EPERF-TYPE: RUGBYBALL
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .rugbyBall
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Rugby Ball")
        
        testStr =
    """
    BOOKLET bref
    EPERF-TYPE: TYPE1
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .rugbyBall
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Rugby Ball")
        
        testStr =
    """
    BOOKLET bref
    EPERF-TYPE: TYPE-1
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .rugbyBall
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Rugby Ball")
        
        testStr =
    """
    BOOKLET bref
    EPERF-TYPE: SAUSAGE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .sausage
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Sausage")
        
        testStr =
    """
    BOOKLET bref
    EPERF-TYPE: TYPE2
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .sausage
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Sausage")
        
        testStr =
    """
    BOOKLET bref
    EPERF-TYPE: TYPE-2
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.ellipticalPerfType = .sausage
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].ellipticalPerfType.description
        XCTAssert(s1=="Sausage")
    }
}
