//
//  TestBarCodeDate.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 26/06/2024.
//

import XCTest
@testable import StampCat

final class TestBarCodeDate: XCTestCase {

    private let june15 = StampCatDate.createBarCodeDateFromUInts(day: 15, month: 6, year: 2023)
    private let june16 = StampCatDate.createBarCodeDateFromUInts(day: 16, month: 6, year: 2023)

    func testBarcodeDateStates() {
        var date = StampCatDate()
        XCTAssertFalse(date.isSet())
        XCTAssertFalse(StampCatDate.unset("").isSet())
        XCTAssertEqual(date.description, "Unset")

        date.setBarCodeDateFromString(from: "2023-6-15")
        XCTAssertEqual(date, june15)
        XCTAssertTrue(date.isSet())
        XCTAssertEqual(date.description, "2023-6-15")

        for input in ["NOT-RELAVENT", "NOTRELAVENT", "Not Relavent"] {
            date.setBarCodeDateFromString(from: input)
            XCTAssertEqual(date, .notRelavent, input)
            XCTAssertTrue(date.isSet(), input)
            XCTAssertEqual(date.description, "Not Relavent", input)
        }
        XCTAssertNotEqual(date, StampCatDate())

        for input in ["Unset", ""] {
            date.setBarCodeDateFromString(from: input)
            XCTAssertFalse(date.isSet(), input)
        }
    }

    func testBarcodeDateDSL() throws {
        for keyword in ["BARCODEDATE", "BARCODE-DATE"] {
            let cases: [(String, StampCatDate)] = [
                ("2023-6-15", june15), ("NOT-RELAVENT", .notRelavent),
                ("NOTRELAVENT", .notRelavent)
            ]
            for (value, expected) in cases {
                let input = "\(keyword) \(value)"
                let record = try compileStampTestDSL(stampAttributeTestDSL(input)).requireSingleRecord()
                XCTAssertEqual(record.barCodeDate, expected, input)
            }
        }
        let record = try compileStampTestDSL(stampAttributeTestDSL("COLOUR Olive")).requireSingleRecord()
        XCTAssertFalse(record.barCodeDate.isSet())
    }

    func testBarcodeDateInheritanceAndOverride() throws {
        let input = stampTestMultiValuePane(columns: 3, attributes: "BARCODEDATE 2023-6-15", stamps: """
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            END
            STAMP ROW 1 COLUMN 2 VI 5p Sepia
            BARCODE-DATE 2023-6-16
            END
            STAMP ROW 1 COLUMN 3 VI 8p Olive
            BARCODEDATE NOTRELAVENT
            END
            """)
        let result = try compileStampTestDSL(input, productionValidation: true)
        let source = try result.requireSingleRecord()
        XCTAssertEqual(source.barCodeDate, june15)
        XCTAssertFalse(try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 0)).barCodeDate.isSet())
        XCTAssertEqual(try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 1)).barCodeDate, june16)
        XCTAssertEqual(try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 2)).barCodeDate, .notRelavent)

        let collection = try XCTUnwrap(result.records)
        var creator = StampItemCreator()
        let derived = creator.createStampsFromSources(sourceRecordsCollection: collection).records
        XCTAssertEqual(derived.count, 3)
        let expected: [(String, StampCatDate)] = [
            ("3p", june15), ("5p", june16), ("8p", .notRelavent)
        ]
        for (value, date) in expected {
            let faceValue = FaceValue.constructFaceValue(from: value, currency: .decimal, denomination: .vi)
            let stamp = try XCTUnwrap(derived.first { $0.faceValue == faceValue }, value)
            XCTAssertEqual(stamp.barCodeDate, date, value)
        }
    }

    func testBarcodeDateMerge() {
        // copyUnsetFields currently also reports unimplemented source-layout
        // merging. This test focuses on barcode date, and consumes that alert.
        defer { _ = StampCatApp.gGlobalAlert.consumeErrorAlert() }
        var destination = SourceRecord(sourceType: .sheet)
        var incoming = SourceRecord(sourceType: .sheet)
        destination.recordKey = "base"
        incoming.recordKey = "incoming"
        incoming.barCodeDate = june15

        destination.copyUnsetFields(from: incoming)
        XCTAssertEqual(destination.barCodeDate, june15)

        incoming.barCodeDate = june16
        destination.copyUnsetFields(from: incoming)
        XCTAssertEqual(destination.barCodeDate, june15)

        destination.barCodeDate = .notRelavent
        destination.copyUnsetFields(from: incoming)
        XCTAssertEqual(destination.barCodeDate, .notRelavent)

        destination.barCodeDate = .unset("")
        destination.copyUnsetFields(from: incoming)
        XCTAssertEqual(destination.barCodeDate, june16)

        destination.barCodeDate = StampCatDate()
        incoming.barCodeDate = .notRelavent
        destination.copyUnsetFields(from: incoming)
        XCTAssertEqual(destination.barCodeDate, .notRelavent)
    }
}
