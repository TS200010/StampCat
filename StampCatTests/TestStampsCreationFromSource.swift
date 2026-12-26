//
//  TestStampsCreationFromSource.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 13/06/2023.
//

import XCTest
@testable import StampCat

final class TestStampsCreationFromSource: XCTestCase {

    func testSheetCreation() throws {
        let input = """
            SHEET sref
            \(stampTestCommonFields())
            LAYOUT ROWS 1 COLUMNS 1
            VALUE VI 3p
            COLOUR Olive
            BARCODEDATE NOT-RELAVENT
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        let source = try result.requireSingleRecord()
        XCTAssertTrue(source.subSources.isOneByOne())
        let collection = try XCTUnwrap(result.records)
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: collection).records
        XCTAssertEqual(stamps.count, 1)
        let stamp = try XCTUnwrap(stamps.first)
        XCTAssertEqual(stamp.faceValue, source.faceValue)
        XCTAssertEqual(stamp.colour, source.colour)
        XCTAssertEqual(stamp.sourceType, .sheet)
        XCTAssertEqual(stamp.paper, .acp)
        XCTAssertEqual(stamp.phLayout, .noBands)
        XCTAssertEqual(stamp.barCodeDate, .notRelavent)
    }

    func testMultiValuePaneCreation() throws {
        let input = stampTestMultiValuePane(columns: 2, attributes: "PORTRAIT EME", stamps: """
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            PORTRAIT PRE-EME
            VALUESHAPE NORMAL
            END
            STAMP ROW 1 COLUMN 2 VI 5p Sepia
            END
            """)
        let result = try compileStampTestDSL(input, productionValidation: true)
        _ = try result.requireSingleRecord()
        let collection = try XCTUnwrap(result.records)
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: collection).records
        XCTAssertEqual(stamps.count, 2)
        let first = try XCTUnwrap(stamps.first { $0.faceValue == FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi) })
        let second = try XCTUnwrap(stamps.first { $0.faceValue == FaceValue.constructFaceValue(from: "5p", currency: .decimal, denomination: .vi) })
        XCTAssertEqual(first.colour, .colour(.olive))
        XCTAssertEqual(first.portrait, .preEME)
        XCTAssertEqual(first.valueShape, .normal)
        XCTAssertEqual(second.colour, .colour(.sepia))
        XCTAssertEqual(second.portrait, .EME)
        XCTAssertEqual(first.paper, .acp)
        XCTAssertEqual(second.paper, .acp)
    }

    func testSingleValuePanePreservesBarcodeDateOverride() throws {
        // The date can vary even where all stamps have the same face value.
        let input = """
            BOOKLET bref
            \(stampTestCommonFields())
            LAYOUT ROWS 1 COLUMNS 2
            VALUE VI 3p
            COLOUR Olive
            BARCODEDATE 2023-6-15
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            END
            STAMP ROW 1 COLUMN 2 VI 3p Olive
            BARCODEDATE 2023-6-16
            END
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        let source = try result.requireSingleRecord()
        let inherited = StampCatDate.createBarCodeDateFromUInts(day: 15, month: 6, year: 2023)
        let override = StampCatDate.createBarCodeDateFromUInts(day: 16, month: 6, year: 2023)
        XCTAssertEqual(try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 1)).barCodeDate,
                       override, "Production validation must preserve the explicit subsource date")
        let collection = try XCTUnwrap(result.records)
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: collection).records
        XCTAssertTrue(stamps.contains { $0.barCodeDate == inherited })
        XCTAssertTrue(stamps.contains { $0.barCodeDate == override },
                      "Stamp generation must honour an explicit subsource barcode date")
    }

    func testSingleValuePaneImplicitAndExplicitSubSources() throws {
        let input = """
            BOOKLET bref
            \(stampTestCommonFields())
            LAYOUT ROWS 1 COLUMNS 3
            VALUE VI 3p
            COLOUR Olive
            BARCODEDATE 2023-6-15
            ISSUEDATE 2023-6-18
            PORTRAIT EME
            PERFEDGES ALLCUT
            STAMP ROW 1 COLUMN 2 VI 3p Olive
            BARCODEDATE 2023-6-16
            PORTRAIT PRE-EME
            END
            STAMP ROW 1 COLUMN 3 VI 3p Olive
            BARCODEDATE NOT-RELAVENT
            END
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        let source = try result.requireSingleRecord()
        let inherited = StampCatDate.createBarCodeDateFromUInts(day: 15, month: 6, year: 2023)
        let override = StampCatDate.createBarCodeDateFromUInts(day: 16, month: 6, year: 2023)
        let implicit = try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 0))
        XCTAssertEqual(implicit.faceValue, source.faceValue)
        XCTAssertEqual(implicit.colour, source.colour)
        XCTAssertFalse(implicit.barCodeDate.isSet())
        XCTAssertEqual(try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 1)).portrait, .preEME)
        XCTAssertEqual(try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 2)).barCodeDate, .notRelavent)

        let collection = try XCTUnwrap(result.records)
        collection.records[0].catalogueEntry.add(element: "test catalogue")
        collection.records[0].referencesEntry.add(element: "test reference")
        collection.records[0].notes = "test notes"
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: collection).records
        XCTAssertEqual(stamps.count, 3)
        XCTAssertEqual(try XCTUnwrap(stamps.first { $0.barCodeDate == inherited }).portrait, .EME)
        XCTAssertEqual(try XCTUnwrap(stamps.first { $0.barCodeDate == override }).portrait, .preEME)
        XCTAssertEqual(try XCTUnwrap(stamps.first { $0.barCodeDate == .notRelavent }).portrait, .EME)
        for stamp in stamps {
            XCTAssertEqual(stamp.issueDate, source.issueDate)
            XCTAssertEqual(stamp.catalogueEntry.description, "test catalogue")
            XCTAssertEqual(stamp.referenceEntry.description, "test reference")
            XCTAssertEqual(stamp.notes, "test notes")
            XCTAssertTrue(stamp.perfEdgesStyle.isSet())
        }
    }

    func testSheetSubSourceOverride() throws {
        let input = """
            SHEET sref
            \(stampTestCommonFields())
            LAYOUT ROWS 1 COLUMNS 1
            VALUE VI 3p
            COLOUR Olive
            BARCODEDATE 2023-6-15
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            BARCODEDATE 2023-6-16
            END
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        _ = try result.requireSingleRecord()
        let collection = try XCTUnwrap(result.records)
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: collection).records
        XCTAssertEqual(stamps.count, 1)
        XCTAssertEqual(try XCTUnwrap(stamps.first).barCodeDate,
                       StampCatDate.createBarCodeDateFromUInts(day: 16, month: 6, year: 2023))
    }
}
