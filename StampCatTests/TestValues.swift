//
//  TestValues.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 14/04/2023.
//

import XCTest

@testable import StampCat

final class TestValues: XCTestCase {
    
    func testValues() throws ->Void {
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
        

        testStr =

"""
DEFAULTS
            PRINTER: QUESTA
            PRINTMETHOD: EMBOSSED
            PAPER: OFNP
        END-OF-ENTRY

"""
    // MARK: LSD
        print("-------------------------START OF VALUES (LSD) TESTS---------------------------")
        
        testStr =
"""
BOOKLET bref
CURRENCY LSD
VALUE VI £1
END-OF-ENTRY
END-OF-STAMPS
"""

        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .lsd
        var s: String = "£1"
        ssDBrec.faceValue = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="£1")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="£1")
        // CompactCodable Tests
        var ccv = ssDBrec.faceValue.compactCodedValue
        var fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
   // FIXME: Need to add COmpact Coded Tests here and everywhere ...Violet+BlueFlour(D)
//        let siDB = StampStore()
//        siDB.createStampItems(fromSourceModel: ssDB)
//        let ccv1 = siDB.recordsCollection[0].getCompactCodedRepresentation(form: .full)
//        print( String( format: "%llX", ccv1) )
        
        testStr =
"""
BOOKLET bref
CURRENCY LSD
VALUE VI 1/-
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .lsd
        s = "1/-"
        ssDBrec.faceValue = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="1/-")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="1/-")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY LSD
VALUE VI 10/-
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .lsd
        s = "10/-"
        ssDBrec.faceValue = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="10/-")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY LSD
VALUE VI 1/9
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .lsd
        s = "1/9"
        ssDBrec.faceValue = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="1/9")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY LSD
VALUE VI 6d
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .lsd
        s = "6d"
        ssDBrec.faceValue = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="6d")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY LSD
VALUE VI 1/2d
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .lsd
        s = "1/2d"
        ssDBrec.faceValue = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="½d")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        // MARK: DECIMAL
        print("-------------------------START OF VALUES (Decimal) TESTS---------------------------")
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI £1
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "£1"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="£1")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="£1")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI £10
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "£10"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="£10")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="£10")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI £1.05
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "£1.05"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="£1.05")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="£1.05")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI 12p
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "12p"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="12p")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI £3.82
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "£3.82"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="£3.82")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI 1/2p
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "1/2p"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="½p")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI 1 1/2p
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "1 1/2p"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="1½p")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI 1p
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "1p"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="1p")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE VI 1 1/2p
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .vi
        ssDBrec.currency = .decimal
        s = "1 1/2p"
        ssDBrec.faceValue = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(ssDBrec.faceValue.description=="1½p")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
  
  // MARK: NVI
        print("-------------------------START OF VALUES (NVI) TESTS---------------------------")
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE NVI FIRST
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .nvi
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.nviValue(.first)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="First")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="First")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE NVI SECOND
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .nvi
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.nviValue(.second)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Second")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Second")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE NVI FIRSTLARGE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .nvi
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.nviValue(.firstLarge)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="First Large")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="First Large")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        let s2 = fv.description
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE NVI FIRST-LARGE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .nvi
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.nviValue(.firstLarge)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="First Large")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="First Large")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE NVI SECONDLARGE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .nvi
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.nviValue(.secondLarge)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Second Large")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Second Large")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE NVI SECOND-LARGE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .nvi
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.nviValue(.secondLarge)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Second Large")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Second Large")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        // MARK: SI
        print("-------------------------START OF VALUES (SI) TESTS---------------------------")
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI EUROPE
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.europe)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Europe")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Europe")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI EUROPE20G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.europe20g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Europe 20g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Europe 20g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI EUROPE-20G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.europe20g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Europe 20g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI EUROPE40G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.europe40g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Europe 40g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Europe 40g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI EUROPE-40G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.europe40g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Europe 40g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Europe 40g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI POSTCARD
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.postcard)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Postcard")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Postcard")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLDWIDE20G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide20g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 20g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 20g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLDWIDE-20G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide20g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 20g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 20g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLD20G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide20g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 20g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 20g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLD-20G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide20g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 20g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 20g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLDWIDE40G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide40g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 40g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 40g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLDWIDE-40G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide40g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 40g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 40g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLD40G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide40g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 40g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 40g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI WORLD-40G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.worldwide40g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="World 40g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="World 40g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIALDELIVERY100G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery100g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 100g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 100g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIALDELIVERY-100G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery100g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 100g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 100g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIAL100G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery100g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 100g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 100g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIAL-100G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery100g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 100g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 100g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIALDELIVERY500G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery500g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 500g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 500g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIALDELIVERY-500G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery500g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 500g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 500g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIAL500G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery500g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 500g")
        s1 = ssDB.recordsCollection[0].faceValue.description
        XCTAssert(s1=="Special 500g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        testStr =
"""
BOOKLET bref
CURRENCY DECIMAL
VALUE SI SPECIAL-500G
END-OF-ENTRY
END-OF-STAMPS
"""
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.denomination = .si
        ssDBrec.currency = .decimal
        ssDBrec.faceValue = FaceValue.siValue(.specialDelivery500g)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBrec.faceValue.description=="Special 500g")
        // CompactCodable Tests
        ccv = ssDBrec.faceValue.compactCodedValue
        fv = FaceValue.reCreateFromCompactCode(val: ccv)
        XCTAssert( fv.description == s1)
        
        // MARK: EQUATABLE
        print("-------------------------START OF EQUATABLE TESTS---------------------------")

        s = "£1"
        let lsd1 = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        let lsd1a = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        XCTAssert(lsd1 == lsd1)
        XCTAssert(lsd1 == lsd1a)
        
        s = "£1/0/0"
        let lsd2 = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        XCTAssert(lsd2 == lsd1)
        
        s = "£10/0/0"
        let lsd3 = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        XCTAssert(lsd3 != lsd1)
        
        s = "7/-"
        let lsd4 = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        let lsd4a = FaceValue.viValue( .lsd( lsdValue(s: s) ) )
        XCTAssert(lsd4 == lsd4a)
        XCTAssert(lsd4 != lsd1)
        
        // This is not implemented as there are no Machin stamps with face values like this
//        s = "6 1/2d"
//        let lsd5 = try FaceValue(value: .viValue( .lsd( lsdValue(s: s) ) ) )
//        let lsd5a = try FaceValue(value: .viValue( .lsd( lsdValue(s: s) ) ) )
//        XCTAssert(lsd5 == lsd5a)
//        XCTAssert(lsd4 != lsd1)
        
        s = "£1"
        let dec1 = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        let dec1a = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        XCTAssert(dec1 == dec1a)
        XCTAssert(dec1 != lsd1a)
        
        s = "50p"
        let dec2 = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        let dec2a = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        XCTAssert(dec2 == dec2a)
        XCTAssert(dec1 != dec2)
        
        s = "1 1/2p"
        let dec3 = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        let dec3a = FaceValue.viValue( .decimal( decimalValue(s: s) ) )
        XCTAssert(dec3 == dec3a)
        XCTAssert(dec2 != dec3)
        
        let nvi1 = FaceValue.nviValue(.first)
        let nvi1a = FaceValue.nviValue(.first)
        XCTAssert(nvi1 == nvi1a)
        
        let nvi2 = FaceValue.nviValue(.second)
        let nvi2a = FaceValue.nviValue(.second)
        XCTAssert(nvi2 == nvi2a)
        XCTAssert(nvi2 != nvi1)
        XCTAssert(nvi2 != lsd1)
        XCTAssert(nvi2 != dec1)
        
        let si1 = FaceValue.siValue(.specialDelivery500g)
        let si1a = FaceValue.siValue(.specialDelivery500g)
        XCTAssert(si1 == si1a)
        
        let si2 = FaceValue.siValue(.worldwide20g)
        let si2a = FaceValue.siValue(.worldwide20g)
        XCTAssert(si2 == si2a)
        XCTAssert(si2 != si1a)
        XCTAssert(si2 != nvi1)
        XCTAssert(si2 != lsd1)
        XCTAssert(si2 != dec1)
    }
}
