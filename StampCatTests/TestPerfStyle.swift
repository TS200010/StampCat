//
//  TestPerfStyle.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 12/06/2023.
//

import XCTest

final class TestPerfStyle: XCTestCase {

    func testPerfStyle() -> Void {
        var v = PerfEdgesStyle(left: .torn, right: .cut, top: .imperf, bottom: .cut)
        var s = v.description
        XCTAssert(s == "Torn Cut Imperf Cut")
        
        // Note we have not implemented setFromString for the enums as yet.. This is just a ramdom test.
        s = "TORN CUT CUT CUT"
        v.setFromString(from: s)
        let s1 = v.description
        XCTAssert( s1 == "Torn Cut Cut Cut")
    }
}
