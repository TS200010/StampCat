//
//  TestDenominations.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 29/06/2023.
//

import XCTest
@testable import StampCat

final class TestDenominations: XCTestCase {

    func testDenominationCodes() {
        XCTAssertEqual(denominations.createEnum(from: "VI"), .vi)
        XCTAssertEqual(denominations.createEnum(from: "NVI"), .nvi)
        XCTAssertEqual(denominations.createEnum(from: "SI"), .si)
        XCTAssertEqual(denominations.createEnum(from: "unknown"), .unset)
    }
}
