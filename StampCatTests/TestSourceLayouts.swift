//
//  TestSourceLayouts.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 07/06/2023.
//

import XCTest
@testable import StampCat

final class TestSourceLayouts: XCTestCase {

    func testSubSourceStoreCoordinates() throws {
        for (rows, columns) in [(1, 1), (2, 1), (3, 3)] {
            var layout = SubSourceStore()
            layout.createSourceLayout(rows: rows, columns: columns)
            XCTAssertEqual(layout.rows, rows)
            XCTAssertEqual(layout.columns, columns)
            XCTAssertEqual(layout.isOneByOne(), rows == 1 && columns == 1)

            for row in 1...rows {
                for column in 1...columns {
                    var record = SourceRecord()
                    record.recordKey = "r\(row)c\(column)"
                    record.faceValue = FaceValue.constructFaceValue(
                        from: "\(row * 10 + column)p", currency: .decimal, denomination: .vi)
                    record.colour = .colour(.olive)
                    XCTAssertNil(layout.getSubSource(row: row - 1, column: column - 1))
                    // Insertion takes one-based coordinates; retrieval takes zero-based ones.
                    try layout.addSubSource(subSource: record, row: row, column: column)
                    let stored = try XCTUnwrap(layout.getSubSource(row: row - 1, column: column - 1))
                    XCTAssertEqual(stored.recordKey, record.recordKey)
                    XCTAssertEqual(stored.faceValue, record.faceValue)
                    XCTAssertEqual(stored.colour, record.colour)
                }
            }
            XCTAssertEqual(layout.getSubSourceRecords().count, rows * columns)
        }
    }

    func testIdenticalSubSources() throws {
        var layout = SubSourceStore()
        layout.createSourceLayout(rows: 2, columns: 2)
        var record = SourceRecord()
        record.faceValue = FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi)
        record.colour = .colour(.olive)
        try layout.addIdenticalSubSources(subSource: record)
        XCTAssertEqual(layout.getSubSourceRecords().count, 4)
        for stamp in layout.getSubSourceRecords() {
            XCTAssertEqual(stamp.faceValue, record.faceValue)
            XCTAssertEqual(stamp.colour, record.colour)
        }
    }

    func testDSLSubSourceFields() throws {
        let input = stampTestMultiValuePane(columns: 2, stamps: """
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            PHLAYOUT CB
            PH-WIDTH 4mm
            PHINK PH-A
            VARNISH ALL-OVER
            PORTRAIT PREEME
            VALUESHAPE NORMAL
            END
            STAMP ROW 1 COLUMN 2 VI 5p Sepia
            END
            """)
        // Isolated grammar exercise, not a claim that ACP accepts banded phosphor.
        let record = try compileStampTestDSL(input).requireSingleRecord()
        XCTAssertEqual(record.sourceType, .multiValueBookletPane)
        XCTAssertEqual(record.subSources.rows, 1)
        XCTAssertEqual(record.subSources.columns, 2)
        let first = try XCTUnwrap(record.subSources.getSubSource(row: 0, column: 0))
        let second = try XCTUnwrap(record.subSources.getSubSource(row: 0, column: 1))
        XCTAssertEqual(first.faceValue, FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi))
        XCTAssertEqual(first.colour, .colour(.olive))
        XCTAssertEqual(first.phLayout, .cb)
        XCTAssertEqual(first.phWidth, .width4mm)
        XCTAssertEqual(first.phInk, .typeA)
        XCTAssertEqual(first.varnish, .allOver)
        XCTAssertEqual(first.portrait, .preEME)
        XCTAssertEqual(first.valueShape, .normal)
        XCTAssertEqual(second.faceValue, FaceValue.constructFaceValue(from: "5p", currency: .decimal, denomination: .vi))
        XCTAssertEqual(second.colour, .colour(.sepia))
        XCTAssertEqual(second.phWidth, .unset)
    }
}
