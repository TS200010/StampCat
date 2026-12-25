//
//  TestColours.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 28/04/2023.
//

import XCTest
@testable import StampCat

final class TestColours: XCTestCase {
    
    func testColours() -> Void {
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
        
        print("-----------------------START OF COLOURS TESTS--------------------------")

        
        testStr =
    """
    BOOKLET bref
    COLOUR: Olive
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        // FIXME: Not good digging inside like this
        ssDBrec.colour = .colour( .olive )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        _ = ssDB.recordsCollection == ssDBref.recordsCollection
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        let s1 = ssDB.recordsCollection[0].colour.description
        XCTAssert(s1=="Olive")
    }
}

