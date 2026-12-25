//
//  StampCatTests.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 03/04/2023.
//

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
