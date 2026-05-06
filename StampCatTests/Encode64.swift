//
//  encode64.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 11/07/2023.
//

import XCTest

final class Encode64: XCTestCase {
    
    func testEncode64()  {
//        enum e: String, CaseIterable, CompactCodeable {
//            typealias T = e
//            
//            case c =  "c"
//        }
//        
        //https://onlinetools.com/number/change-number-base
        
        var v: String
        
        v = UInt64( 0 ).encode64();  XCTAssert( v == "0" )
        v = UInt64( 1 ).encode64();  XCTAssert( v == "1" )
        v = UInt64( 9 ).encode64();  XCTAssert( v == "9" )
        v = UInt64( 10 ).encode64(); XCTAssert( v == "a" )
        v = UInt64( 15 ).encode64(); XCTAssert( v == "f" )
        v = UInt64( 16 ).encode64(); XCTAssert( v == "g" )
        v = UInt64( 25 ).encode64(); XCTAssert( v == "p" )
        v = UInt64( 26 ).encode64(); XCTAssert( v == "q" )
        v = UInt64( 27 ).encode64(); XCTAssert( v == "r" )
        v = UInt64( 35 ).encode64(); XCTAssert( v == "z" )
        v = UInt64( 36 ).encode64(); XCTAssert( v == "A" )
        v = UInt64( 37 ).encode64(); XCTAssert( v == "B" )
        v = UInt64( 61 ).encode64(); XCTAssert( v == "Z" )
        v = UInt64( 62 ).encode64(); XCTAssert( v == "$" )
        v = UInt64( 63 ).encode64(); XCTAssert( v == "-" )
        
        v = UInt64( 64 ).encode64();   XCTAssert( v == "10" )
        v = UInt64( 100 ).encode64();  XCTAssert( v == "1A" )
        v = UInt64( 127 ).encode64();  XCTAssert( v == "1-" )
        v = UInt64( 128 ).encode64();  XCTAssert( v == "20" )
        v = UInt64( 131 ).encode64();  XCTAssert( v == "23" )
        v = UInt64( 4094 ).encode64(); XCTAssert( v == "-$" )
        v = UInt64( 4095 ).encode64(); XCTAssert( v == "--" )
        
        v = UInt64( 4096 ).encode64();                       XCTAssert( v == "100" )
        v = UInt64( 4096 * 4096 ).encode64();                XCTAssert( v == "10000" )
        v = UInt64( 4096 * 4096 * 4096 ).encode64();         XCTAssert( v == "1000000" )
        v = UInt64( 4096 * 4096 * 4096 * 4096 ).encode64();  XCTAssert( v == "100000000" )
        v = UInt64( 16777216 ).encode64();                   XCTAssert( v == "10000" )
        v = UInt64( 18446744073709551615).encode64();        XCTAssert( v == "f----------" )
        v = UInt64( 18446444072709541615).encode64();        XCTAssert( v == "f-$XOqiZAXL" )
        v = UInt64( 18446444009541615 ).encode64();          XCTAssert( v == "11yf5KzI-L" )
        v = UInt64( 0b100100100000101 ).encode64();          XCTAssert( v == "4A5" )
        
        var u: UInt64
        
        u = "0".decode64(); XCTAssert( u == 0 )
        u = "1".decode64(); XCTAssert( u == 1 )
        u = "9".decode64(); XCTAssert( u == 9 )
        u = "$".decode64(); XCTAssert( u == 62 )
        u = "-".decode64(); XCTAssert( u == 63 )
        u = "a".decode64(); XCTAssert( u == 10 )
        u = "f".decode64(); XCTAssert( u == 15 )
        u = "g".decode64(); XCTAssert( u == 16 )
        u = "p".decode64(); XCTAssert( u == 25 )
        u = "q".decode64(); XCTAssert( u == 26 )
        u = "r".decode64(); XCTAssert( u == 27 )
        u = "z".decode64(); XCTAssert( u == 35 )
        u = "A".decode64(); XCTAssert( u == 36 )
        u = "B".decode64(); XCTAssert( u == 37 )
        u = "Z".decode64(); XCTAssert( u == 61 )
        
        u = "10".decode64(); XCTAssert( u == 64 )
        u = "1A".decode64(); XCTAssert( u == 100 )
        u = "1-".decode64(); XCTAssert( u == 127 )
        u = "20".decode64(); XCTAssert( u == 128 )
        u = "23".decode64(); XCTAssert( u == 131 )
        u = "-$".decode64(); XCTAssert( u == 4094 )
        u = "--".decode64(); XCTAssert( u == 4095 )
        
        u = "100".decode64();          XCTAssert( u == 4096 )
        u = "10000".decode64();        XCTAssert( u == 4096 * 4096 )
        u = "1000000".decode64();      XCTAssert( u == 4096 * 4096 * 4096  )
        u = "100000000".decode64();    XCTAssert( u == 4096 * 4096 * 4096 * 4096 )
        u = "10000".decode64();        XCTAssert( u == 16777216 )
        u = "f----------".decode64();  XCTAssert( u == 18446744073709551615 )
        u = "f-$XOqiZAXL".decode64();  XCTAssert( u == 18446444072709541615 )
        u = "11yf5KzI-L".decode64();   XCTAssert( u == 18446444009541615 )

        for _ in 0...1000 {
            let rand = UInt64.random( in: 0...18446744073709551615 )
            let encoded = rand.encode64()
            let decoded = encoded.decode64()
            XCTAssert(decoded == rand)
        }
    }
}
