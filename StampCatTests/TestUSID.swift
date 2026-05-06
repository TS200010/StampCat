//
//  TestUSID.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 18/06/2024.
//

import XCTest

final class TestUSID: XCTestCase {

    func testUSID() throws {
        
        var success: Bool = false
        if let id = USID(from: "testID") {
            success = true
        }
        XCTAssert( success )
        
        success = false
        if let id = USID(from: "testID.") {
            success = true
        }
        XCTAssert( !success )   // This should fail as '.' in
        
        if let id = USID(from: "USID") {
            XCTAssert( id.value == "USID")
        }
        
        if let id = USID(from: "USID") {
            XCTAssert( id.value == "USID.1")
        }
        
        if let id = USID(from: "USID") {
            XCTAssert( id.value == "USID.2")
        }

        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }


}
