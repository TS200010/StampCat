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
            try layout.createSourceLayout(rows: rows, columns: columns)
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
                    // Both insertion and retrieval use zero-based coordinates.
                    try layout.addSubSource(subSource: record, row: row - 1, column: column - 1)
                    let stored = try XCTUnwrap(layout.getSubSource(row: row - 1, column: column - 1))
                    XCTAssertEqual(stored.recordKey, record.recordKey)
                    XCTAssertEqual(stored.faceValue, record.faceValue)
                    XCTAssertEqual(stored.colour, record.colour)
                }
            }
            XCTAssertEqual(layout.getSubSourceRecords().count, rows * columns)
        }
    }

    func testUnsetAndOneByOneInitialization() throws {
        var layout = SourceRecord().subSources
        XCTAssertFalse(layout.isSet())
        XCTAssertEqual(layout.rows, 0)
        XCTAssertEqual(layout.columns, 0)
        XCTAssertNil(layout.getSubSource(row: 0, column: 0))
        XCTAssertTrue(layout.getSubSourceRecords().isEmpty)

        try layout.createSourceLayout(rows: 1, columns: 1)
        XCTAssertTrue(layout.isSet())
        XCTAssertTrue(layout.isOneByOne())
        XCTAssertNil(layout.getSubSource(row: 0, column: 0))
        let placeholder = try XCTUnwrap(layout.getSubSourceRecords().first)
        XCTAssertFalse(placeholder.subSources.isSet())

        var record = SourceRecord()
        record.recordKey = "explicit"
        try layout.addSubSource(subSource: record, row: 0, column: 0)
        let stored = try XCTUnwrap(layout.getSubSource(row: 0, column: 0))
        XCTAssertEqual(stored.recordKey, record.recordKey)
        XCTAssertFalse(stored.subSources.isSet())
    }

    func testInvalidLayoutAndCoordinates() throws {
        var layout = SubSourceStore()
        let record = SourceRecord()
        XCTAssertThrowsError(try layout.createSourceLayout(rows: 0, columns: 1))
        XCTAssertThrowsError(try layout.createSourceLayout(rows: 1, columns: -1))
        XCTAssertFalse(layout.isSet())
        XCTAssertThrowsError(try layout.addSubSource(subSource: record, row: 0, column: 0))

        try layout.createSourceLayout(rows: 2, columns: 3)
        for (row, column) in [(-1, 0), (0, -1), (2, 0), (0, 3)] {
            XCTAssertNil(layout.getSubSource(row: row, column: column))
            XCTAssertThrowsError(try layout.addSubSource(subSource: record, row: row, column: column))
        }
        try layout.addSubSource(subSource: record, row: 1, column: 2)
        XCTAssertNotNil(layout.getSubSource(row: 1, column: 2))
    }

    func testSheetDefaultsToOneLogicalPosition() throws {
        for layout in ["", "LAYOUT ROWS 1 COLUMNS 1"] {
            let input = """
                SHEET sref
                \(stampTestCommonFields())
                VALUE VI 3p
                COLOUR Olive
                \(layout)
                END-OF-ENTRY
                END-OF-STAMPS
                """
            let source = try compileStampTestDSL(input, productionValidation: true).requireSingleRecord()
            XCTAssertTrue(source.subSources.isOneByOne())
            let stamp = try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 0))
            XCTAssertEqual(stamp.faceValue, source.faceValue)
            XCTAssertEqual(stamp.colour, source.colour)
        }
    }

    func testImplicitSheetLayoutPreservesStampOverride() throws {
        let input = """
            SHEET sref
            \(stampTestCommonFields())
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
        let source = try result.requireSingleRecord()
        XCTAssertTrue(source.subSources.isOneByOne())
        let stamp = try XCTUnwrap(source.subSources.getSubSource(row: 0, column: 0))
        let commonDate = StampCatDate.createBarCodeDateFromUInts(day: 15, month: 6, year: 2023)
        let overrideDate = StampCatDate.createBarCodeDateFromUInts(day: 16, month: 6, year: 2023)
        XCTAssertEqual(source.barCodeDate, commonDate)
        XCTAssertEqual(stamp.barCodeDate, overrideDate)
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: try XCTUnwrap(result.records)).records
        XCTAssertEqual(stamps.count, 1)
        XCTAssertEqual(try XCTUnwrap(stamps.first).barCodeDate, overrideDate)
    }

    func testSheetRejectsExplicitNonOneByOneLayout() throws {
        for layout in ["LAYOUT ROWS 1 COLUMNS 2", "LAYOUT ROWS 2 COLUMNS 1"] {
            let input = """
                SHEET sref
                \(stampTestCommonFields())
                VALUE VI 3p
                COLOUR Olive
                \(layout)
                END-OF-ENTRY
                END-OF-STAMPS
                """
            let result = try compileStampTestDSL(input, productionValidation: true)
            XCTAssertTrue(result.rejected, layout)
            XCTAssertTrue(result.diagnosticText.contains("Stamp Layout must be 1x1 for sheets"), result.diagnosticText)
            XCTAssertTrue(result.records?.records.isEmpty ?? true)
        }
    }

    func testImplicitSheetLayoutRejectsOutOfRangeStamp() throws {
        let input = """
            SHEET sref
            \(stampTestCommonFields())
            VALUE VI 3p
            COLOUR Olive
            STAMP ROW 1 COLUMN 2 VI 3p Olive
            END
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        XCTAssertTrue(result.rejected)
        XCTAssertTrue(result.diagnosticText.contains("STAMP row or column is outside the source layout"), result.diagnosticText)
        XCTAssertTrue(result.records?.records.isEmpty ?? true)
    }

    func testMissingLayoutRecovery() throws {
        for keyword in ["BOOKLET", "COIL"] {
            let input = """
                \(keyword) bref
                \(stampTestCommonFields())
                VALUE VI 3p
                COLOUR Olive
                END-OF-ENTRY
                END-OF-STAMPS
                """
            let result = try compileStampTestDSL(input, productionValidation: true)
            XCTAssertTrue(result.rejected, keyword)
            XCTAssertTrue(result.diagnosticText.contains("Stamp Layout must be specified"), result.diagnosticText)
            XCTAssertTrue(result.records?.records.isEmpty ?? true)
        }
    }

    func testInvalidEntryReportsAllMissingPositionsAndAllowsNextSource() throws {
        let input = """
            MVBOOKLET incomplete
            \(stampTestCommonFields())
            PANEID Pane123
            LAYOUT ROWS 2 COLUMNS 2
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            END
            STAMP ROW 2 COLUMN 2 VI 5p Sepia
            END
            END-OF-ENTRY
            BOOKLET valid
            \(stampTestCommonFields())
            VALUE VI 3p
            COLOUR Olive
            LAYOUT ROWS 1 COLUMNS 2
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        XCTAssertTrue(result.rejected)
        XCTAssertTrue(result.diagnosticText.contains("incomplete - Missing STAMP at ROW 1 COLUMN 2"), result.diagnosticText)
        XCTAssertTrue(result.diagnosticText.contains("incomplete - Missing STAMP at ROW 2 COLUMN 1"), result.diagnosticText)
        let records = try XCTUnwrap(result.records, result.diagnosticText)
        XCTAssertEqual(records.records.map(\.recordKey), ["valid"])
    }

    func testSharedPaneInheritsUnsetLayout() throws {
        // Two fully described panes, each reused by two abbreviated sources.
        // Synthetic data mirrors the DB20 inheritance pattern.
        let input = """
            BOOKLET original
            \(stampTestCommonFields())
            PANEID SharedPane
            VALUE VI 3p
            COLOUR Olive
            LAYOUT ROWS 2 COLUMNS 5
            PERFEDGES LEFT TORN RIGHT TORN TOP TORN BOTTOM TORN
            STAMP ROW 2 COLUMN 5 VI 3p Olive
            BARCODEDATE 2023-6-16
            END
            END-OF-ENTRY

            BOOKLET originalvar
            \(stampTestCommonFields())
            PANEID VariantPane
            VALUE VI 3p
            COLOUR Olive
            LAYOUT ROWS 2 COLUMNS 5
            PERFEDGES LEFT TORN RIGHT CUT TOP CUT BOTTOM CUT
            STAMP ROW 2 COLUMN 5 VI 3p Olive
            BARCODEDATE 2023-6-17
            END
            END-OF-ENTRY

            BOOKLET reissue
            PANEID SharedPane
            END-OF-ENTRY

            BOOKLET reissuevar
            PANEID VariantPane
            END-OF-ENTRY

            BOOKLET later
            PANEID SharedPane
            END-OF-ENTRY

            BOOKLET latervar
            PANEID VariantPane
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        XCTAssertFalse(result.rejected, result.diagnosticText)
        let records = try XCTUnwrap(result.records, result.diagnosticText).records
        XCTAssertEqual(records.count, 6)

        let groups = [
            (paneID: "SharedPane", keys: ["original", "reissue", "later"],
             edges: PerfEdgesStyle(left: .torn, right: .torn, top: .torn, bottom: .torn),
             barcodeDate: StampCatDate.createBarCodeDateFromUInts(day: 16, month: 6, year: 2023)),
            (paneID: "VariantPane", keys: ["originalvar", "reissuevar", "latervar"],
             edges: PerfEdgesStyle(left: .torn, right: .cut, top: .cut, bottom: .cut),
             barcodeDate: StampCatDate.createBarCodeDateFromUInts(day: 17, month: 6, year: 2023))
        ]
        let expectedValue = FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi)
        for group in groups {
            let original = try XCTUnwrap(records.first { $0.recordKey == group.keys[0] })
            for key in group.keys {
                let record = try XCTUnwrap(records.first { $0.recordKey == key }, key)
                XCTAssertEqual(record.paneID, group.paneID, key)
                XCTAssertEqual(record.subSources.rows, 2, key)
                XCTAssertEqual(record.subSources.columns, 5, key)
                XCTAssertEqual(record.faceValue, expectedValue, key)
                XCTAssertEqual(record.colour, .colour(.olive), key)
                XCTAssertEqual(record.perfEdgesStyle, group.edges, key)
                XCTAssertEqual(record.subSources, original.subSources, key)
                let stamp = try XCTUnwrap(record.subSources.getSubSource(row: 1, column: 4), key)
                XCTAssertEqual(stamp.barCodeDate, group.barcodeDate, key)
            }
        }
    }

    func testUnsetPaneIDDoesNotInheritLayout() throws {
        let input = """
            BOOKLET original
            \(stampTestCommonFields())
            VALUE VI 3p
            COLOUR Olive
            LAYOUT ROWS 2 COLUMNS 5
            END-OF-ENTRY

            BOOKLET unrelated
            \(stampTestCommonFields())
            VALUE VI 3p
            COLOUR Olive
            END-OF-ENTRY
            END-OF-STAMPS
            """
        let result = try compileStampTestDSL(input, productionValidation: true)
        XCTAssertTrue(result.rejected)
        XCTAssertTrue(result.diagnosticText.contains("unrelated - Stamp Layout must be specified"),
                      result.diagnosticText)
    }

    func testInvalidDSLCoordinates() throws {
        for (row, column) in [(0, 1), (1, 0), (2, 1), (1, 3)] {
            let input = stampTestMultiValuePane(columns: 2, stamps: """
                STAMP ROW \(row) COLUMN \(column) VI 3p Olive
                END
                """)
            let result = try compileStampTestDSL(input)
            XCTAssertTrue(result.rejected, "Invalid coordinates: \(row), \(column)")
        }
    }

    func testIdenticalSubSources() throws {
        var layout = SubSourceStore()
        try layout.createSourceLayout(rows: 2, columns: 2)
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
        XCTAssertEqual(first.phInk, .violetFaint)
        XCTAssertEqual(first.varnish, .allOver)
        XCTAssertEqual(first.portrait, .preEME)
        XCTAssertEqual(first.valueShape, .normal)
        XCTAssertEqual(second.faceValue, FaceValue.constructFaceValue(from: "5p", currency: .decimal, denomination: .vi))
        XCTAssertEqual(second.colour, .colour(.sepia))
        XCTAssertEqual(second.phWidth, .unset)
    }
}

