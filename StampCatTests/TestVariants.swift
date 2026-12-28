//
//  TestVariants.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 11/06/2023.
//

import XCTest

final class TestVariants: XCTestCase {

    func testVariants() -> Void {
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
        var testStr = ""

    // MARK: LSD
        print("-------------------------START OF VARIANTS TESTS---------------------------")
        
        testStr =
"""
DEFAULTS
    PRINTER: QUESTA
END-OF-ENTRY

BOOKLET bref
FONT: MATTHEWS
END-OF-ENTRY

END-OF-STAMPS
"""

        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.font = .matthews
        ssDBrec.printer = .questa
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        testStr =
"""
DEFAULTS
    PRINTER: QUESTA
END-OF-ENTRY

BOOKLET bref
    FONT: MATTHEWS
END-OF-ENTRY

VARIANT bref TOCREATE bref2
    PERF: PERF14X14E
END-OF-ENTRY

END-OF-STAMPS
"""

        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.font = .matthews
        ssDBrec.printer = .questa
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.font = .matthews
        ssDBrec.printer = .questa
        ssDBrec.perforation = .perf14x14E
        ssDBrec.recordKey  = "bref2"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssertEqual(ssDB.recordsCollection[0].id, ssDBref.recordsCollection[0].id)
        XCTAssert(ssDB.recordsCollection[0].isPhilatelicallyIdentical(to: ssDBref.recordsCollection[0]))
        XCTAssertEqual(ssDB.recordsCollection[1].id, ssDBref.recordsCollection[1].id)
        XCTAssert(ssDB.recordsCollection[1].isPhilatelicallyIdentical(to: ssDBref.recordsCollection[1]))
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)


    }
}
