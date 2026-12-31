//
//  TestSourceTypes.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 12/04/2023.
//

import XCTest

@testable import StampCat

final class TestSourceTypes: XCTestCase {

    func testSourceClassStorageAndAccess() throws {
        let decoder = JSONDecoder()
        let encoder = JSONEncoder()
        var source = SourceRecord(sourceType: .sheet)
        source.recordKey = "S-000001"
        let originalID = source.id
        let unclassified = try encoder.encode(source)
        XCTAssertEqual(source.sourceClass, .unset)
        XCTAssertFalse(source.sourceClass.isSet())
        var legacy = try XCTUnwrap(JSONSerialization.jsonObject(with: unclassified) as? [String: Any])
        legacy.removeValue(forKey: "sourceClass")
        let legacyData = try JSONSerialization.data(withJSONObject: legacy)
        XCTAssertEqual(try decoder.decode(SourceRecord.self, from: legacyData).sourceClass, .unset)
        XCTAssertEqual(source.getFieldValueAsStringFromEnum(field: .sourceClass), gUnset)
        XCTAssertTrue(EnumAccessibleFieldID.sourceRecordFields.contains(.sourceClass))
        XCTAssertEqual(StampRecord().getFieldValueAsStringFromEnum(field: .sourceClass),
                       EnumAccessibleFieldID.fieldNotUsed)

        for classification in sourceClasses.allCases {
            XCTAssertEqual(sourceClasses.createEnum(from: classification.rawValue.uppercased()), classification)
            XCTAssertEqual(classification.isSet(), classification != .unset)
            XCTAssertEqual(sourceClasses.reCreateFromCompactCode(val: classification.getOrdinalValue), classification)
            source.setFieldValueFromStringFromEnum(field: .sourceClass, to: classification.rawValue)
            XCTAssertEqual(source.sourceClass, classification)
            XCTAssertEqual(source.getFieldValueAsStringFromEnum(field: .sourceClass), classification.rawValue)
            XCTAssertEqual(source.id, originalID)
            let stored = try encoder.encode(source)
            XCTAssertEqual(try decoder.decode(SourceRecord.self, from: stored), source)
        }
        source.setFieldValueFromStringFromEnum(field: .sourceClass, to: gUnset)
        XCTAssertEqual(source.sourceClass, .unset)
    }

    func testSourceClassStaysWithBookletWhenSharingPane() {
        var first = SourceRecord(sourceType: .bookletPane)
        first.paneID = "DP119"
        first.sourceClass = .window
        var second = SourceRecord(sourceType: .bookletPane)
        second.recordKey = "S-000002"
        second.paneID = first.paneID
        second.copyUnsetFields(from: first)
        XCTAssertEqual(second.sourceClass, .unset)
        second.sourceClass = .barcode
        second.copyUnsetFields(from: first)
        XCTAssertEqual(second.sourceClass, .barcode)
    }

    func testOpenMachinSourceIDTokens() {
        // Token equality ignores identifier payloads; check the captured text explicitly.
        for input in ["S-000001", "S-123456", "S-999999"] {
            for suffix in ["", " ", "\n", "# Comment\n"] {
                let lexer = Lexer(stringToParse: input + suffix, tokenList: StampSourceCompilerTokenList())
                guard case .terminalSymbol(.Identifier(let identifier)) = lexer.advanceToNextToken() else {
                    XCTFail("Expected an identifier for \(input)")
                    continue
                }
                XCTAssertEqual(identifier, input)
            }
        }

        // A longer or otherwise malformed ID must not match a valid ID prefix.
        for input in ["S-00001", "S-0000017", "S-000001A", "S-000001.1"] {
            let lexer = Lexer(stringToParse: input, tokenList: StampSourceCompilerTokenList())
            if case .terminalSymbol(.Identifier(let identifier)) = lexer.advanceToNextToken() {
                XCTFail("Unexpected source ID token: \(identifier) from \(input)")
            }
        }
    }