extension TestSourceLayouts {
    func testExpandUsesClickedSourceKeyAcrossSorting() throws {
        var source = SourceRecord(sourceType: .bookletPane)
        source.recordKey = "clicked"
        try source.subSources.createSourceLayout(rows: 1, columns: 2)
        var other = SourceRecord(sourceType: .bookletPane)
        other.recordKey = "selected"
        let records = SourceRecordsCollection(records: [other, source])
        XCTAssertNil(SubSourceWindow(records: records, row: -1))
        XCTAssertNil(SubSourceWindow(records: records, row: records.count))
        XCTAssertNil(SubSourceWindow(records: records, row: 0))
        let request = try XCTUnwrap(SubSourceWindow(records: records, row: 1))
        XCTAssertEqual(request.sourceKey, "clicked")
        records.records.reverse()
        XCTAssertEqual(request, SubSourceWindow(records: records, row: 0))
        records.records.removeAll()
        XCTAssertNil(records.findItem(key: request.sourceKey))
    }

    func testSubSourceWindowsHaveIndependentRowsAndFields() throws {
        var layout = SubSourceStore()
        XCTAssertNil(SubSourceHolder(layout: layout))
        try layout.createSourceLayout(rows: 1, columns: 2)
        var child = SourceRecord()
        child.colour = .colour(.olive)
        try layout.addSubSource(subSource: child, row: 0, column: 0)
        child.colour = .colour(.sepia)
        try layout.addSubSource(subSource: child, row: 0, column: 1)
        let first = try XCTUnwrap(SubSourceHolder(layout: layout))
        let second = try XCTUnwrap(SubSourceHolder(layout: layout))
        XCTAssertFalse(first.fieldsSelectionData === second.fieldsSelectionData)
        first.recordsCollection.records.reverse()
        XCTAssertEqual(first.recordsCollection[0].colour, .colour(.sepia))
        XCTAssertEqual(second.recordsCollection[0].colour, .colour(.olive))
        XCTAssertEqual(layout.getSubSource(row: 0, column: 0)?.colour, .colour(.olive))
    }
}

