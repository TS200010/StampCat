//
//  StampCatTests.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 03/04/2023.
//

import AppKit
import XCTest
@testable import StampCat

final class StampCatTests: XCTestCase {
    
    func testMerge1()->Void {
        
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        // Basic merge
        
        print("-------------------------START OF DB MERGE TEST---------------------------")

        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB1 = SourceStore(/*name: ""*/)
        var ssDB2 = SourceStore(/*name: ""*/)
        let ssDBref = SourceStore(/*name: ""*/)
        let testStr1 =
"""
BOOKLET bref
PRINTER: BRADBURY
END-OF-ENTRY
END-OF-STAMPS
"""
        let testStr2 =
"""
SHEET sref
PAPER: LOWOBA
END-OF-ENTRY
END-OF-STAMPS
"""
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printer = .bradbury
        ssDBrec.recordKey = "bref"
        ssDBref.appendRecord( record: ssDBrec )
        
        ssDBrec = SourceRecord(sourceType: .sheet)
        ssDBrec.paper = .lowoba
        ssDBrec.recordKey = "sref"
        ssDBref.appendRecord(record: ssDBrec)
        
        do {
            try ssDBFactory.initStampSourcesFactory()
            try ssDB1 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr1, type: inputType.string) )
            try ssDB2 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr2, type: inputType.string) )
        } catch {
            print("\(error)")
            XCTAssert(false)
        }
        
        ssDB1.recordsCollection.merge(from: ssDB2.recordsCollection)
        XCTAssert(ssDB1.recordsCollection == ssDBref.recordsCollection)
    }
    
    func testMerge2()->Void {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        // Merge same key, same contents
        
        print("-------------------------START OF DB MERGE TEST2---------------------------")
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB1 = SourceStore(/*name: ""*/)
        var ssDB2 = SourceStore(/*name: ""*/)
        let ssDBref = SourceStore(/*name: ""*/)
        let testStr1 =
"""
BOOKLET bref
PRINTER: BRADBURY
END-OF-ENTRY
END-OF-STAMPS
"""
        let testStr2 =
"""
BOOKLET bref
PRINTER: BRADBURY
END-OF-ENTRY
END-OF-STAMPS
"""
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.printer = .bradbury
        ssDBrec.recordKey = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        
        do {
            try ssDBFactory.initStampSourcesFactory()
            try ssDB1 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr1, type: inputType.string) )
            try ssDB2 = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: testStr2, type: inputType.string) )
        } catch {
            print("\(error)")
            XCTAssert(false)
        }
        
        ssDB1.recordsCollection.merge(from: ssDB2.recordsCollection)
        XCTAssert(ssDB1.recordsCollection == ssDBref.recordsCollection)
        
        print("--------------------------END OF DB MERGE TESTs----------------------------")
    }
    
}


// Test-only compiler harness. Parser tests can use incomplete source records;
// integration tests explicitly enable the normal end-of-entry checks.
struct StampDSLTestResult {
    let records: SourceRecordsCollection?
    let thrownError: Error?
    let reportedError: Bool
    let messages: [String]

    var rejected: Bool { thrownError != nil || reportedError }
    var diagnosticText: String {
        (messages + (thrownError.map { [String(describing: $0)] } ?? [])).joined(separator: "\n")
    }

    func requireSingleRecord(file: StaticString = #filePath, line: UInt = #line) throws -> SourceRecord {
        XCTAssertFalse(rejected, diagnosticText, file: file, line: line)
        let collection = try XCTUnwrap(records, diagnosticText, file: file, line: line)
        XCTAssertEqual(collection.records.count, 1, file: file, line: line)
        return try XCTUnwrap(collection.records.first, file: file, line: line)
    }
}

private enum StampDSLTestSetupError: Error {
    case grammarDiagnostics(String)
}

