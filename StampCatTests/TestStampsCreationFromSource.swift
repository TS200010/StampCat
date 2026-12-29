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
        XCTAssertEqual(stamp.possibleSourceTypes(in: collection), [.sheet])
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

    func testCompilerRejectsMissingMultiValuePanePosition() throws {
        // #62: the compiler must reject the incomplete source before stamp generation.
        let input = stampTestMultiValuePane(columns: 2, attributes: "PANEID Pane123", stamps: """
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            END
            """)
        let result = try compileStampTestDSL(input, productionValidation: true)
        XCTAssertTrue(result.rejected, "Compiler accepted an incomplete multi-value pane")
        XCTAssertTrue(result.diagnosticText.localizedCaseInsensitiveContains("Missing STAMP at ROW 1 COLUMN 2"),
                      "Expected a diagnostic for the missing second position. \(result.diagnosticText)")
        XCTAssertTrue(result.records?.records.isEmpty ?? true,
                      "The incomplete pane must not enter the source collection")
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

// MARK: - #83 Master stamp identity and bidirectional source links

extension TestStampsCreationFromSource {
    func testSecondSourceLinksToExistingMasterKey() throws {
        var first = SourceRecord(sourceType: .sheet)
        first.recordKey = "A"
        first.faceValue = FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi)
        first.colour = .colour(.olive)
        try first.subSources.createSourceLayout(rows: 1, columns: 1)
        var second = first
        second.recordKey = "B"
        let sources = SourceRecordsCollection(records: [first, second])
        var creator = StampItemCreator()
        let masters = creator.createStampsFromSources(sourceRecordsCollection: sources).records
        XCTAssertEqual(masters.count, 1)
        let master = try XCTUnwrap(masters.first)
        XCTAssertNotEqual(master.recordKey, gUnset)
        XCTAssertEqual(sourceKeys(master), ["A", "B"])
        for source in sources.records {
            XCTAssertEqual(source.stampsCreated.stampList, [master.recordKey], source.recordKey)
        }
    }

    private func sourceKeys(_ stamp: StampRecord) -> [String] {
        stamp.sourceList.elements.sorted()
    }

    func testManyToManyStampLinksInEverySourceOrder() throws {
        // S1, S2 and S3 differ by face value alone. All edges are torn.
        let values = ["3p", "5p", "7p"].map {
            FaceValue.constructFaceValue(from: $0, currency: .decimal, denomination: .vi)
        }
        let positions = [[0, 0, 1], [0, 2], [0, 1, 2]]
        let expectedStamps = [[0, 1], [0, 2], [0, 1, 2]]
        let expectedSources = [["A", "B", "C"], ["A", "C"], ["B", "C"]]
        var fixtures: [SourceRecord] = []
        for (index, key) in ["A", "B", "C"].enumerated() {
            var source = SourceRecord(sourceType: .multiValueBookletPane)
            source.recordKey = key
            source.perfEdgesStyle = PerfEdgesStyle(left: .torn, right: .torn, top: .torn, bottom: .torn)
            try source.subSources.createSourceLayout(rows: 1, columns: positions[index].count)
            for (column, variety) in positions[index].enumerated() {
                var child = SourceRecord()
                child.faceValue = values[variety]
                child.colour = .colour(.olive)
                try source.subSources.addSubSource(subSource: child, row: 0, column: column)
            }
            fixtures.append(source)
        }

        for order in [[0,1,2], [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]] {
            let sources = SourceRecordsCollection(records: order.map { fixtures[$0] })
            let context = sources.records.map(\.recordKey).joined()
            var creator = StampItemCreator()
            let masters = creator.createStampsFromSources(sourceRecordsCollection: sources).records
            XCTAssertEqual(masters.count, 3, context)
            let keys = try values.map { value in
                try XCTUnwrap(masters.first { $0.faceValue == value }, context).recordKey
            }
            XCTAssertEqual(Set(keys).count, 3, context)
            XCTAssertFalse(keys.contains(gUnset), context)

            // Compare sorted arrays so duplicate links cannot disappear into sets.
            var forward: [String] = []
            var reverse: [String] = []
            for (row, source) in sources.records.enumerated() {
                let actual = source.stampsCreated.stampList
                let expected = expectedStamps[order[row]].map { keys[$0] }
                XCTAssertEqual(actual.sorted(), expected.sorted(), "\(context) source \(source.recordKey)")
                forward += actual.map { "\(source.recordKey)/\($0)" }
            }
            for master in masters {
                let index = try XCTUnwrap(values.firstIndex(of: master.faceValue), context)
                let actual = sourceKeys(master)
                XCTAssertEqual(actual, expectedSources[index], "\(context) S\(index + 1)")
                reverse += actual.map { "\($0)/\(master.recordKey)" }
            }
            XCTAssertEqual(Set(forward).count, 7, context)
            XCTAssertEqual(Set(reverse).count, 7, context)
            XCTAssertEqual(forward.sorted(), reverse.sorted(), context)
        }
    }

    func testStampEmptinessUsesPhysicalFields() {
        var stamp = StampRecord()
        XCTAssertTrue(stamp.isEmpty())
        stamp.sourceList.add(element: "A")
        XCTAssertTrue(stamp.isEmpty())
        stamp.colour = .colour(.olive)
        XCTAssertFalse(stamp.isEmpty())
        XCTAssertFalse(stamp.recordContainsField(field: .sourceType))
    }

    func testMasterVarietyIgnoresReleaseDates() {
        var stamp = StampRecord()
        stamp.faceValue = FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi)
        stamp.colour = .colour(.olive)
        var later = stamp
        later.issueDate = StampCatDate.createIssueDateFromUInts(day: 1, month: 2, year: 1980)
        XCTAssertTrue(stamp.isPhilatelicallyIdentical(to: later), "Issue date")
        later = stamp
        later.withdrawalDate = StampCatDate.createWithdrawalDateFromUInts(day: 1, month: 2, year: 1981)
        XCTAssertTrue(stamp.isPhilatelicallyIdentical(to: later), "Withdrawal date")
        later = stamp
        later.barCodeDate = StampCatDate.createBarCodeDateFromUInts(day: 1, month: 2, year: 2023)
        XCTAssertFalse(stamp.isPhilatelicallyIdentical(to: later), "Printed barcode date")
    }
}