final class GridSelectionTests: XCTestCase {
    func testSelectionAndScrollTargetFollowSourceAcrossSorts() throws {
        var a = SourceRecord(sourceType: .sheet)
        a.recordKey = "A"
        var b = SourceRecord(sourceType: .sheet)
        b.recordKey = "B"
        let records = SourceRecordsCollection(records: [b, a])
        let selection = UIState().sourceSelection
        let columns = RowColState()
        let fields = FieldsSelectionData(highlightColour: .blue, selectedFieldsDefault: [.recordKey])
        let detail = records.gridRowIDs[1]
        selection.selected = detail
        for ascending in [true, false] {
            columns.colWasSelected(col: 0)
            columns.setSort(col: 0, ascending: ascending)
            records.sort(fieldsSelectionData: fields, cols: columns.getSortingCols())
            let target = try XCTUnwrap(selection.reconcile(with: records.gridRowIDs))
            let row = try XCTUnwrap(selection.selected?.index(in: records))
            XCTAssertEqual(row, ascending ? 0 : 1)
            XCTAssertEqual(records[row].recordKey, "A")
            XCTAssertEqual(detail.index(in: records), row)
            XCTAssertEqual(target, records.gridRowIDs[row])
        }
        records.records.removeLast()
        XCTAssertNil(selection.reconcile(with: records.gridRowIDs))
        XCTAssertNil(selection.selected)
        XCTAssertNil(detail.index(in: records))
    }