func compileStampTestDSL(_ input: String, productionValidation: Bool = false) throws -> StampDSLTestResult {
    let previousRunningTests = gRunningTests
    gRunningTests = !productionValidation
    let alert = StampCatApp.gGlobalAlert
    let previousFatal = alert.isFatalAlert
    let previousFatalCount = GlobalAlert.fatalErrorCount
    _ = alert.consumeErrorAlert()
    alert.isFatalAlert = false
    defer {
        _ = alert.consumeErrorAlert()
        alert.isFatalAlert = previousFatal
        GlobalAlert.fatalErrorCount = previousFatalCount
        gRunningTests = previousRunningTests
    }

    let factory = StampSourcesFactory()
    let grammarStart = alert.alertLog.count
    // A failed grammar initialization must not count as an expected input error.
    try factory.initStampSourcesFactory()
    if alert.consumeErrorAlert() || alert.isFatalAlert {
        throw StampDSLTestSetupError.grammarDiagnostics(
            alert.alertLog.dropFirst(grammarStart).map { $0.entry }.joined(separator: "\n"))
    }

    let start = alert.alertLog.count
    var records: SourceRecordsCollection? = nil
    var thrownError: Error? = nil
    do {
        records = try factory.createSourceRecordsCollection(input: input, type: .string)
    } catch {
        thrownError = error
    }
    let reportedError = alert.consumeErrorAlert() || alert.isFatalAlert
    return StampDSLTestResult(records: records, thrownError: thrownError,
                              reportedError: reportedError,
                              messages: alert.alertLog.dropFirst(start).map { $0.entry })
}

func stampAttributeTestDSL(_ attributes: String) -> String {
    """
    BOOKLET bref
    \(attributes)
    END-OF-ENTRY
    END-OF-STAMPS
    """
}

// Complete common data for integration fixtures; these are synthetic records,
// not a claim about the characteristics of a real philatelic issue.
func stampTestCommonFields(paper: String = "ACP") -> String {
    """
    COUNTRY GB
    CURRENCY DECIMAL
    PRINTER HARRISON
    PRINTMETHOD GRAVURE
    GUM GA
    PAPER \(paper)
    SIZE SZ20x24
    PERF P15X14
    """
}

func stampTestMultiValuePane(columns: Int, attributes: String = "", stamps: String) -> String {
    """
    MVBOOKLET bref
    \(stampTestCommonFields())
    LAYOUT ROWS 1 COLUMNS \(columns)
    \(attributes)
    \(stamps)
    END-OF-ENTRY
    END-OF-STAMPS
    """
}


// Compiler fixtures compare exposed fields in order, including annotations
// and references, but ignore generated keys and source provenance.
extension SourceRecordsCollection: Equatable {
    static func == (lhs: SourceRecordsCollection, rhs: SourceRecordsCollection) -> Bool {
        lhs.records.elementsEqual(rhs.records) { left, right in
            EnumAccessibleFieldID.allCases.allSatisfy { field in
                switch field {
                case .recordKey, .sourceList, .aliases, .sourceName, .sourceFileName:
                    return true
                default:
                    return left.getFieldValueAsStringFromEnum(field: field)
                        == right.getFieldValueAsStringFromEnum(field: field)
                }
            }
        }
    }
}

final class RecordIdentityTests: XCTestCase {
    func testSourceIDFollowsAssignedKey() {
        var source = SourceRecord()
        XCTAssertEqual(source.id, gUnset)
        source.recordKey = "first"
        var copy = SourceRecord(initValues: source)
        XCTAssertEqual(copy.id, "first")
        copy.recordKey = "second"
        XCTAssertEqual(copy.id, "second")
        XCTAssertNotEqual(source, copy)
        XCTAssertTrue(source.isPhilatelicallyIdentical(to: copy))
    }

