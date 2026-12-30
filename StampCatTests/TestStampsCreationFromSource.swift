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

final class TestCSVImport: XCTestCase {
    private func importTestFolder() throws -> URL {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        addTeardownBlock { try FileManager.default.removeItem(at: folder) }
        return folder
    }

    private let sampleCSV = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*HEADERS",
                             "ID,VALUE,COLOUR,ISSUEDATE", "S-000001,VI 3d,Violet,1967-08-08"]
        .joined(separator: "\r\n")

    func testFolderImportsOnlyCSVFilesOnRepeatedRuns() throws {
        let folder = try importTestFolder()
        let nested = folder.appendingPathComponent("Sheets")
        try FileManager.default.createDirectory(at: nested, withIntermediateDirectories: true)
        try sampleCSV.write(to: nested.appendingPathComponent("1967.CSV"), atomically: true, encoding: .utf8)
        for name in ["1967.xlsx", "notes.txt", "README.md"] {
            try "unrelated".write(to: folder.appendingPathComponent(name), atomically: true, encoding: .utf8)
        }
        let alerts = StampCatApp.gGlobalAlert
        for _ in 0..<2 {
            let master = SourceRecordsCollection()
            master.sourceURL = folder
            alerts.reportingImportErrors { master.importAndGenerateMasterSourcesList() }
            XCTAssertFalse(alerts.showImportErrors)
            XCTAssertEqual(master.records.map(\.recordKey), ["S-000001"])
            XCTAssertTrue(FileManager.default.fileExists(atPath: nested.appendingPathComponent("1967.txt").path))
        }
    }

    func testFailedTextWriteSkipsFileAndReportsDestination() throws {
        let folder = try importTestFolder()
        let source = folder.appendingPathComponent("1967.csv")
        let blocked = folder.appendingPathComponent("1967.txt")
        try sampleCSV.write(to: source, atomically: true, encoding: .utf8)
        try FileManager.default.createDirectory(at: blocked, withIntermediateDirectories: true)
        try "keep".write(to: blocked.appendingPathComponent("marker"), atomically: true, encoding: .utf8)
        let master = SourceRecordsCollection()
        master.sourceURL = source
        let alerts = StampCatApp.gGlobalAlert
        defer {
            alerts.showImportErrors = false
            _ = alerts.consumeErrorAlert()
        }
        alerts.reportingImportErrors { master.importAndGenerateMasterSourcesList() }
        XCTAssertTrue(alerts.showImportErrors)
        XCTAssertTrue(master.records.isEmpty)
        let message = try XCTUnwrap(alerts.alertLog.last?.entry)
        XCTAssertTrue(message.contains("1967.csv"), message)
        XCTAssertTrue(message.contains(blocked.path), message)
        XCTAssertTrue(message.contains("Failed to write"), message)
    }

    func testDirectNonCSVSelectionReportsAnError() throws {
        let folder = try importTestFolder()
        let file = folder.appendingPathComponent("1967.xlsx")
        try "unrelated".write(to: file, atomically: true, encoding: .utf8)
        let master = SourceRecordsCollection()
        master.sourceURL = file
        let alerts = StampCatApp.gGlobalAlert
        defer { _ = alerts.consumeErrorAlert() }
        master.importAndGenerateMasterSourcesList()
        XCTAssertTrue(alerts.alertLog.last?.entry.contains("Select a CSV file") == true)
    }

    func testInvalidDirectiveBlocksStopBeforeRecords() {
        let headers = ["*HEADERS", "ID,COLOUR", ",Sepia"]
        let cases: [([String], Int)] = [
            ([], 3), (["COUNTRY,GB"], 3), (["COUNTRY,GB", ""], 3),
            (headers, 3), ([",,,"] + headers, 3),
            (["COUNTRY"] + headers, 4), ([" ,GB"] + headers, 4),
            (["COUNTRY,GB", "GUM,  "] + headers, 5),
            (["COUNTRY,GB,extra"] + headers, 4)
        ]
        for directive in ["*DEFAULTS", "*SYNONYMS"] {
            for (tail, row) in cases {
                let csv = (["*CONTENTS,SHEET", "*SOURCEID,ID", directive] + tail)
                    .joined(separator: "\r\n")
                XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(csv) { _ in
                    XCTFail("Reached data after a malformed block")
                }) { error in
                    guard case StampCatError.invalidDirectiveBlock(let name, let line, let reason) = error else {
                        return XCTFail("Unexpected error \(error)")
                    }
                    XCTAssertEqual(name, directive)
                    XCTAssertEqual(line, row)
                    XCTAssertFalse(reason.isEmpty)
                }
            }
        }
    }

    func testPaddedDirectiveBlocksWithBlankSeparators() throws {
        let csv = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*DEFAULTS,,,", "COUNTRY,GB,,",
                   "*SYNONYMS,,,", "Shade,COLOUR,,", ",,,", "V,Violet,,",
                   "*HEADERS", "ID,Shade", "S-000001,V"].joined(separator: "\r\n")
        let result = try SourceRecordsCollection.parseCSV(csv)
        XCTAssertTrue(result.hasPrefix("DEFAULTS\n\tCOUNTRY             \tGB\nEND-OF-ENTRY\n\nSHEET S-000001\n"))
        XCTAssertTrue(result.contains("COLOUR:             Violet"))
    }

    func testUnknownDirectiveStopsBeforeProcessingRecords() {
        let csv = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*PANEIDD,REF",
                   "*HEADERS", "ID,COLOUR", "S-000001,Violet", ",Sepia"]
            .joined(separator: "\r\n")
        let ids = USID.Registry()
        XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(csv, ids: ids) { _ in
            XCTFail("Data rows should not be processed after an unknown directive")
        }) { error in
            guard let failure = error as? StampCatError,
                  case .unknownImportDirective("*PANEIDD", row: 3) = failure else {
                return XCTFail("Unexpected error \(error)")
            }
            XCTAssertEqual(failure.description, "Row 3 - Unknown import directive '*PANEIDD'. Import stopped.")
        }
        XCTAssertEqual(USID(from: "S-000001", in: ids)?.value, "S-000001")
    }

    func testResearchImportMinimumFields() throws {
        let previous = gRunningTests
        gRunningTests = false
        defer {
            gRunningTests = previous
            _ = StampCatApp.gGlobalAlert.consumeErrorAlert()
        }
        let csv = ["*SOURCEID,SourceID", "*CONTENTS,SHEET", "*HEADERS",
                   "SourceID,VALUE,ISSUEDATE,COLOUR",
                   "S-000001,VI 3d,1967-08-08,Violet",
                   "S-000002,VI 4d,1967-06-05,Sepia",
                   "S-000003,VI 9d,1967-08-08,DarkGreen",
                   "S-000004,VI 1/-,1967-06-05,PaleViolet",
                   "S-000005,VI 1/6,1967-08-08,BlueAndDeepBlue",
                   "S-000006,VI 1/9,1967-06-05,OrangeAndBlack",
                   ",VI 3d,1967-08-08,Violet",
                   "S-000008,,1967-06-05,Sepia",
                   "S-000009,VI 9d,,DarkGreen",
                   "S-000010,VI 1/-,1967-06-05",
                   "S-000011,VI 3p,1971-02-15,Olive"].joined(separator: "\r\n")
        var errors: [String] = []
        let text = try SourceRecordsCollection.parseCSV(csv) { errors.append($0) }
        let batch = try XCTUnwrap(SourceRecordsCollection.compileResearchCSV(text))
        XCTAssertEqual(errors, ["CSV row 11 - Rejected. Missing SOURCEID in column 1."])
        XCTAssertEqual(batch.acceptedCount, 7)
        XCTAssertEqual(batch.rejectedCount, 3)
        XCTAssertTrue(batch.records.allSatisfy { $0.currency == .unset && $0.faceValue.isSet() })
        XCTAssertEqual(batch.records.first?.faceValue, FaceValue.constructFaceValue(from: "3d", currency: .lsd, denomination: .vi))
        XCTAssertEqual(batch.records.last?.faceValue, FaceValue.constructFaceValue(from: "3p", currency: .decimal, denomination: .vi))
    }

    func testFinalCompilationStillRequiresCompleteRecords() throws {
        let csv = ["*SOURCEID,SOURCEID", "*CONTENTS,SHEET", "*HEADERS",
                   "SourceID,COUNTRY,CURRENCY,VALUE,COLOUR,ISSUEDATE,SIZE,PRINTMETHOD,NOTES",
                   "S-000001,GB,LSD,VI 3d,Violet,1967-08-08,SZ21x24,,",
                   "S-000002,GB,LSD,VI 4d,Sepia,1967-06-05,SZ21x24,,"]
            .joined(separator: "\r\n")
        let result = try compileStampTestDSL(SourceRecordsCollection.parseCSV(csv), productionValidation: true)
        let batch = try XCTUnwrap(result.records, result.diagnosticText)
        XCTAssertTrue(batch.records.isEmpty)
        let errors = result.messages.filter { $0.contains("Missing required fields") }
        XCTAssertEqual(errors.count, 2)
        for id in ["S-000001", "S-000002"] {
            XCTAssertTrue(errors.contains("Error: \(id) - Rejected. Missing required fields: PRINTER, PRINTMETHOD, GUM, PHLAYOUT, PHINK, PHWIDTH, PHSCREEN, PERF."), result.diagnosticText)
        }
        let master = SourceRecordsCollection()
        let alerts = StampCatApp.gGlobalAlert
        let start = alerts.alertLog.count
        master.mergeValidatedSources(batch, filename: "1967.csv")
        XCTAssertEqual(alerts.alertLog.dropFirst(start).map(\.entry),
                       ["1967.csv — 0 accepted, 2 rejected. No records imported."])
    }

    func testPartialImportReportsCountsAndKeepsValidRecord() throws {
        let input = """
        SHEET S-000001
        \(stampTestCommonFields())
        VALUE VI 3p
        COLOUR Olive
        END-OF-ENTRY
        SHEET S-000002
        COUNTRY GB
        END-OF-ENTRY
        END-OF-STAMPS
        """
        let result = try compileStampTestDSL(input, productionValidation: true)
        let batch = try XCTUnwrap(result.records, result.diagnosticText)
        let master = SourceRecordsCollection()
        master.mergeValidatedSources(batch, filename: "mixed.csv")
        XCTAssertEqual(master.records.map(\.recordKey), ["S-000001"])
        XCTAssertEqual(StampCatApp.gGlobalAlert.alertLog.last?.entry, "mixed.csv — 1 accepted, 1 rejected.")
    }

    func testUnsupportedHeadersReportedTogetherBeforeReadingRows() {
        let csv = "*CONTENTS,SHEET\r\n*SOURCEID,ID\r\n*HEADERS\r\nID,SourceType,Country,Provenance\r\nA"
        XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(csv)) { error in
            guard case StampCatError.invalidCSVHeaders(let problems) = error else {
                return XCTFail("Unexpected error \(error)")
            }
            XCTAssertEqual(problems.count, 2)
            XCTAssertTrue(problems.first?.contains("Column 2 'SourceType' is not a supported stamp field. Remove 'SourceType'") == true)
            XCTAssertTrue(problems.first?.contains("*CONTENTS") == true)
            XCTAssertTrue(problems.last?.contains("Column 4 'Provenance'") == true)
        }
    }

    func testOnlyFullLineCommentsAreSkipped() throws {
        let csv = ["\u{FEFF}# introduction", "*CONTENTS,SHEET", "# between directives",
                   "*POSTOFFICEID,C", "*SOURCEID,ID", "*DEFAULTS",
                   "# default", "COUNTRY,GB", "*SYNONYMS", "# alias",
                   "Shade,COLOUR", "V,Violet", "*HEADERS",
                   "# explanation", "ID,NOTES,#unused,Shade", "# record",
                   "S-000001,Ref #42,IgnoreMe,V", "# end"].joined(separator: "\r\n")
        let expected = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*DEFAULTS", "COUNTRY,GB",
                        "*HEADERS", "ID,NOTES,COLOUR", "S-000001,Ref #42,Violet"].joined(separator: "\r\n")
        let output = try SourceRecordsCollection.parseCSV(csv)
        XCTAssertEqual(output, try SourceRecordsCollection.parseCSV(expected))
        XCTAssertTrue(output.contains("Ref #42"))
        XCTAssertTrue(output.contains("Violet"))
    }

    func testCommentsPreservePhysicalRowNumbers() throws {
        let csv = ["# start", "*CONTENTS,SHEET", "*SOURCEID,ID", "*HEADERS",
                   "# heading", "ID,COLOUR", "# record", ",Violet"].joined(separator: "\r\n")
        var errors: [String] = []
        _ = try SourceRecordsCollection.parseCSV(csv) { errors.append($0) }
        XCTAssertEqual(errors, ["CSV row 8 - Rejected. Missing SOURCEID in column 1."])
    }

    func testCSVHeaderSynonymsAndPane() throws {
        let csv = ["*CONTENTS,BOOKLET", "*SOURCEID,MBPCCAT", "*PANEID,MBPCPANECAT",
                   "*SYNONYMS", "Method,PRINTING-METHOD", "ShortName,# ", "*HEADERS",
                   "MBPCCat,MBPCPaneCat,Method,ShortName", "DB20,DP119,Litho,IgnoreMe"]
            .joined(separator: "\r\n")
        let output = try SourceRecordsCollection.parseCSV(csv)
        XCTAssertTrue(output.contains("PRINTING-METHOD:"))
        XCTAssertTrue(output.contains("PANEID:             DP119"))
        XCTAssertFalse(output.contains("IgnoreMe"))
    }

    func testDuplicateOpenMachinIDsWithinAndAcrossFiles() throws {
        let header = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*HEADERS", "ID,VALUE,COLOUR,ISSUEDATE"]
        let first = "S-000001,VI 3d,Violet,1967-08-08"
        let duplicate = "S-000001,VI 4d,Sepia,1967-06-05"
        let next = "S-000002,VI 9d,DarkGreen,1967-08-08"
        let ids = USID.Registry()
        var errors: [String] = []
        let file1 = (header + [first, duplicate, next]).joined(separator: "\r\n")
        let text = try SourceRecordsCollection.parseCSV(file1, ids: ids) { errors.append($0) }
        XCTAssertEqual(errors, ["CSV row 6 - Rejected. Duplicate SOURCEID 'S-000001'."])
        XCTAssertTrue(text.contains("Violet"))
        XCTAssertFalse(text.contains("Sepia"))
        XCTAssertFalse(text.contains("S-000001."))
        let batch = try XCTUnwrap(SourceRecordsCollection.compileResearchCSV(text))
        XCTAssertEqual(batch.records.map(\.recordKey), ["S-000001", "S-000002"])

        let file2 = (header + [duplicate]).joined(separator: "\r\n")
        let second = try SourceRecordsCollection.parseCSV(file2, ids: ids) { errors.append($0) }
        XCTAssertEqual(second, "END-OF-STAMPS\n\n")
        XCTAssertEqual(errors.count, 2)
        XCTAssertEqual(errors.last, "CSV row 5 - Rejected. Duplicate SOURCEID 'S-000001'.")
        let retry = try SourceRecordsCollection.parseCSV(file2)
        XCTAssertTrue(retry.hasPrefix("SHEET S-000001\n"))
    }

    func testOpenMachinRetryPreservesSourceIDs() throws {
        let csv = ["*SOURCEID,SOURCEID", "*CONTENTS,SHEET", "*HEADERS",
                   "SourceID,COUNTRY", "S-000001,GB", "S-000002,GB"]
            .joined(separator: "\r\n")
        let first = try SourceRecordsCollection.parseCSV(csv)
        let retry = try SourceRecordsCollection.parseCSV(csv)
        XCTAssertEqual(retry, first)
        XCTAssertTrue(retry.hasPrefix("SHEET S-000001\n"))
        XCTAssertTrue(retry.contains("\nSHEET S-000002\n"))
        XCTAssertFalse(retry.contains("PANEID:"))
    }

    func testMissingOrBlankSourceIDWithEmptyHeader() {
        for directive in ["", "*SOURCEID\r\n", "*SOURCEID,\r\n", "*SOURCEID,   \r\n"] {
            let csv = "*CONTENTS,SHEET\r\n\(directive)*HEADERS\r\nREF,,ID\r\nA,,B"
            XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(csv)) { error in
                guard case StampCatError.noSourceIDDefined = error else {
                    return XCTFail("Unexpected error \(error)")
                }
            }
        }
    }

    func testMissingNominatedColumnStopsImport() {
        let csv = "*CONTENTS,SHEET\r\n*SOURCEID,ID\r\n*HEADERS\r\nREF,,CODE\r\nA,,B\r\nC,,D"
        XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(csv)) { error in
            guard case StampCatError.missingSourceIDColumn("ID") = error else {
                return XCTFail("Unexpected error \(error)")
            }
        }
    }

    func testMissingOrEmptyContents() {
        for directive in ["", "*CONTENTS\r\n", "*CONTENTS, \r\n"] {
            XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(
                "\(directive)*SOURCEID,ID\r\n*HEADERS\r\nID,REF\r\nA,B")) { error in
                guard case StampCatError.noContentsDefined = error else {
                    return XCTFail("Unexpected error \(error)")
                }
            }
        }
    }

    func testNonFirstSourceIDWithoutPaneID() throws {
        let csv = "*CONTENTS,SHEET\r\n*SOURCEID,ID\r\n*HEADERS\r\nCOUNTRY,,ID\r\nGB,,CSVTEST95"
        let output = try SourceRecordsCollection.parseCSV(csv)
        XCTAssertTrue(output.hasPrefix("SHEET CSVTEST95\n"))
        XCTAssertFalse(output.contains("PANEID:"))
    }
}
