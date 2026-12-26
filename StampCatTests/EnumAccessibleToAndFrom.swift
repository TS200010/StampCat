//
//  EnumAccessibleToAndFrom.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 21/06/2024.
//

import XCTest

final class EnumAccessibleToAndFrom: XCTestCase {

    func testEnumAccessibleToAndFrom() throws {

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
        
        print("-------------------------START OF ENUMACCESSIBLETOANDFROM TESTS---------------------------")
        
        
        testStr =
    """
    BOOKLET bref
    BACKPRINT LETTER-D
    MBPCCAT Cat234
    COLOUR Flame
    COUNTRY GB
    CURRENCY DECIMAL
    VALUE VI £3
    DOP UP
    ELLIPTICALPERFTYPE SAUSAGE
    FONT GARAMOND
    GUM GA
    HEADTYPE TYPEA1
    ISSUE-DATE 1992-12-1
    NOTES Notes with a space
    PANEID Id 34
    PAPER ACP
    PERF P15x14
    PERFEDGES LEFT CUT RIGHT IMPERF TOP TORN BOTTOM IMPERF
    PHLAYOUT PB1L
    PHINK B1
    PHSCREEN DPI-150
    PHWIDTH 8mm
    PORTRAIT EME
    PRINTER QUESTA
    PRINTING-METHOD LITHO
    DGREF Ref1 ref2(90)
    REGIONAL-SYMBOL-TYPE TYPE-1
    SCREENED-VALUE SCREENED
    SECURITY-CODES YES
    SIZE SZ20x24
    NAME Name to end of line
    VALUE-POSITION HIGH LEFT
    VALUE-SHAPE THICK
    VARNISH ALLOVER
    WITHDRAWAL-DATE 1998-4-5
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(!(ssDB.recordsCollection == ssDBref.recordsCollection))
        ssDBref.recordsCollection[0].copyUnsetFields( from: ssDB[0] as! SourceRecord )
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        XCTAssert(ssDBref.recordsCollection[0].backPrint.description == "Letter D")
        XCTAssert(ssDBref.recordsCollection[0].catalogueEntry.description == "Cat234")
        XCTAssert(ssDBref.recordsCollection[0].colour.description == "Flame")
        XCTAssert(ssDBref.recordsCollection[0].country.description == "Great Britain")
        XCTAssert(ssDBref.recordsCollection[0].currency.description == "£p")
        XCTAssert(ssDBref.recordsCollection[0].denomination.description == "Value Indicated")
        XCTAssert(ssDBref.recordsCollection[0].dop.description == "Up")
        XCTAssert(ssDBref.recordsCollection[0].ellipticalPerfType.description == "Sausage")
        XCTAssert(ssDBref.recordsCollection[0].faceValue.description == "£3")
        XCTAssert(ssDBref.recordsCollection[0].font.description == "Garamond")
        XCTAssert(ssDBref.recordsCollection[0].gum.description == "Gum Arabic")
        XCTAssert(ssDBref.recordsCollection[0].headType.description == "Type A1")
        XCTAssert(ssDBref.recordsCollection[0].issueDate.description == "1992-12-1")
        XCTAssert(ssDBref.recordsCollection[0].notes.description == "Notes with a space")
        XCTAssert(ssDBref.recordsCollection[0].paneID.description == "Id 34")
        XCTAssert(ssDBref.recordsCollection[0].paper.description == "Advanced Coated Paper")
        XCTAssert(ssDBref.recordsCollection[0].perforation.description == "15x14")
        XCTAssert(ssDBref.recordsCollection[0].perfEdgesStyle.description == "Cut Imperf Torn Imperf")
        XCTAssert(ssDBref.recordsCollection[0].phLayout.description == "1 Left")
        XCTAssert(ssDBref.recordsCollection[0].phScreen.description == "150dpi")
        XCTAssert(ssDBref.recordsCollection[0].phWidth.description == "8mm")
        XCTAssert(ssDBref.recordsCollection[0].portrait.description == "EME")
        XCTAssert(ssDBref.recordsCollection[0].printer.description == "Questa")
        XCTAssert(ssDBref.recordsCollection[0].printingMethod.description == "Lithography")
        XCTAssert(ssDBref.recordsCollection[0].referencesEntry.description == "Ref1 ref2(90)")
        XCTAssert(ssDBref.recordsCollection[0].regionalSymbolType.description == "Type 1")
        XCTAssert(ssDBref.recordsCollection[0].screenedValue.description == "Screened")
        XCTAssert(ssDBref.recordsCollection[0].securityCode.description == "Security Codes Present")
        XCTAssert(ssDBref.recordsCollection[0].size.description == "20x24mm")
        XCTAssert(ssDBref.recordsCollection[0].sourceFileName.description == "")
        XCTAssert(ssDBref.recordsCollection[0].sourceName.description == "Name to end of line")
        XCTAssert(ssDBref.recordsCollection[0].sourceType.description == "Booklet Pane")
        XCTAssertFalse(ssDBref.recordsCollection[0].subSources.isSet())
        XCTAssertEqual(ssDBref.recordsCollection[0].subSources.description, gUnset)
        XCTAssert(ssDBref.recordsCollection[0].stampsCreated.description == "")
        XCTAssert(ssDBref.recordsCollection[0].valuePositionVertical.description == "High")
        XCTAssert(ssDBref.recordsCollection[0].valuePositionHorizontal.description == "Left")
        XCTAssert(ssDBref.recordsCollection[0].valueShape.description == "Thick")
        XCTAssert(ssDBref.recordsCollection[0].varnish.description == "All Over Varnish")
        XCTAssert(ssDBref.recordsCollection[0].withdrawalDate.description == "1998-4-5")
        
    }
}