    func testOpenMachinSourceIDsCompile() throws {
        let cases: [(String, sourceTypes)] = [
            ("SHEET", .sheet), ("BOOKLET", .bookletPane),
            ("COIL", .coil), ("MULTIVALUEBOOKLET", .multiValueBookletPane),
            ("MULTIVALUECOIL", .multiValueCoil), ("PRESTIGEBOOKLET", .prestigeBookletPane)
        ]
        for (keyword, sourceType) in cases {
            let input = """
            \(keyword) S-000001
            SIZE SZ21x24
            END-OF-ENTRY
            END-OF-STAMPS
            """
            let record = try compileStampTestDSL(input).requireSingleRecord()
            XCTAssertEqual(record.recordKey, "S-000001", keyword)
            XCTAssertEqual(record.id, "S-000001", keyword)
            XCTAssertEqual(record.sourceType, sourceType, keyword)
            XCTAssertEqual(record.size, .sz20x24, keyword)
        }

        let result = try compileStampTestDSL("""
            SHEET S-000001
            SIZE SZ20x24
            END-OF-ENTRY
            VARIANT S-000001 TOCREATE S-000002
            SIZE SZ24x24
            END-OF-ENTRY
            END-OF-STAMPS
            """)
        XCTAssertFalse(result.rejected, result.diagnosticText)
        let records = try XCTUnwrap(result.records).records
        XCTAssertEqual(records.map(\.recordKey), ["S-000001", "S-000002"])
        XCTAssertEqual(records.map(\.size), [.sz20x24, .sz24x24])
    }

    func testSourceTypes() -> Void {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        
        func compile(s:String)->Bool{
            do {
                try ssDBFactory.initStampSourcesFactory()
                try ssDB = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: s, type: inputType.string) )
            } catch {
                print("\(error)")
                return false
            }
            return true
        }
        

        let ssDBFactory = StampSourcesFactory()
        var ssDB = SourceStore(/*name: ""*/)
        let ssDBref = SourceStore(/*name: ""*/)
        var testStr: String = ""

        print("-------------------------START OF SOURCETYPES TESTS---------------------------")

        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY
END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.recordKey = "bookID1"
        ssDBref.appendRecord(/*key: "bookID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].sourceType.description
        XCTAssert(s1=="Booklet Pane")
        
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY

SHEET sheetID1
END-OF-ENTRY

END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .sheet)
        ssDBrec.recordKey = "sheetID1"
        ssDBref.appendRecord(/*key: "sheetID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[1].sourceType.description
        XCTAssert(s1=="Sheet")
    
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY

SHEET sheetID1
END-OF-ENTRY

COIL coilID1
END-OF-ENTRY

END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .coil)
       ssDBrec.recordKey = "coilID1"
        ssDBref.appendRecord(/*key: "coilID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[2].sourceType.description
        XCTAssert(s1=="Coil")
        
        testStr =
"""
BOOKLET bookID1
END-OF-ENTRY

SHEET sheetID1
END-OF-ENTRY

COIL coilID1
END-OF-ENTRY

PRESTIGEBOOKLET (prestigeID1)
    PRINTER DELARUE
    PRINTINGMETHOD LETTERPRESS
    PAPER: LOWOBA
    GUM PVAD
    COUNTRY: IOM
END-OF-ENTRY

END-OF-STAMPS
"""
        XCTAssert(compile(s: testStr))
        ssDBrec = SourceRecord(sourceType: .prestigeBookletPane)
        ssDBrec.printer = .delarue
        ssDBrec.printingMethod = .letterpress
        ssDBrec.paper = .lowoba
        ssDBrec.country = .isleOfMan
        ssDBrec.gum = .pvad
        ssDBrec.recordKey = "prestigeID1"
        ssDBref.appendRecord(/*key: "prestigeID1",*/ record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[3].sourceType.description
        XCTAssert(s1=="Prestige Booklet Pane")

    }
}
