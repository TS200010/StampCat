//
//  TestUSID.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 18/06/2024.
//

import XCTest

final class TestUSID: XCTestCase {

    func testUSID() {
        let ids = USID.Registry()
        XCTAssertNil(USID(from: "testID.", in: ids))
        XCTAssertEqual(USID(from: "USID", in: ids)?.value, "USID")
        XCTAssertEqual(USID(from: "USID", in: ids)?.value, "USID.1")
        XCTAssertEqual(USID(from: "USID", in: ids)?.value, "USID.2")
        XCTAssertEqual(USID(from: "USID", in: USID.Registry())?.value, "USID")
    }
}
