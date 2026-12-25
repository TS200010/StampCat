//
//  TestPrintMethods.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 12/04/2023.
//

import XCTest
@testable import StampCat

final class TestPrintMethods: XCTestCase {

    func testPrintMethods() -> Void {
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
        
        print("-------------------------START OF PRINTMETHODS TESTS---------------------------")

        testStr =
    """
    BOOKLET bref
    PRINTINGMETHOD: GRAVURE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .photogravure
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Photogravure")
        
        testStr =
    """
    BOOKLET bref
    PRINTMETHOD: EMBOSSED
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .embossed
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Embossed")
        
        testStr =
    """
    BOOKLET bref
    PRINTINGMETHOD: ENGRAVED
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .engraved
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Engraved")
        
        testStr =
    """
    BOOKLET bref
    PRINTINGMETHOD: LETTERPRESS
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .letterpress
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Letterpress")
        
        testStr =
    """
    BOOKLET bref
    PRINTINGMETHOD: LITHO
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .lithography
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Lithography")
        
        testStr =
    """
    BOOKLET bref
    PRINTINGMETHOD: LITHOGRAPHY
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .lithography
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Lithography")
        
        testStr =
    """
    BOOKLET bref
    PRINTING-METHOD: PHOTOGRAVURE
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .photogravure
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="Photogravure")
        
        testStr =
    """
    BOOKLET bref
    PRINTING-METHOD: EME
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printingMethod = .eme
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].printingMethod.description
        XCTAssert(s1=="EME")
        
    }
}
