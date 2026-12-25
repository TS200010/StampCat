//
//  TestCountries.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 12/04/2023.
//

import XCTest

@testable import StampCat

final class TestCountries: XCTestCase {

    func testCountries() -> Void {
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
            ssDBref = SourceStore()
        }
        
        var ssDBref = SourceStore(/*name: ""*/)
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB = SourceStore(/*name: ""*/)

        var testStr: String = ""
        
        print("-------------------------START OF COUNTRIES TESTS---------------------------")


        testStr =
    """
    BOOKLET bref
    COUNTRY: GB
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .greatBritain
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        if (ssDB.recordsCollection == ssDBref.recordsCollection) {
            print( "OK" )
        }
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Great Britain")
       
        testStr =
    """
    BOOKLET bref
    COUNTRY: GREATBRITAIN
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .greatBritain
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Great Britain")
        
        testStr =
    """
    BOOKLET bref
    COUNTRY: SCOTLAND
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .scotland
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Scotland")
        
        testStr =
    """
    BOOKLET bref
    COUNTRY: IOM
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .isleOfMan
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Isle of Man")
        
        testStr =
    """
    BOOKLET bref
    COUNTRY: ISLEOFMAN
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .isleOfMan
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Isle of Man")
        
        testStr =
    """
    BOOKLET bref
    COUNTRY: NI
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .northernIreland
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Northern Ireland")
        
        testStr =
    """
    BOOKLET bref
    COUNTRY: WALES
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.country = .wales
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].country.description
        XCTAssert(s1=="Wales")
    }
}

