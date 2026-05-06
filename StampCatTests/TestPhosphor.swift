//
//  TestPhosphor.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 19/04/2023.
//

import XCTest

@testable import StampCat

final class TestPhosphor: XCTestCase {
    
    func testPhosphor() throws ->  Void {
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
        var s1: String = ""
        
        print("-------------------------START OF PHOSPHOR TESTS---------------------------")
        
        print("--------------------PHOSPHOR BAND WIDTH AND LAYOUT TESTS-------------------")
//        testStr =
//"""
//BOOKLET bref
//PHOSPHOR ( BAND PB1LEFT 4mm END-OF-PHOSPHOR )
//END-OF-ENTRY
//END-OF-STAMPS
//"""
//
        testStr =
"""
BOOKLET bref
PHBAND PB1LEFT 4mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .pbl1
        ssDBrec.phWidth = .width4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="4mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="4mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="1 Left")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="1 Left")
        
        testStr =
"""
BOOKLET bref
PHBAND PB1L 4.5mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .pbl1
        ssDBrec.phWidth = .width45mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="4.5mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="4.5mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="1 Left")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="1 Left")
        
        testStr =
"""
BOOKLET bref
PHBAND PB1RIGHT 4.5mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .pbr1
        ssDBrec.phWidth = .width45mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="4.5mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="4.5mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="1 Right")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="1 Right")
        
        testStr =
"""
BOOKLET bref
PHBAND PB1R 9mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .pbr1
        ssDBrec.phWidth = .width9mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="9mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="9mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="1 Right")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="1 Right")
        
        testStr =
"""
BOOKLET bref
PHBAND PB2 9mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .pb2
        ssDBrec.phWidth = .width9mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="9mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="9mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="2 Bands")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="2 Bands")
        
        testStr =
"""
BOOKLET bref
PHBAND PBC 4mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="4mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="4mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="Centre")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="Centre")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 4mm
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width4mm
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phWidth.rawValue
        XCTAssert(s1=="4mm")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="4mm")
        s1 = ssDB.recordsCollection[0].phLayout.rawValue
        XCTAssert(s1=="Centre")
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="Centre")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 5mm
END-OF-ENTRY
END-OF-STAMPS
"""
//        t(s: testStr, errorExpected: true)
        // No ASSERTS here note
        
        print("------------------PHOSPHOR TYPE TESTS-------------------")
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm
PHTYPE VIOLET
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeA
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet(A)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Violet
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeA
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet(A)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Invalidcolour
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: true)
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Pink
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: true)
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE PH-A
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeA
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet(A)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm
PHTYPE BLUE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Blue
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE PH-B1
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeB1
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Blue(B1)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE GREEN
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeB1
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Green(B1)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Green
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeB1
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Green(B1)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE PH-B2
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeB2
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Green(B2)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Ph-B2
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeB2
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Green(B2)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE YELLOW
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeC
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+YellFlour(C)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE YELLOWGREEN
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeC
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+YellFlour(C)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE YELLOW-GREEN
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeC
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+YellFlour(C)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE YellowGreen
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeC
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+YellFlour(C)")
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Yellow-Green
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeC
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+YellFlour(C)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE PH-C
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeC
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+YellFlour(C)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE LIGHTBLUE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE LIGHT-BLUE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE LightBlue
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE Light-Blue
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE PH-D
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="Violet+BlueFlour(D)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE LIGHTBLUE-AFTERGLOW
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeD2
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="LightBlue and Afterglow(D2)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm
PHTYPE GREENISHYELLOW
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeJet
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="GreenishYellow(JET)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE GREENISH-YELLOW
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeJet
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="GreenishYellow(JET)")
        
        testStr =
"""
BOOKLET bref
PHBAND CB 9mm PHTYPE JET 
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .cb
        ssDBrec.phWidth = .width9mm
        ssDBrec.phInk = .typeJet
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phInk.description
        XCTAssert(s1=="GreenishYellow(JET)")
        
        testStr =
"""
BOOKLET bref
PHBAND NONE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .noBands
        ssDBrec.phWidth = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="No Bands")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="No Bands")
        
        testStr =
"""
BOOKLET bref
PHBAND ALLOVER
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .allOver
        ssDBrec.phWidth = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="All Over")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="All Over")
        
        testStr =
"""
BOOKLET bref
PHBAND ALL-OVER
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phLayout = .allOver
        ssDBrec.phWidth = .allOver
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phLayout.description
        XCTAssert(s1=="All Over")
        s1 = ssDB.recordsCollection[0].phWidth.description
        XCTAssert(s1=="All Over")
        
        print("---------------------SCREEN TESTS----------------------")
        
        testStr =
"""
BOOKLET bref
PHSCREEN: DPI-150
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phScreen = .dpi150
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phScreen.description
        XCTAssert(s1=="150dpi")
        
        testStr =
"""
BOOKLET bref
PHSCREEN: DPI-250
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phScreen = .dpi250
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phScreen.description
        XCTAssert(s1=="250dpi")
        
        testStr =
"""
BOOKLET bref
PHSCREEN: DPI-150-250
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phScreen = .dpi150250
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phScreen.description
        XCTAssert(s1=="150 and 250dpi")
        
        testStr =
"""
BOOKLET bref
PHSCREEN: NOT-RELAVENT
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr, errorExpected: false)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.phScreen = .notRelavent
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].phScreen.description
        XCTAssert(s1=="Not Relavent")
        
        
        
        
    }
}
