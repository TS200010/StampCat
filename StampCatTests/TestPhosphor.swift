//
//  TestPhosphor.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 19/04/2023.
//

import XCTest
@testable import StampCat

final class TestPhosphor: XCTestCase {

    func testLayoutAndWidth() throws {
        let cases: [(String, String, phLayouts, phWidths)] = [
            ("PB1LEFT", "4mm", .pbl1, .width4mm),
            ("PB1L", "4.5mm", .pbl1, .width45mm),
            ("PB1RIGHT", "4.5mm", .pbr1, .width45mm),
            ("PB1R", "9mm", .pbr1, .width9mm),
            ("PB2", "9mm", .pb2, .width9mm),
            ("PBC", "4mm", .cb, .width4mm),
            ("CB", "4mm", .cb, .width4mm),
            ("PB2SPLIT", "7.5mm", .pb2Split, .width75mm),
            ("PB2-SPLIT", "8mm", .pb2Split, .width8mm),
            ("PB2-INSETLR", "9.5mm", .pb2InsetLR, .width95mm),
            ("PB2-SPLIT-INSETLR", "13.5mm", .pb2SplitInsetLR, .width135mm),
            ("NO-BANDS", "NOT-RELAVENT", .noBands, .notRelavent),
            ("NOBANDS", "NOTRELAVENT", .noBands, .notRelavent),
            ("NO-BANDS", "0mm", .noBands, .notRelavent),
            ("ALLOVER", "ALLOVER", .allOver, .allOver),
            ("ALL-OVER", "ALL-OVER", .allOver, .allOver)
        ]
        for (layout, width, expectedLayout, expectedWidth) in cases {
            for widthKeyword in ["PHWIDTH", "PH-WIDTH"] {
                let input = "PHLAYOUT \(layout)\n\(widthKeyword) \(width)"
                let record = try compileStampTestDSL(stampAttributeTestDSL(input)).requireSingleRecord()
                XCTAssertEqual(record.phLayout, expectedLayout, input)
                XCTAssertEqual(record.phWidth, expectedWidth, input)
                XCTAssertEqual(record.phLayout.description, expectedLayout.rawValue, input)
                XCTAssertEqual(record.phWidth.description, expectedWidth.rawValue, input)
            }
        }
    }

    func testStandaloneKeywordsAlongsideExistingTokens() {
        let lexer = Lexer(stringToParse: "A Apple AY Sz20x24 2023-6-16 3p Z",
                          tokenList: StampSourceCompilerTokenList())
        let expected: [Token] = [
            .terminalSymbol(.ExactKeyword("A")), .terminalSymbol(.Identifier("Apple")),
            .terminalSymbol(.ExactKeyword("AY")), .terminalSymbol(.ExactKeyword("Sz20x24")),
            .terminalSymbol(.Date("2023-6-16")), .terminalSymbol(.Amount("3p")),
            .terminalSymbol(.ExactKeyword("Z"))
        ]
        for token in expected {
            XCTAssertEqual(lexer.advanceToNextToken(), token)
        }
    }

    func testInkAliases() throws {
        for testCase in phosphorInkTestCases {
            let input = "PHLAYOUT CB\nPHWIDTH 9mm\nPHINK \(testCase.input)"
            let record = try compileStampTestDSL(stampAttributeTestDSL(input)).requireSingleRecord()
            XCTAssertEqual(record.phLayout, .cb, input)
            XCTAssertEqual(record.phWidth, .width9mm, input)
            XCTAssertEqual(record.phInk, testCase.value, input)
            XCTAssertEqual(record.phInk.description, testCase.description, input)
        }

        // The existing DSL accepts mixed-case ink identifiers and the semantic
        // action normalises them to uppercase. Retain the old coverage.
        let mixedCases: [(String, phInks)] = [
            ("Violet", .violet), ("Blue", .blue), ("Blue-Green", .blueGreen),
            ("Ph-B2", .blue), ("Violet-Y", .violetYellow),
            ("Violet2-B", .violet2Blue), ("Violet2-B-Bright", .violet2BlueBright)
        ]
        for (alias, expected) in mixedCases {
            let record = try compileStampTestDSL(stampAttributeTestDSL("PHINK \(alias)")).requireSingleRecord()
            XCTAssertEqual(record.phInk, expected, alias)
        }
    }