    func testStampSelectionIsScopedToCollection() {
        var a = StampRecord()
        a.recordKey = "S1"
        var b = StampRecord()
        b.recordKey = "S2"
        let stamps = StampRecordsCollection(stamps: [a, b])
        let selection = UIState().stampSelection
        selection.selected = stamps.gridRowIDs[1]
        stamps.records.removeFirst()
        XCTAssertEqual(selection.reconcile(with: stamps.gridRowIDs)?.index(in: stamps), 0)
        let replacement = StampRecordsCollection(stamps: [b])
        XCTAssertNil(selection.selected?.index(in: replacement))
        XCTAssertNil(selection.reconcile(with: replacement.gridRowIDs))
        XCTAssertNil(selection.selected)
        selection.selected = replacement.gridRowIDs[0]
        replacement.records.removeAll()
        XCTAssertNil(selection.reconcile(with: replacement.gridRowIDs))
        XCTAssertNil(selection.selected)
    }

    func testSubSourceSelectionUsesOriginalCoordinate() throws {
        var layout = SubSourceStore()
        try layout.createSourceLayout(rows: 1, columns: 2)
        var child = SourceRecord()
        child.colour = .colour(.olive)
        try layout.addIdenticalSubSources(subSource: child)
        let holder = try XCTUnwrap(SubSourceHolder(layout: layout))
        let records = holder.recordsCollection
        XCTAssertEqual(Set(records.gridRowIDs).count, 2)
        holder.selection.selected = records.gridRowIDs[0]
        records.records.reverse()
        XCTAssertEqual(holder.selection.selected?.index(in: records), 1)
        XCTAssertEqual(layout.getSubSource(row: 0, column: 0)?.recordKey, gUnset)
    }
}
