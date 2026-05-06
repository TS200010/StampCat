//
//  StampCatTests.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 03/04/2023.
//

import XCTest
@testable import StampCat

final class StampCatTests: XCTestCase {
    
    func testMerge1()->Void {
        
#if DEBUG
gRunningTests = true
#endif
        // Basic merge
        
        print("-------------------------START OF DB MERGE TEST---------------------------")

        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB1 = SourceStore(/*name: ""*/)
        var ssDB2 = SourceStore(/*name: ""*/)
        let ssDBref = SourceStore(/*name: ""*/)
        let testStr1 =
"""
BOOKLET bref
PRINTER: BRADBURY
END-OF-ENTRY
END-OF-STAMPS
"""
        let testStr2 =
"""
SHEET sref
PAPER: LOWOBA
END-OF-ENTRY
END-OF-STAMPS
"""
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printer = .bradbury
        ssDBrec.recordKey = "bref"
        ssDBref.appendRecord( record: ssDBrec )
        
        ssDBrec = SourceRecord(sourceType: .sheet)
        ssDBrec.paper = .lowoba
        ssDBrec.recordKey = "sref"
        ssDBref.appendRecord(record: ssDBrec)
        
        do {
            try ssDBFactory.initStampSourcesFactory()
            try ssDB1 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr1, type: inputType.string) )
            try ssDB2 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr2, type: inputType.string) )
        } catch {
            print("\(error)")
            XCTAssert(false)
        }
        
        ssDB1.recordsCollection.merge(from: ssDB2.recordsCollection)
        XCTAssert(ssDB1.recordsCollection == ssDBref.recordsCollection)
    }
    
    func testMerge2()->Void {
        // Merge same key, same contents
        
        print("-------------------------START OF DB MERGE TEST2---------------------------")
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB1 = SourceStore(/*name: ""*/)
        var ssDB2 = SourceStore(/*name: ""*/)
        let ssDBref = SourceStore(/*name: ""*/)
        let testStr1 =
"""
BOOKLET bref
PRINTER: BRADBURY
END-OF-ENTRY
END-OF-STAMPS
"""
        let testStr2 =
"""
BOOKLET bref
PRINTER: BRADBURY
END-OF-ENTRY
END-OF-STAMPS
"""
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printer = .bradbury
        ssDBrec.recordKey = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        
        do {
            try ssDBFactory.initStampSourcesFactory()
            try ssDB1 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr1, type: inputType.string) )
            try ssDB2 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr2, type: inputType.string) )
        } catch {
            print("\(error)")
            XCTAssert(false)
        }
        
        ssDB1.recordsCollection.merge(from: ssDB2.recordsCollection)
        XCTAssert(ssDB1.recordsCollection == ssDBref.recordsCollection)
        
        print("--------------------------END OF DB MERGE TESTs----------------------------")
    }
    
}