    func testScreens() throws {
        let cases: [(String, phScreens, String)] = [
            ("DPI-150", .dpi150, "150dpi"),
            ("DPI-250", .dpi250, "250dpi"),
            ("DPI-150-250", .dpi150250, "150 and 250dpi"),
            ("NOT-RELAVENT", .notRelavent, "Not Relavent"),
            ("NOTRELAVENT", .notRelavent, "Not Relavent")
        ]
        for (input, expected, description) in cases {
            let record = try compileStampTestDSL(stampAttributeTestDSL("PHSCREEN \(input)")).requireSingleRecord()
            XCTAssertEqual(record.phScreen, expected, input)
            XCTAssertEqual(record.phScreen.description, description, input)
        }
    }

    func testInvalidPhosphorValues() throws {
        // Semantic errors are alerts, not necessarily thrown exceptions.
        let cases = [
            ("PHWIDTH 5mm", "Illegal phosphor width"),
            ("PHINK Invalidcolour", "Phosphor Ink invalid"),
            ("PHINK Pink", "Phosphor Ink invalid")
        ]
        for (input, diagnostic) in cases {
            let result = try compileStampTestDSL(stampAttributeTestDSL(input))
            XCTAssertTrue(result.rejected, "Expected rejection: \(input)")
            XCTAssertTrue(result.diagnosticText.contains(diagnostic), result.diagnosticText)
        }
        for token in rejectedPhosphorInkTokens {
            let input = "PHINK \(token)"
            let result = try compileStampTestDSL(stampAttributeTestDSL(input))
            XCTAssertTrue(result.rejected, "Expected rejection: \(input)")
        }
    }

    func testSAIsResolvedByField() throws {
        let record = try compileStampTestDSL(stampAttributeTestDSL("GUM SA\nPHINK SA")).requireSingleRecord()
        XCTAssertEqual(record.gum, .selfAdhesive)
        XCTAssertEqual(record.phInk, .violet)
    }

    // Unlike the isolated parser tests above, these use production checks.
    private func paperDSL(_ paper: String, phosphor: String = "") -> String {
        """
        SHEET sref
        \(stampTestCommonFields(paper: paper))
        LAYOUT ROWS 1 COLUMNS 1
        VALUE VI 3p
        COLOUR Olive
        \(phosphor)
        END-OF-ENTRY
        END-OF-STAMPS
        """
    }

    private func assertNoBandDefaults(_ record: SourceRecord, paper: String,
                                      file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertEqual(record.phLayout, .noBands, paper, file: file, line: line)
        XCTAssertEqual(record.phInk, .notRelavent, paper, file: file, line: line)
        XCTAssertEqual(record.phWidth, .notRelavent, paper, file: file, line: line)
        XCTAssertEqual(record.phScreen, .notRelavent, paper, file: file, line: line)
    }

    func testNoBandPaperDefaultsInProduction() throws {
        for paper in ["ACP", "LOWOBA", "OFPP"] {
            let result = try compileStampTestDSL(paperDSL(paper), productionValidation: true)
            let record = try result.requireSingleRecord()
            assertNoBandDefaults(record, paper: paper)

            let explicit = try compileStampTestDSL(
                paperDSL(paper, phosphor: """
                    PHLAYOUT NO-BANDS
                    PHINK NOT-RELAVENT
                    PHWIDTH NOT-RELAVENT
                    PHSCREEN NOT-RELAVENT
                    """), productionValidation: true)
            assertNoBandDefaults(try explicit.requireSingleRecord(), paper: paper)
        }
    }

    func testNoBandPaperRejectsExplicitPhosphorInProduction() throws {
        let incompatible = """
            PHLAYOUT CB
            PHINK PH-A
            PHWIDTH 4mm
            PHSCREEN DPI-150
            """
        for paper in ["ACP", "LOWOBA", "OFPP"] {
            let result = try compileStampTestDSL(
                paperDSL(paper, phosphor: incompatible), productionValidation: true)
            // Production semantics report errors and normalise incompatible data.
            XCTAssertTrue(result.rejected, "Expected incompatible phosphor error: \(paper)")
            for field in ["Layout", "Ink", "Width", "Screen"] {
                XCTAssertTrue(result.diagnosticText.contains("Phosphor \(field) cannot be set"),
                              result.diagnosticText)
            }
            if let record = result.records?.records.first {
                assertNoBandDefaults(record, paper: paper)
            } else {
                XCTFail("Expected the normalised source record for \(paper): \(result.diagnosticText)")
            }
        }
    }
}
