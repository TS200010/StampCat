//
//  TestSecurity.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 08/05/2023.
//

import XCTest

@testable import StampCat

final class TestSecurity: XCTestCase {
    
    func testSecurity() -> Void {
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
        
        print("------------------------START OF SECURITY TESTS-------------------------")
        
        testStr =
    """
    BOOKLET bref
    SECURITYCODES YES
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.securityCode = .present
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].securityCode.description
        XCTAssert(s1=="Security Codes Present")
        
        testStr =
    """
    BOOKLET bref
    SECURITY-CODES PRESENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.securityCode = .present
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].securityCode.description
        XCTAssert(s1=="Security Codes Present")
        
        testStr =
    """
    BOOKLET bref
    SECURITYCODES NO
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.securityCode = .notPresent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].securityCode.description
        XCTAssert(s1=="No Security Codes")
        
        testStr =
    """
    BOOKLET bref
    SECURITY-CODES ABSENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.securityCode = .notPresent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].securityCode.description
        XCTAssert(s1=="No Security Codes")
        
        testStr =
    """
    BOOKLET bref
    SECURITYCODES NOT-RELAVENT
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.securityCode = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].securityCode.description
        XCTAssert(s1=="Not Relavent")
        
    }
}