    func testCompilerReusesSourceIdentifiers() throws {
        let previous = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previous }
        let input = """
        BOOKLET bref
        PRINTER: BRADBURY
        END-OF-ENTRY
        SHEET sref
        PAPER: LOWOBA
        END-OF-ENTRY
        END-OF-STAMPS
        """
        func compile() throws -> [RecordKey] {
            let factory = StampSourcesFactory()
            try factory.initStampSourcesFactory()
            return try factory.createSourceRecordsCollection(input: input, type: .string).records.map(\.id)
        }
        let ids = try compile()
        XCTAssertEqual(ids, ["bref", "sref"])
        XCTAssertEqual(try compile(), ids)
    }

    func testReplacementKeepsKeyAndChangesContents() {
        let previous = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previous }
        var original = SourceRecord(sourceType: .sheet)
        original.recordKey = "sheet1"
        let collection = SourceRecordsCollection(records: [original])
        var replacement = original
        replacement.printer = .bradbury
        collection.add(record: replacement)
        XCTAssertEqual(collection.records, [replacement])
        XCTAssertEqual(collection.records.first?.id, original.id)
        XCTAssertNotEqual(original, replacement)
        XCTAssertFalse(original.isPhilatelicallyIdentical(to: replacement))
    }

    func testSourceJSONUsesOnlyRecordKeyForIdentity() throws {
        var source = SourceRecord(sourceType: .sheet)
        source.recordKey = "sheet1"
        source.printer = .bradbury
        let data = try JSONEncoder().encode(source)
        var json = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])
        XCTAssertNil(json["id"])
        XCTAssertEqual(try JSONDecoder().decode(SourceRecord.self, from: data), source)
        json["id"] = UUID().uuidString
        let legacy = try JSONSerialization.data(withJSONObject: json)
        XCTAssertEqual(try JSONDecoder().decode(SourceRecord.self, from: legacy), source)
    }

    func testSourceLayoutComparesContentsAndIgnoresProvenance() throws {
        var source = SourceRecord()
        try source.subSources.createSourceLayout(rows: 1, columns: 1)
        var child = SourceRecord()
        try source.subSources.addSubSource(subSource: child, row: 0, column: 0)
        var copy = source
        child.sourceFileName = "other.csv"
        try copy.subSources.addSubSource(subSource: child, row: 0, column: 0)
        XCTAssertNotEqual(source, copy)
        XCTAssertTrue(source.isPhilatelicallyIdentical(to: copy))
        child.paper = .lowoba
        try copy.subSources.addSubSource(subSource: child, row: 0, column: 0)
        XCTAssertFalse(source.isPhilatelicallyIdentical(to: copy))
    }

    func testStampIdentityContentsAndHashing() throws {
        let stamp = StampRecord()
        var copy = stamp
        copy.id = UUID()
        XCTAssertNotEqual(stamp, copy)
        XCTAssertTrue(stamp.isPhilatelicallyIdentical(to: copy))
        copy = stamp
        copy.notes = "Annotation"
        copy.sourceList.add(element: "source1")
        XCTAssertNotEqual(stamp, copy)
        XCTAssertTrue(stamp.isPhilatelicallyIdentical(to: copy))
        let decoded = try JSONDecoder().decode(StampRecord.self, from: JSONEncoder().encode(copy))
        XCTAssertEqual(decoded, copy)
        XCTAssertEqual(Set([stamp, copy, decoded]).count, 2)
        copy.printer = .bradbury
        XCTAssertFalse(stamp.isPhilatelicallyIdentical(to: copy))
    }

    func testEqualCurrencyMarkersHashConsistentlyInStamps() {
        var first = StampRecord()
        first.faceValue = .viValue(.multiValue("first"))
        var second = first
        second.faceValue = .viValue(.multiValue("second"))
        XCTAssertEqual(first, second)
        XCTAssertEqual(first.hashValue, second.hashValue)
        XCTAssertEqual(Set([first.philatelicSignature, second.philatelicSignature]).count, 1)
    }

    func testSelectorAccumulatesAliasesWithoutChangingSignature() {
        let stamps = ["S1", "S2", "S3"].map { key in
            var stamp = StampRecord()
            stamp.recordKey = key
            stamp.sourceList.add(element: key)
            return stamp
        }
        let collection = StampRecordsCollection(stamps: stamps)
        collection.selectorPolicy = SelectorPolicy(name: "Mint", depth: .minimumDepth, mintUsed: .mint)
        collection.selectStamps()
        XCTAssertEqual(collection.records.map(\.recordKey), ["S1"])
        XCTAssertEqual(collection.records.first?.aliases.stampList, ["S2", "S3"])
    }
}