// MARK: - Coil generation and catalogue integrity (#52, #78, #83)

extension TestStampsCreationFromSource {
    private func compiledSource(_ header: String, rows: Int = 1, columns: Int = 1,
                                edges: String = "LEFT TORN RIGHT TORN TOP TORN BOTTOM TORN",
                                paper: String = "ACP", attributes: String = "VALUE VI 3p\nCOLOUR Olive") throws -> SourceRecord {
        let input = """
            \(header)
            \(stampTestCommonFields(paper: paper))
            LAYOUT ROWS \(rows) COLUMNS \(columns)
            PERFEDGES \(edges)
            \(attributes)
            END-OF-ENTRY
            END-OF-STAMPS
            """
        return try compileStampTestDSL(input, productionValidation: true).requireSingleRecord()
    }

    private func generate(_ sources: SourceRecordsCollection) -> [StampRecord] {
        var creator = StampItemCreator()
        return creator.createStampsFromSources(sourceRecordsCollection: sources).records
    }

    func testSimpleCoilGeneration() throws {
        let coil = try compiledSource("COIL roll", edges: "LEFT CUT RIGHT CUT TOP TORN BOTTOM TORN")
        XCTAssertEqual(coil.sourceType, .coil)
        let sources = SourceRecordsCollection(records: [coil])
        let stamps = generate(sources)
        XCTAssertEqual(stamps.count, 1)
        let stamp = try XCTUnwrap(stamps.first)
        XCTAssertEqual(stamp.faceValue, FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi))
        XCTAssertEqual(stamp.colour, .colour(.olive))
        XCTAssertEqual(stamp.paper, .acp)
        XCTAssertEqual(stamp.perfEdgesStyle, PerfEdgesStyle(left: .cut, right: .cut, top: .torn, bottom: .torn))
        XCTAssertEqual(sourceKeys(stamp), ["roll"])
        XCTAssertNotEqual(stamp.recordKey, gUnset)
        XCTAssertEqual(sources[0].stampsCreated.stampList, [stamp.recordKey])
    }

    func testMultiValueCoilGeneration() throws {
        let coil = try compiledSource("MVCOIL strip", columns: 2, attributes: """
            STAMP ROW 1 COLUMN 1 VI 3p Olive
            PORTRAIT PRE-EME
            END
            STAMP ROW 1 COLUMN 2 VI 5p Sepia
            PORTRAIT EME
            END
            """)
        XCTAssertEqual(coil.sourceType, .multiValueCoil)
        let sources = SourceRecordsCollection(records: [coil])
        let stamps = generate(sources)
        XCTAssertEqual(stamps.count, 2)
        for (value, colour, portrait) in [("3p", StampColour.colour(.olive), portraits.preEME),
                                          ("5p", .colour(.sepia), .EME)] {
            let face = FaceValue.constructFaceValue(from: value, currency: .decimal, denomination: .vi)
            let stamp = try XCTUnwrap(stamps.first { $0.faceValue == face })
            XCTAssertEqual(stamp.colour, colour)
            XCTAssertEqual(stamp.portrait, portrait)
            XCTAssertEqual(stamp.paper, .acp)
            XCTAssertEqual(sourceKeys(stamp), ["strip"])
            XCTAssertNotEqual(stamp.recordKey, gUnset)
        }
        XCTAssertEqual(Set(stamps.map(\.recordKey)).count, 2)
        XCTAssertEqual(sources[0].stampsCreated.stampList.sorted(), stamps.map(\.recordKey).sorted())
    }

    func testSheetBookletAndCoilShareOneMasterInEveryOrder() throws {
        let fixtures = try ["SHEET sheetref", "BOOKLET bookref", "COIL rollref"].map { try compiledSource($0) }
        for order in [[0,1,2], [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]] {
            let sources = SourceRecordsCollection(records: order.map { fixtures[$0] })
            let stamps = generate(sources)
            let context = sources.records.map(\.recordKey).joined(separator: ", ")
            XCTAssertEqual(stamps.count, 1, context)
            let master = try XCTUnwrap(stamps.first, context)
            XCTAssertEqual(master.possibleSourceTypes(in: sources), [.sheet, .bookletPane, .coil], context)
            XCTAssertEqual(sourceKeys(master), ["bookref", "rollref", "sheetref"], context)
            for source in sources.records {
                XCTAssertEqual(source.stampsCreated.stampList, [master.recordKey], "\(context) / \(source.recordKey)")
            }
        }
    }

    func testCutPerimeterProducesSixPhysicalVarieties() throws {
        let pane = try compiledSource("BOOKLET edgepane", rows: 2, columns: 5, edges: "ALLCUT")
        let stamps = generate(SourceRecordsCollection(records: [pane]))
        XCTAssertEqual(stamps.count, 6)
        for topRow in [true, false] {
            for column in 0..<3 {
                let edges = PerfEdgesStyle(left: column == 0 ? .cut : .torn,
                                           right: column == 2 ? .cut : .torn,
                                           top: topRow ? .cut : .torn,
                                           bottom: topRow ? .torn : .cut)
                XCTAssertEqual(stamps.filter { $0.perfEdgesStyle == edges }.count, 1, "\(edges)")
            }
        }
    }

    func testVarietyGenerationPreservesDirectionAndScreen() throws {
        let pane = try compiledSource("BOOKLET varieties", paper: "FCP", attributes: """
            VALUE VI 3p
            COLOUR Olive
            DOP UP-DOWN
            PHLAYOUT CB
            PHWIDTH 4mm
            PHINK PH-A
            PHSCREEN DPI-150-250
            """)
        XCTAssertEqual(pane.dop, .dopUD)
        XCTAssertEqual(pane.phScreen, .dpi150250)
        let sources = SourceRecordsCollection(records: [pane])
        // Reuse the same source. If the last combination leaks back into the
        // booklet, a second generation produces only Down / 250dpi.
        for pass in 1...2 {
            let stamps = generate(sources)
            let context = "Generation \(pass)"
            XCTAssertEqual(sources[0].dop, .dopUD, context)
            XCTAssertEqual(sources[0].phScreen, .dpi150250, context)
            XCTAssertEqual(stamps.count, 4, context)
            for direction in [dops.dopU, .dopD] {
                for screen in [phScreens.dpi150, .dpi250] {
                    let matching = stamps.filter { $0.dop == direction && $0.phScreen == screen }
                    XCTAssertEqual(matching.count, 1, "\(context): \(direction) / \(screen)")
                }
            }
        }
    }

    func testRegenerationLeavesOnlyCurrentMasterReferences() throws {
        let coil = try compiledSource("COIL repeatroll")
        let sources = SourceRecordsCollection(records: [coil])
        // Rebuild from the same source collection with a fresh creator each time.
        for pass in 1...2 {
            let stamps = generate(sources)
            XCTAssertEqual(stamps.count, 1)
            let master = try XCTUnwrap(stamps.first)
            XCTAssertEqual(master.faceValue, coil.faceValue)
            XCTAssertEqual(master.colour, coil.colour)
            XCTAssertEqual(sourceKeys(master), ["repeatroll"])
            XCTAssertEqual(sources[0].stampsCreated.stampList, [master.recordKey], "Generation \(pass)")
        }
    }
}
