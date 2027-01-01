//
//  TestSourceClasses.swift
//  StampCatTests
//

import XCTest

@testable import StampCat

final class TestSourceClasses: XCTestCase {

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
}