// Swift cannot infer philatelic relevance. Classify every new stored property
// here, even if it is never exposed through EnumAccessibleFieldID.
final class PhilatelicSignatureTests: XCTestCase {
    private let sharedPhilatelicFields: Set<String> = [
        "backPrint", "barCodeDate", "colour", "country", "denomination", "dop",
        "ellipticalPerfType", "faceValue", "font", "gum", "headType",
        "paper", "perfEdgesStyle", "perforation", "phLayout", "phScreen", "phInk",
        "phWidth", "portrait", "printer", "printingMethod", "regionalSymbolType",
        "screenedValue", "securityCode", "size", "valuePositionHorizontal",
        "valuePositionVertical", "valueShape", "varnish"
    ]

    private func checkFields<Record: EnumAccessibleRecord & Equatable>(
        _ original: Record,
        relevant: Set<String>,
        excluded: [String: (inout Record) -> Void]
    ) {
        let stored = Set(Mirror(reflecting: original).children.compactMap { $0.label })
        let classified = relevant.union(excluded.keys)
        for field in stored.subtracting(classified).sorted() {
            XCTFail("Classify \(Record.self).\(field) as relevant or add an exclusion test and reset it in philatelicSignature.")
        }
        for field in classified.subtracting(stored).sorted() {
            XCTFail("Remove or rename the obsolete classification for \(Record.self).\(field).")
        }
        for (field, change) in excluded {
            let name = "\(Record.self).\(field)"
            XCTAssertFalse(relevant.contains(field), "\(name) has conflicting classifications.")
            var changed = original
            change(&changed)
            XCTAssertNotEqual(original, changed, "The test must change \(name).")
            XCTAssertTrue(original.isPhilatelicallyIdentical(to: changed),
                          "Reset \(name) in philatelicSignature.")
        }
    }

    func testSourceFieldClassificationAndExclusions() {
        checkFields(SourceRecord(), relevant: sharedPhilatelicFields.union([
            "currency", "paneID", "subSources", "sourceType", "issueDate", "withdrawalDate"
        ]), excluded: [
            "recordKey": { $0.recordKey = "S1" },
            "name": { $0.name = "Example" },
            "sourceName": { $0.sourceName = "Example" },
            "notes": { $0.notes = "Example" },
            "catalogueEntry": { $0.catalogueEntry.add(element: "C1") },
            "sourceClass": { $0.sourceClass = .counter },
            "sourceFileName": { $0.sourceFileName = "example.csv" },
            "equivalentSourceList": { $0.equivalentSourceList.add(element: "S2") },
            "referencesEntry": { $0.referencesEntry.add(element: "R1") },
            "stampsCreated": { $0.stampsCreated.append(stamp: "T1") }
        ])
    }

    func testStampFieldClassificationAndExclusions() {
        checkFields(StampRecord(), relevant: sharedPhilatelicFields, excluded: [
            "recordKey": { $0.recordKey = "T1" },
            "name": { $0.name = "Example" },
            "sourceName": { $0.sourceName = "Example" },
            "notes": { $0.notes = "Example" },
            "catalogueEntry": { $0.catalogueEntry.add(element: "C1") },
            "id": { $0.id = UUID() },
            "aliases": { $0.aliases.append(stamp: "T2") },
            "sourceList": { $0.sourceList.add(element: "S1") },
            "referenceEntry": { $0.referenceEntry.add(element: "R1") },
            "issueDate": { $0.issueDate = StampCatDate.createIssueDateFromUInts(day: 1, month: 2, year: 1980) },
            "withdrawalDate": { $0.withdrawalDate = StampCatDate.createWithdrawalDateFromUInts(day: 1, month: 2, year: 1981) },
            "discriminator": { $0.discriminator.fields = [.printer] }
        ])
    }
}

