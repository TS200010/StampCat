//
//  TestSourceTypes.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 12/04/2023.
//

import XCTest

@testable import StampCat

final class TestSourceTypes: XCTestCase {

    func testSourceTypes() -> Void {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        
        func compile(s:String)->Bool{
            do {
                try ssDBFactory.initStampSourcesFactory()
                try ssDB = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: s, type: inputType.string) )
            } catch {
                print("\(error)")
                return false
            }
            return true
        }
        

        let ssDBFactory = StampSourcesFactory()
        var ssDB = SourceStore(/*name: ""*/)
        let ssDBref = SourceStore(/*name: ""*/)
        var testStr: String = ""

        print("-------------------------START OF SOURCETYPES TESTS---------------------------")

        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY
END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey = "bookID1"
        ssDBref.appendRecord(/*key: "bookID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].sourceType.description
        XCTAssert(s1=="Booklet Pane")
        
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY

SHEET sheetID1
END-OF-ENTRY

END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .sheet)
        ssDBrec.recordKey = "sheetID1"
        ssDBref.appendRecord(/*key: "sheetID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[1].sourceType.description
        XCTAssert(s1=="Sheet")
    
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY

SHEET sheetID1
END-OF-ENTRY

COIL coilID1
END-OF-ENTRY

END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .coil)
       ssDBrec.recordKey = "coilID1"
        ssDBref.appendRecord(/*key: "coilID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[2].sourceType.description
        XCTAssert(s1=="Coil")
        
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY

SHEET sheetID1
END-OF-ENTRY

COIL coilID1
END-OF-ENTRY

PRESTIGEBOOKLET (prestigeID1)
    PRINTER DELARUE
    PRINTINGMETHOD LETTERPRESS
    PAPER: LOWOBA
    GUM PVAD
    COUNTRY: IOM
END-OF-ENTRY

END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .prestigeBookletPane)
        ssDBrec.printer = .delarue
        ssDBrec.printingMethod = .letterpress
        ssDBrec.paper = .lowoba
        ssDBrec.country = .isleOfMan
        ssDBrec.gum = .pvad
        ssDBrec.recordKey = "prestigeID1"
        ssDBref.appendRecord(/*key: "prestigeID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[3].sourceType.description
        XCTAssert(s1=="Prestige Booklet Pane")

    }
}