final class GlobalAlertTests: XCTestCase {
    func testImportNoticeOnlyAppearsAfterErrorsInCurrentRun() {
        let alerts = GlobalAlert()
        alerts.publish(alert: "Earlier error", type: .error)
        alerts.reportingImportErrors {
            alerts.publish(alert: "Imported", type: .information)
        }
        XCTAssertFalse(alerts.showImportErrors)
        alerts.reportingImportErrors {
            alerts.publish(alert: "First record rejected", type: .error)
            alerts.publish(alert: "Second record rejected", type: .error)
            XCTAssertTrue(alerts.consumeErrorAlert())
            XCTAssertFalse(alerts.showImportErrors)
            alerts.publish(alert: "0 accepted, 2 rejected", type: .information)
        }
        XCTAssertTrue(alerts.showImportErrors)
        alerts.showImportErrors = false
        alerts.reportingImportErrors {}
        XCTAssertFalse(alerts.showImportErrors)
    }

    func testFatalImportAlertTakesPrecedenceOverCompletionNotice() {
        let count = GlobalAlert.fatalErrorCount
        defer { GlobalAlert.fatalErrorCount = count }
        let alerts = GlobalAlert()
        alerts.reportingImportErrors {
            alerts.publish(alert: "Rejected", type: .error)
            alerts.publish(alert: "Invalid headers", type: .fatalError)
        }
        XCTAssertTrue(alerts.isFatalAlert)
        XCTAssertFalse(alerts.showImportErrors)
    }


    func testImportLogPreservesFirstFatalMessageUntilDismissed() {
        let count = GlobalAlert.fatalErrorCount
        defer { GlobalAlert.fatalErrorCount = count }
        let alerts = GlobalAlert()
        alerts.publish(alert: "Import started", type: .information)
        XCTAssertFalse(alerts.isFatalAlert)
        alerts.publish(alert: "Missing headers", type: .fatalError)
        alerts.publish(alert: "Compilation failed", type: .fatalError)
        alerts.publish(alert: "Collection destroyed", type: .information)
        XCTAssertTrue(alerts.isFatalAlert)
        XCTAssertEqual(alerts.fatalMessage, "Missing headers")
        XCTAssertEqual(alerts.alertLog.count, 4)
        alerts.reset()
        XCTAssertFalse(alerts.isFatalAlert)
        XCTAssertTrue(alerts.fatalMessage.isEmpty)
        alerts.publish(alert: "Cannot read file", type: .fatalError)
        XCTAssertEqual(alerts.fatalMessage, "Cannot read file")
    }
}

final class LogCopyTests: XCTestCase {
    @MainActor
    func testCopyOneSeveralAndAllEntriesAsPlainText() {
        let board = NSPasteboard.withUniqueName()
        defer { board.releaseGlobally() }
        let rows = ["First", "Second\ncontinued", "First", "Last"].map { LogEntry(entry: $0) }

        rows.copyEntries(withIDs: [rows[1].id], to: board)
        XCTAssertEqual(board.string(forType: .string), "Second\ncontinued")

        rows.copyEntries(withIDs: [rows[3].id, rows[0].id, rows[2].id], to: board)
        XCTAssertEqual(board.string(forType: .string), "First\nFirst\nLast")

        rows.copyEntries(withIDs: Set(rows.map(\.id)), to: board)
        XCTAssertEqual(board.string(forType: .string), "First\nSecond\ncontinued\nFirst\nLast")

        let previous = board.changeCount
        rows.copyEntries(withIDs: [], to: board)
        rows.copyEntries(withIDs: [UUID()], to: board)
        XCTAssertEqual(board.changeCount, previous)
    }
}
