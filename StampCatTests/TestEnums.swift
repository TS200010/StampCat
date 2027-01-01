//
//  TestEnums.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 11/04/2023.
//

import XCTest
@testable import StampCat

final class TestEnums: XCTestCase {
    func testEnums() {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        func testSimpleEnum<T: CaseIterable & Equatable & RawRepresentable & HasMask & CompactCodeableEnum & HasOrdinalValue & EnumAccessible>( strIn: String, expectedStr: String, enumIn: T, expectedEnumCCVal: Int ) {
            var e: T
            var e1: T
            var s: String = ""
            var ccv: UInt64 = 0
            var i64: UInt64
            var i64b: UInt64 = 0
            // Set e1 to the enum representing strIng
            e1 = T.createEnum( from: strIn );
            // Set s to the rawValue of that enum
            s = e1.rawValue as! String
            // Check created string and enum match expectations
            XCTAssert(s==expectedStr)
            XCTAssert(enumIn==e1)
            // Compact Code the enum
            ccv = e1.getOrdinalValue
            // Check CompactCoded Value meets expectations
            XCTAssert(ccv==expectedEnumCCVal)
            // Insert CC value into a UInt64 at the mask position
            i64 = 0
            i64.setBits(mask: T.mask, newValue: e1.getOrdinalValue)
            // Fish it back out (as an UInt64) and see if we retrieved it correctly
            i64b = i64.getBits(mask: T.mask)
            XCTAssert(i64b==expectedEnumCCVal)
            // Turn it back to our enum
            e = T.reCreateFromCompactCode(val: i64b) as! T
            // ... and see if it is correct
            XCTAssert(e==enumIn)
            // Do the previous few tests starting with i64 as all 11111's
            i64 = ~0
            i64.setBits(mask: T.mask, newValue: e1.getOrdinalValue)
            i64b = i64.getBits(mask: T.mask)
            XCTAssert(i64b==expectedEnumCCVal)
            e = T.reCreateFromCompactCode(val: i64b) as! T
            XCTAssert(e==enumIn)
        }
        
        func testFaceValue( denomIn: String, currIn: String, valIn: String, expectedStr: String, expectedEnumCCVal: Int ) {
            let curr = currencies.createEnum(from: currIn)
            let denom = denominations.createEnum(from: denomIn)
            var fv = FaceValue()
            fv = FaceValue.constructFaceValue(from: valIn, currency: curr, denomination: denom)
            let s = denom.description + curr.description + fv.description
            XCTAssertEqual(s, expectedStr)
            // Create CC Value of fv
            let ccVal = fv.compactCodedValue
            XCTAssert( ccVal==expectedEnumCCVal )
            // FIXME: FIX the design!
            // Need to pass the entire coded value as FaceValue needs to recreate curr and denom...
            //  ... horrible hack and violation of single source of truth
            let fvOut = FaceValue.reCreateFromCompactCode(val: ccVal)
            XCTAssert(fvOut==fv)
        }
        
        func testDate(_ date: StampCatDate, mask: UInt64, decode: (UInt64) -> StampCatDate,
                      expectedStr: String, expectedEnumCCVal: UInt64) {
            XCTAssertEqual(date.description, expectedStr)
            XCTAssertEqual(date.compactCodedValue, expectedEnumCCVal)
            for initial in [UInt64.min, UInt64.max] {
                var word = initial
                word.setBits(mask: mask, newValue: date.compactCodedValue)
                XCTAssertEqual(word & ~mask, initial & ~mask)
                let code = word.getBits(mask: mask)
                XCTAssertEqual(code, expectedEnumCCVal)
                XCTAssertEqual(decode(code), date)
            }
        }

        func testPerfEdgesStyle( leftIn: String, rightIn: String, topIn: String, bottomIn: String, expectedStr: String, expectedEnumCCVal: Int ) {
            var pes = PerfEdgesStyle()
            pes.left = onePerfEdgeStyle.createEnum(from: leftIn)
            pes.right = onePerfEdgeStyle.createEnum(from: rightIn)
            pes.top = onePerfEdgeStyle.createEnum(from: topIn)
            pes.bottom = onePerfEdgeStyle.createEnum(from: bottomIn)
            let pesEnum = perfEdgesStyle.perfEdges( pes )
            let s = pes.left.description + pes.right.description + pes.top.description + pes.bottom.description
            XCTAssert(s==expectedStr)
            // Create CC Value of fv
            let ccVal = pesEnum.compactCodedValue
            XCTAssert( ccVal==expectedEnumCCVal )
            let pesOut = perfEdgesStyle.reCreateFromCompactCode(val: ccVal)
            XCTAssert(pesOut==pesEnum)
        }
        
        func testColours( colIn: String, expectedStr: String, enumIn: StampColour, expectedEnumCCVal: Int ) {
            let cnIn = colourNames.createEnum( from: colIn )
            let sc: StampColour = .colour( cnIn )
            let s = sc.description
            XCTAssert(s==expectedStr)
            let ccVal = sc.compactCodedValue
            XCTAssert(ccVal == expectedEnumCCVal)
            let cnOut = colourNames.reCreateFromCompactCode(val: ccVal)
            XCTAssert(cnOut==cnIn)

        }
        
        print("-------------------------START OF ENUMS TESTS---------------------------")
        // MARK: BackPrints
        do {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",           enumIn: backPrints.unset,           expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "LETTER-D",        expectedStr: "Letter D",        enumIn: backPrints.letterD,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "STAR-10",         expectedStr: "10pt Star",       enumIn: backPrints.star10pt,        expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "STAR-5",          expectedStr: "5pt Star",        enumIn:  backPrints.star5pt,         expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "NOT-RELAVENT",    expectedStr: "Not Relavent",    enumIn:  backPrints.notRelavent,         expectedEnumCCVal: 4 )
            let e = backPrints.reCreateFromCompactCode(val: 5) // Out of range... e will be .unset
            let e1: backPrints = backPrints() // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Colours
        // ... Only a selection tested for now (We keep changing the order)
        do {
            testColours( colIn: "UNSET",        
                         expectedStr: "Unset",
                         enumIn: StampColour.unset("Unset"),
                         expectedEnumCCVal: 0 )
            testColours( colIn: "Blue",
                         expectedStr: "Blue",                   
                         enumIn: StampColour.colour( .blue ),
                         expectedEnumCCVal: 2 )
            testColours( colIn: "BlueAndDeepBlue",
                         expectedStr: "Blue and Deep Blue",    
                         enumIn: StampColour.colour( .blueAndDeepBlue),
                         expectedEnumCCVal: 3 )
        }
        
        // MARK: Countries
        do  {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",            enumIn: countries.unset,           expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "GB",              expectedStr: "Great Britain",    enumIn: countries.greatBritain,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "GREATBRITAIN",    expectedStr: "Great Britain",    enumIn: countries.greatBritain,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "SCOTLAND",        expectedStr: "Scotland",         enumIn: countries.scotland,        expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "IOM",             expectedStr: "Isle of Man",      enumIn: countries.isleOfMan,       expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "ISLEOFMAN",       expectedStr: "Isle of Man",      enumIn: countries.isleOfMan,       expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "WALES",           expectedStr: "Wales",            enumIn: countries.wales,           expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "NORTHERNIRELAND", expectedStr: "Northern Ireland", enumIn: countries.northernIreland, expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "NI",              expectedStr: "Northern Ireland", enumIn: countries.northernIreland, expectedEnumCCVal: 5 )
            let e = countries.reCreateFromCompactCode(val: 6) // Out of range... e will be .unset
            let e1: countries = countries()  // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Currencies
        do  {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",            enumIn: currencies.unset,           expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "LSD",             expectedStr: "£sd",              enumIn: currencies.lsd,             expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "DECIMAL",         expectedStr: "£p",               enumIn: currencies.decimal,         expectedEnumCCVal: 2 )
            let e = currencies.reCreateFromCompactCode(val: 3)  // Out of range... e will be .unset
            let e1: currencies = currencies()  // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Denominations
        do{
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",    enumIn: denominations.unset,         expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "VI",              expectedStr: "VI",       enumIn: denominations.vi,            expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "NVI",             expectedStr: "NVI",      enumIn: denominations.nvi,           expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "SI",              expectedStr: "SI",       enumIn: denominations.si,            expectedEnumCCVal: 3 )
            let e = denominations.reCreateFromCompactCode(val: 4)     // Out of range... e will be .unset
            let e1: denominations = denominations()  // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: DOPs
        do {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",            enumIn: dops.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "UP",              expectedStr: "Up",               enumIn: dops.dopU,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "DOWN",            expectedStr: "Down",             enumIn: dops.dopD,         expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "LEFT",            expectedStr: "Left",             enumIn: dops.dopL,         expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "RIGHT",           expectedStr: "Right",            enumIn: dops.dopR,         expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "UP-DOWN",         expectedStr: "Up or Down",       enumIn: dops.dopUD,        expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "LEFT-RIGHT",      expectedStr: "Left or Right",    enumIn: dops.dopLR,        expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "NOT-RELAVENT",    expectedStr: "Not Relavent",     enumIn: dops.notRelavent,  expectedEnumCCVal: 7 )
            let e = dops.reCreateFromCompactCode(val: 8)  // Out of range... e will be .unset
            let e1: dops = dops()                         // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: EllipticalPerfTypes
        do{
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",        enumIn: ellipticalPerfTypes.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "RUGBYBALL",    expectedStr: "Rugby Ball",   enumIn: ellipticalPerfTypes.rugbyBall,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "TYPE1",        expectedStr: "Rugby Ball",   enumIn: ellipticalPerfTypes.rugbyBall,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "TYPE-1",       expectedStr: "Rugby Ball",   enumIn: ellipticalPerfTypes.rugbyBall,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "SAUSAGE",      expectedStr: "Sausage",      enumIn: ellipticalPerfTypes.sausage,      expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "TYPE2",        expectedStr: "Sausage",      enumIn: ellipticalPerfTypes.sausage,      expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "TYPE-2",       expectedStr: "Sausage",      enumIn: ellipticalPerfTypes.sausage,      expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "NOT-RELAVENT", expectedStr: "Not Relavent", enumIn: ellipticalPerfTypes.notRelavent,  expectedEnumCCVal: 3 )
            let e = ellipticalPerfTypes.reCreateFromCompactCode(val: 4)           // Out of range... e will be .unset
            let e1: ellipticalPerfTypes = ellipticalPerfTypes()  // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: FaceValue
        do {
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "1/2d",  expectedStr: "Value Shown£sd½d",  expectedEnumCCVal: 0b0_0000000_1_01_01 )
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "1d",    expectedStr: "Value Shown£sd1d",  expectedEnumCCVal: 0b0_0000001_0_01_01 )
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "10d",   expectedStr: "Value Shown£sd10d", expectedEnumCCVal: 0b0_0001010_0_01_01 )
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "1/-",   expectedStr: "Value Shown£sd1/-", expectedEnumCCVal: 0b0_0001100_0_01_01 )
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "1/6",   expectedStr: "Value Shown£sd1/6", expectedEnumCCVal: 0b0_0010010_0_01_01 )
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "10/-",  expectedStr: "Value Shown£sd10/-",expectedEnumCCVal: 0b0_1111000_0_01_01 )
            testFaceValue( denomIn: "VI", currIn: "LSD", valIn: "£1",    expectedStr: "Value Shown£sd£1",  expectedEnumCCVal: 0b1_1110000_0_01_01 )
            
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "1/2p",   expectedStr: "Value Shown£p½p",     expectedEnumCCVal: 0b00_0000000_1_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "1p",     expectedStr: "Value Shown£p1p",     expectedEnumCCVal: 0b00_0000001_0_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "1 1/2p", expectedStr: "Value Shown£p1½p",    expectedEnumCCVal: 0b00_0000001_1_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "10p",    expectedStr: "Value Shown£p10p",    expectedEnumCCVal: 0b00_0001010_0_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "99p",    expectedStr: "Value Shown£p99p",    expectedEnumCCVal: 0b00_1100011_0_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "£1",     expectedStr: "Value Shown£p£1",     expectedEnumCCVal: 0b00_1100100_0_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "£1.20",  expectedStr: "Value Shown£p£1.20",  expectedEnumCCVal: 0b00_1111000_0_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "£4.44",  expectedStr: "Value Shown£p£4.44",  expectedEnumCCVal: 0b11_0111100_0_10_01 )
            testFaceValue( denomIn: "VI", currIn: "DECIMAL", valIn: "£10.00", expectedStr: "Value Shown£p£10",
                   expectedEnumCCVal: 0b11_1110_1000_0_10_01 )
            
            testFaceValue( denomIn: "NVI", currIn: "DECIMAL", valIn: "FIRST",       expectedStr: "No Value Indicated£pFirst",
                   expectedEnumCCVal: 0b00_0000_0001_0_10_10 )
            testFaceValue( denomIn: "NVI", currIn: "DECIMAL", valIn: "SECOND",      expectedStr: "No Value Indicated£pSecond",
                   expectedEnumCCVal: 0b00_0000_0010_0_10_10 )
            testFaceValue( denomIn: "NVI", currIn: "DECIMAL", valIn: "FIRSTLARGE",  expectedStr: "No Value Indicated£pFirst Large",
                   expectedEnumCCVal: 0b00_0000_0011_0_10_10 )
            testFaceValue( denomIn: "NVI", currIn: "DECIMAL", valIn: "SECONDLARGE", expectedStr: "No Value Indicated£pSecond Large",
                   expectedEnumCCVal: 0b00_0000_0100_0_10_10 )
            
            testFaceValue( denomIn: "SI", currIn: "DECIMAL", valIn: "EUROPE",       expectedStr: "Service Inscribed£pEurope",
                   expectedEnumCCVal: 0b00_0000_0001_0_10_11 )
            testFaceValue( denomIn: "SI", currIn: "DECIMAL", valIn: "POSTCARD",     expectedStr: "Service Inscribed£pPostcard",
                   expectedEnumCCVal: 0b00_0000_0100_0_10_11 )
            testFaceValue( denomIn: "SI", currIn: "DECIMAL", valIn: "WORLD40G",     expectedStr: "Service Inscribed£pWorld 40g",
                   expectedEnumCCVal: 0b00_0000_0110_0_10_11 )
            testFaceValue( denomIn: "SI", currIn: "DECIMAL", valIn: "SPECIAL500G",  expectedStr: "Service Inscribed£pSpecial 500g",
                   expectedEnumCCVal: 0b00_0000_1000_0_10_11 )
        }
        
        // MARK: Fonts
        do {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",            enumIn: fonts.unset,       expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "MATTHEWS",        expectedStr: "Matthews",         enumIn: fonts.matthews,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "GARAMOND",        expectedStr: "Garamond",         enumIn: fonts.garamond,    expectedEnumCCVal: 2 )
            let e = fonts.reCreateFromCompactCode(val: 3)           // Out of range... e will be .unset
            let e1: fonts = fonts()  // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Gums
        do {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",            enumIn: gums.unset,               expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "GA",              expectedStr: "Gum Arabic",       enumIn: gums.ga,                  expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "GUMARABIC",       expectedStr: "Gum Arabic",       enumIn: gums.ga,                  expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "GUM-ARABIC",      expectedStr: "Gum Arabic",       enumIn: gums.ga,                  expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PVA",             expectedStr: "Polyvinyl Acetate",enumIn: gums.pva,                expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PVAC",            expectedStr: "Polyvinyl Acetate",enumIn: gums.pva,                expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PVAL",            expectedStr: "Polyvinyl Acetate",enumIn: gums.pva,                expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PVAD",            expectedStr: "PVA with Dextrin", enumIn: gums.pvad,                expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "SA",              expectedStr: "Self Adhesive",    enumIn: gums.selfAdhesive,        expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "SELFADHESIVE",    expectedStr: "Self Adhesive",    enumIn: gums.selfAdhesive,        expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "SELF-ADHESIVE",   expectedStr: "Self Adhesive",    enumIn: gums.selfAdhesive,        expectedEnumCCVal: 4 )
            let e = gums.reCreateFromCompactCode(val: 5)           // Out of range... e will be .unset
            let e1: gums = gums()  // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Heads
        do {
            testSimpleEnum( strIn: "UNSET",           expectedStr: "Unset",      enumIn: headTypes.unset,               expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "TYPEA1",          expectedStr: "Type A1",    enumIn: headTypes.typeA1,               expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "TYPE-A1",         expectedStr: "Type A1",    enumIn: headTypes.typeA1,               expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "TYPEA2",          expectedStr: "Type A2",    enumIn: headTypes.typeA2,               expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "TYPE-A2",         expectedStr: "Type A2",    enumIn: headTypes.typeA2,               expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "TYPEA3",          expectedStr: "Type A3",    enumIn: headTypes.typeA3,               expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "TYPE-A3",         expectedStr: "Type A3",    enumIn: headTypes.typeA3,               expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "TYPEB1",          expectedStr: "Type B1",    enumIn: headTypes.typeB1,              expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "TYPE-B1",         expectedStr: "Type B1",    enumIn: headTypes.typeB1,              expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "TYPEB2",          expectedStr: "Type B2",    enumIn: headTypes.typeB2,              expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "TYPE-B2",         expectedStr: "Type B2",    enumIn: headTypes.typeB2,              expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "TYPEB3",          expectedStr: "Type B3",    enumIn: headTypes.typeB3,              expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "TYPE-B3",         expectedStr: "Type B3",    enumIn: headTypes.typeB3,              expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "TYPEC",           expectedStr: "Type C",     enumIn: headTypes.typeC,               expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "TYPE-C",          expectedStr: "Type C",     enumIn: headTypes.typeC,               expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "TYPED",           expectedStr: "Type D",     enumIn: headTypes.typeD,               expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "TYPE-D",          expectedStr: "Type D",     enumIn: headTypes.typeD,               expectedEnumCCVal: 8 )
            let e = headTypes.reCreateFromCompactCode(val: 9)    // Out of range... e will be .unset
            let e1: headTypes = headTypes()         // Init sets to .unset
            XCTAssert(e==e1)
        }

        // MARK: Issue Date
        do {
            testDate(.createIssueDateFromUInts(day: 1, month: 1, year: 1970),
                     mask: StampCatDate.issueDateMask, decode: StampCatDate.reCreateIssueDateFromCompactCode,
                     expectedStr: "1970-1-1", expectedEnumCCVal: 0b00010000011_0001_00001)
            testDate(.createIssueDateFromUInts(day: 6, month: 6, year: 1967),
                     mask: StampCatDate.issueDateMask, decode: StampCatDate.reCreateIssueDateFromCompactCode,
                     expectedStr: "1967-6-6", expectedEnumCCVal: 0b00010000000_0110_00110)
            testDate(.createIssueDateFromUInts(day: 17, month: 9, year: 2199),
                     mask: StampCatDate.issueDateMask, decode: StampCatDate.reCreateIssueDateFromCompactCode,
                     expectedStr: "2199-9-17", expectedEnumCCVal: 0b00101101000_1001_10001)
            testDate(.createIssueDateFromUInts(day: 31, month: 12, year: 2023),
                     mask: StampCatDate.issueDateMask, decode: StampCatDate.reCreateIssueDateFromCompactCode,
                     expectedStr: "2023-12-31", expectedEnumCCVal: 0b00010111000_1100_11111)
        }
        
        // MARK: Withdrawal Date
        do {
            testDate(.createWithdrawalDateFromUInts(day: 2, month: 1, year: 1970),
                     mask: StampCatDate.withdrawalDateMask, decode: StampCatDate.reCreateWithdrawalDateFromCompactCode,
                     expectedStr: "1970-1-2", expectedEnumCCVal: 0b00010000011_0001_00010)
            testDate(.createWithdrawalDateFromUInts(day: 7, month: 6, year: 1967),
                     mask: StampCatDate.withdrawalDateMask, decode: StampCatDate.reCreateWithdrawalDateFromCompactCode,
                     expectedStr: "1967-6-7", expectedEnumCCVal: 0b00010000000_0110_00111)
            testDate(.createWithdrawalDateFromUInts(day: 18, month: 9, year: 2199),
                     mask: StampCatDate.withdrawalDateMask, decode: StampCatDate.reCreateWithdrawalDateFromCompactCode,
                     expectedStr: "2199-9-18", expectedEnumCCVal: 0b00101101000_1001_10010)
            testDate(.createWithdrawalDateFromUInts(day: 30, month: 12, year: 2023),
                     mask: StampCatDate.withdrawalDateMask, decode: StampCatDate.reCreateWithdrawalDateFromCompactCode,
                     expectedStr: "2023-12-30", expectedEnumCCVal: 0b00010111000_1100_11110)
        }
        
        // MARK: Papers
        do {
            testSimpleEnum( strIn: "UNSET",       expectedStr: "Unset",                           enumIn: papers.unset,    expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "ACP",         expectedStr: "Advanced Coated Paper",           enumIn: papers.acp,      expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "CONTRACTORS", expectedStr: "Contractors Paper",               enumIn: papers.contractors, expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "FCP",         expectedStr: "Flourescent Coated Paper",        enumIn: papers.fcp,      expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "LOWOBA",      expectedStr: "Low OBA Paper",                   enumIn: papers.lowoba,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "OCP",         expectedStr: "Original Coated Paper",           enumIn: papers.ocp,      expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "OFNP",        expectedStr: "OBA-free Non-phosphorised Paper", enumIn: papers.ofnp,     expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "OFNP-CREAM",  expectedStr: "Cream OBA-free Non-phosphorised Paper",
                                                                                                  enumIn: papers.ofnpCream,
                expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "OFPP",        expectedStr: "OBA-free Phosphorised Paper",     enumIn: papers.ofpp,     expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "PCP",         expectedStr: "Phosphor Coated Paper",           enumIn: papers.pcp,      expectedEnumCCVal: 9 )
            testSimpleEnum( strIn: "PCP1",        expectedStr: "Phosphor Coated Paper (dull)",    enumIn: papers.pcp1,     expectedEnumCCVal: 10 )
            testSimpleEnum( strIn: "PCP2",        expectedStr: "Phosphor Coated Paper (shiny)",   enumIn: papers.pcp2,     expectedEnumCCVal: 11 )
            testSimpleEnum( strIn: "POP",         expectedStr: "Post Office Paper",               enumIn: papers.pop,      expectedEnumCCVal: 12 )
            testSimpleEnum( strIn: "PPP",         expectedStr: "Preprinted Phosphor Paper",       enumIn: papers.ppp,      expectedEnumCCVal: 13 )
            let e = papers.reCreateFromCompactCode(val: 14)  // Out of range... e will be .unset
            let e1: papers = papers()       // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Perf Edges Style
        do {
            testPerfEdgesStyle(leftIn: "IMPERF", rightIn: "CUT", topIn: "TORN", bottomIn: "CUT", expectedStr: "ImperfCutTornCut", expectedEnumCCVal: 0b0000_1001_1011)
            testPerfEdgesStyle(leftIn: "CUT", rightIn: "IMPERF", topIn: "CUT", bottomIn: "TORN", expectedStr: "CutImperfCutTorn", expectedEnumCCVal: 0b0000_0110_1110)
            testPerfEdgesStyle(leftIn: "TORN", rightIn: "CUT", topIn: "IMPERF", bottomIn: "CUT", expectedStr: "TornCutImperfCut", expectedEnumCCVal: 0b0000_1011_1001)
            testPerfEdgesStyle(leftIn: "CUT", rightIn: "TORN", topIn: "CUT", bottomIn: "IMPERF", expectedStr: "CutTornCutImperf", expectedEnumCCVal: 0b0000_1110_0110)
        }
        
        // MARK: Perforations
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",         enumIn: perforations.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "P15x14",       expectedStr: "15x14",         enumIn: perforations.perf15x14,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "P15X14",       expectedStr: "15x14",         enumIn: perforations.perf15x14,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PERF15x14",    expectedStr: "15x14",         enumIn: perforations.perf15x14,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PERF15X14",    expectedStr: "15x14",         enumIn: perforations.perf15x14,    expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "P15x14E",      expectedStr: "15x14E",        enumIn: perforations.perf15x14E,   expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "P15X14E",      expectedStr: "15x14E",        enumIn: perforations.perf15x14E,   expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PERF15x14E",   expectedStr: "15x14E",        enumIn: perforations.perf15x14E,   expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PERF15X14E",   expectedStr: "15x14E",        enumIn: perforations.perf15x14E,   expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "P14x14",       expectedStr: "14x14",         enumIn: perforations.perf14x14,    expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "P14X14",       expectedStr: "14x14",         enumIn: perforations.perf14x14,    expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "PERF14x14",    expectedStr: "14x14",         enumIn: perforations.perf14x14,    expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "PERF14X14",    expectedStr: "14x14",         enumIn: perforations.perf14x14,    expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "P14x14E",      expectedStr: "14x14E",        enumIn: perforations.perf14x14E,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "P14X14E",      expectedStr: "14x14E",        enumIn: perforations.perf14x14E,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "PERF14x14E",   expectedStr: "14x14E",        enumIn: perforations.perf14x14E,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "PERF14X14E",   expectedStr: "14x14E",        enumIn: perforations.perf14x14E,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "P13x13",       expectedStr: "13x13",         enumIn: perforations.perf13x13,    expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "P13X13",       expectedStr: "13x13",         enumIn: perforations.perf13x13,    expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "PERF13x13",    expectedStr: "13x13",         enumIn: perforations.perf13x13,    expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "PERF13X13",    expectedStr: "13x13",         enumIn: perforations.perf13x13,    expectedEnumCCVal: 5 )
            
            let e = perforations.reCreateFromCompactCode(val: 6)         // Out of range... e will be .unset
            let e1: perforations = perforations()       // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Phosphor Layout
        do {
            testSimpleEnum( strIn: "UNSET",       expectedStr: "Unset",           enumIn: phLayouts.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "PB1L",        expectedStr: "1 Left",          enumIn: phLayouts.pbl1,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PB1LEFT",     expectedStr: "1 Left",          enumIn: phLayouts.pbl1,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PB1R",        expectedStr: "1 Right",         enumIn: phLayouts.pbr1,         expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PB1RIGHT",    expectedStr: "1 Right",         enumIn: phLayouts.pbr1,         expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "PB2",         expectedStr: "2 Bands",         enumIn: phLayouts.pb2,          expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "PB2SPLIT",    expectedStr: "2 Bands (Split)", enumIn: phLayouts.pb2Split,          expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "PB2-SPLIT",   expectedStr: "2 Bands (Split)", enumIn: phLayouts.pb2Split,          expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "PB2-INSETLR", expectedStr: "2 Bands (Inset LR)", enumIn: phLayouts.pb2InsetLR,          expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "PB2-SPLIT-INSETLR",
                            expectedStr: "2 Bands (Split and Inset LR)", enumIn: phLayouts.pb2SplitInsetLR,
                expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "PBC",         expectedStr: "Centre",          enumIn: phLayouts.cb,           expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "CB",          expectedStr: "Centre",          enumIn: phLayouts.cb,           expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "ALL-OVER",     expectedStr: "All Over",        enumIn: phLayouts.allOver,           expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "ALLOVER",    expectedStr: "All Over",        enumIn: phLayouts.allOver,           expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "NO-BANDS",    expectedStr: "No Bands",        enumIn: phLayouts.noBands,           expectedEnumCCVal: 9 )
            testSimpleEnum( strIn: "NOBANDS",     expectedStr: "No Bands",        enumIn: phLayouts.noBands,           expectedEnumCCVal: 9 )
//            testSimpleEnum( strIn: "NOTRELAVENT", expectedStr: "Not Relavent",    enumIn: phLayouts.notRelavent,           expectedEnumCCVal: 10 )
//            testSimpleEnum( strIn: "NOT-RELAVENT", expectedStr: "Not Relavent",   enumIn: phLayouts.notRelavent,           expectedEnumCCVal: 10 )
            let e = phLayouts.reCreateFromCompactCode(val: 10) // Out of range... e will be .unset
            let e1: phLayouts = phLayouts()                   // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Phosphor Screens
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",          enumIn: phScreens.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "DPI-150",      expectedStr: "150dpi",         enumIn: phScreens.dpi150,       expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "DPI-250",      expectedStr: "250dpi",         enumIn: phScreens.dpi250,       expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "DPI-150-250",  expectedStr: "150 and 250dpi", enumIn: phScreens.dpi150250,    expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "NOT-RELAVENT", expectedStr: "Not Relavent",   enumIn: phScreens.notRelavent,  expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "NOTRELAVENT", expectedStr: "Not Relavent",   enumIn: phScreens.notRelavent,  expectedEnumCCVal: 4 )
            let e = phScreens.reCreateFromCompactCode(val: 5) // Out of range... e will be .unset
            let e1: phScreens = phScreens()                   // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Phosphor Width
        // Legacy compact-code expectations intentionally retained pending the allocation review.
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",           enumIn: phWidths.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "4mm",          expectedStr: "4mm",             enumIn: phWidths.width4mm,     expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "4.5mm",        expectedStr: "4.5mm",           enumIn: phWidths.width45mm,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "7.5mm",          expectedStr: "7.5mm",             enumIn: phWidths.width75mm,     expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "8mm",          expectedStr: "8mm",             enumIn: phWidths.width8mm,     expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "9mm",          expectedStr: "9mm",             enumIn: phWidths.width9mm,     expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "9.5mm",        expectedStr: "9.5mm",           enumIn: phWidths.width95mm,    expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "13.5mm",        expectedStr: "13.5mm",           enumIn: phWidths.width135mm,    expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "ALL-OVER",     expectedStr: "All Over",        enumIn: phWidths.allOver,    expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "ALLOVER",      expectedStr: "All Over",        enumIn: phWidths.allOver,    expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "NOTRELAVENT",  expectedStr: "Not Relavent",    enumIn: phWidths.notRelavent,    expectedEnumCCVal: 9 )
            testSimpleEnum( strIn: "NOT-RELAVENT",  expectedStr: "Not Relavent",    enumIn: phWidths.notRelavent,    expectedEnumCCVal: 9 )
            let e = phWidths.reCreateFromCompactCode(val: 10)         // Out of range... e will be .unset
            let e1: phWidths = phWidths()       // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Portraits
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",           enumIn: portraits.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "PRE-EME",      expectedStr: "Pre EME",         enumIn: portraits.preEME,       expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PREEME",       expectedStr: "Pre EME",         enumIn: portraits.preEME,       expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "EME",          expectedStr: "EME",             enumIn: portraits.EME,          expectedEnumCCVal: 2 )
            let e = portraits.reCreateFromCompactCode(val: 6)         // Out of range... e will be .unset
            let e1: portraits = portraits()          // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        //MARK: Printers
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",           enumIn: printers.unset,        expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "BRADBURY",     expectedStr: "Bradbury",        enumIn: printers.bradbury,     expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "CARTOR",       expectedStr: "Cartor",          enumIn: printers.cartor,       expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "DELARUE",      expectedStr: "De La Rue",       enumIn: printers.delarue,      expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "ENSCHEDE",     expectedStr: "Enschede",        enumIn: printers.enschede,     expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "HARRISON",     expectedStr: "Harrison",        enumIn: printers.harrison,     expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "QUESTA",       expectedStr: "Questa",          enumIn: printers.questa,       expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "WADDINGTON",   expectedStr: "Waddington",      enumIn: printers.waddington,   expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "WALSALL",      expectedStr: "Walsall",         enumIn: printers.walsall,      expectedEnumCCVal: 8 )
            let e = printers.reCreateFromCompactCode(val: 9)         // Out of range... e will be .unset
            let e1: printers = printers()          // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Printing Methods
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",         enumIn: printingMethods.unset,         expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "EMBOSSED",     expectedStr: "Embossed",      enumIn: printingMethods.embossed,      expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "ENGRAVED",     expectedStr: "Engraved",      enumIn: printingMethods.engraved,      expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "LETTERPRESS",  expectedStr: "Letterpress",   enumIn: printingMethods.letterpress,   expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "LITHOGRAPHY",  expectedStr: "Lithography",   enumIn: printingMethods.lithography,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "LITHO",        expectedStr: "Lithography",   enumIn: printingMethods.lithography,   expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "GRAVURE",      expectedStr: "Photogravure",  enumIn: printingMethods.photogravure,  expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "PHOTOGRAVURE", expectedStr: "Photogravure",  enumIn: printingMethods.photogravure,  expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "EME",          expectedStr: "EME",           enumIn: printingMethods.eme,           expectedEnumCCVal: 6 )
            let e = printingMethods.reCreateFromCompactCode(val: 7)         // Out of range... e will be .unset
            let e1: printingMethods = printingMethods()          // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Regional Symbol Type
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",        enumIn: regionalSymbolTypes.unset,         expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "TYPE-1",       expectedStr: "Type 1",       enumIn: regionalSymbolTypes.type1,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "TYPE-2",       expectedStr: "Type 2",       enumIn: regionalSymbolTypes.type2,         expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "NOT-RELAVENT", expectedStr: "Not Relavent", enumIn: regionalSymbolTypes.notRelavent,   expectedEnumCCVal: 3 )
            let e = regionalSymbolTypes.reCreateFromCompactCode(val: 4)         // Out of range... e will be .unset
            let e1: regionalSymbolTypes = regionalSymbolTypes()          // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Security Codes
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",                  enumIn: securityCodes.unset,         expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "YES",          expectedStr: "Security Codes Present", enumIn: securityCodes.present,       expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "PRESENT",      expectedStr: "Security Codes Present", enumIn: securityCodes.present,       expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "NO",           expectedStr: "No Security Codes",      enumIn: securityCodes.notPresent,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "ABSENT",       expectedStr: "No Security Codes",      enumIn: securityCodes.notPresent,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "NOT-RELAVENT", expectedStr: "Not Relavent",           enumIn: securityCodes.notRelavent,    expectedEnumCCVal: 3 )
            let e = securityCodes.reCreateFromCompactCode(val: 4)         // Out of range... e will be .unset
            let e1: securityCodes = securityCodes()          // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Screened Values
        do {
            testSimpleEnum( strIn: "UNSET",         expectedStr: "Unset",             enumIn: screenedValues.unset,         expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "SCREENED",      expectedStr: "Screened",          enumIn: screenedValues.screened,      expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "NOTSCREENED",   expectedStr: "Not Screened",      enumIn: screenedValues.notScreened,   expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "NOT-SCREENED",  expectedStr: "Not Screened",      enumIn: screenedValues.notScreened,   expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "NOT-RELAVENT",  expectedStr: "Not Relavent",      enumIn: screenedValues.notRelavent,   expectedEnumCCVal: 3 )
            let e = screenedValues.reCreateFromCompactCode(val: 4) // Out of range... e will be .unset
            let e1: screenedValues = screenedValues()              // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Sizes
        // Legacy compact-code expectations intentionally retained pending the allocation review.
        do {
            testSimpleEnum( strIn: "UNSET",                expectedStr: "Unset",             enumIn: sizes.unset,           expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "SZ20x24",              expectedStr: "20x24mm",           enumIn: sizes.sz20x24,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "Sz20x24",              expectedStr: "20x24mm",           enumIn: sizes.sz20x24,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "SZ21x24",              expectedStr: "20x24mm",           enumIn: sizes.sz20x24,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "Sz21x24",              expectedStr: "20x24mm",           enumIn: sizes.sz20x24,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "SZ24x20",              expectedStr: "24x20mm",           enumIn: sizes.sz24x20,         expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "Sz24x20",              expectedStr: "24x20mm",           enumIn: sizes.sz24x20,         expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "SZ29x34",              expectedStr: "29½x34½mm",         enumIn: sizes.sz29x34,         expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "Sz29x34",              expectedStr: "29½x34½mm",         enumIn: sizes.sz29x34,         expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "SZ29x40",              expectedStr: "29½x40mm",          enumIn: sizes.sz29x40,         expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "Sz29x40",              expectedStr: "29½x40mm",          enumIn: sizes.sz29x40,         expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "SZ24x24",              expectedStr: "24x24mm",           enumIn: sizes.sz24x24,         expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "Sz24x24",              expectedStr: "24x24mm",           enumIn: sizes.sz24x24,         expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "SZ29x24",              expectedStr: "29½x24mm",          enumIn: sizes.sz29x24,         expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "Sz29x24",              expectedStr: "29½x24mm",          enumIn: sizes.sz29x24,         expectedEnumCCVal: 6 )
            testSimpleEnum( strIn: "SZ38x30",              expectedStr: "38½x30mm",          enumIn: sizes.sz38x30,         expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "Sz38x30",              expectedStr: "38½x30mm",          enumIn: sizes.sz38x30,         expectedEnumCCVal: 7 )
            testSimpleEnum( strIn: "SZ30x35",              expectedStr: "30x35½mm",          enumIn: sizes.sz30x35,         expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "Sz30x35",              expectedStr: "30x35½mm",          enumIn: sizes.sz30x35,         expectedEnumCCVal: 8 )
            testSimpleEnum( strIn: "SZ59x65",              expectedStr: "59x65mm",           enumIn: sizes.sz59x65,         expectedEnumCCVal: 9 )
            testSimpleEnum( strIn: "Sz59x65",              expectedStr: "59x65mm",           enumIn: sizes.sz59x65,         expectedEnumCCVal: 9 )
            let e = sizes.reCreateFromCompactCode(val: 10)         // Out of range... e will be .unset
            let e1: sizes = sizes()          // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Source Layout
        // TODO: Implement this if we do CompactCoding for Sources
        // TODO: *****************
        
        // MARK: Source List
        // TODO: Implement this if we do CompactCoding for SourceLists
        // TODO: *****************

        
        // MARK: Value Position Horizontal
        do {
            testSimpleEnum( strIn: "UNSET",     expectedStr: "Unset",  enumIn: valuePositionsHorizontal.unset,           expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "LEFT",      expectedStr: "Left",   enumIn: valuePositionsHorizontal.left,            expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "MIDDLE",    expectedStr: "Middle", enumIn: valuePositionsHorizontal.middle,          expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "RIGHT",     expectedStr: "Right",  enumIn: valuePositionsHorizontal.right,           expectedEnumCCVal: 3 )
            let e = valuePositionsHorizontal.reCreateFromCompactCode(val: 4)                 // Out of range... e will be .unset
            let e1: valuePositionsHorizontal = valuePositionsHorizontal()   // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Value Position Vertical
        do {
            testSimpleEnum( strIn: "UNSET",     expectedStr: "Unset",  enumIn: valuePositionsVertical.unset,           expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "HIGH",      expectedStr: "High",   enumIn: valuePositionsVertical.high,            expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "MIDDLE",    expectedStr: "Middle", enumIn: valuePositionsVertical.middle,          expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "LOW",       expectedStr: "Low",    enumIn: valuePositionsVertical.low,             expectedEnumCCVal: 3 )
            let e = valuePositionsVertical.reCreateFromCompactCode(val: 4)                 // Out of range... e will be .unset
            let e1: valuePositionsVertical = valuePositionsVertical()   // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Value Shape
        do {
            testSimpleEnum( strIn: "UNSET",         expectedStr: "Unset",           enumIn: valueShapes.unset,         expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "THICK",         expectedStr: "Thick",           enumIn: valueShapes.thick,         expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "THIN",          expectedStr: "Thin",            enumIn: valueShapes.thin,          expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "LARGE",         expectedStr: "Large",            enumIn: valueShapes.large,          expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "NOT-RELAVENT",  expectedStr: "Not Relavent",    enumIn: valueShapes.notRelavent,          expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "NOTRELAVENT",   expectedStr: "Not Relavent",    enumIn: valueShapes.notRelavent,          expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "NORMAL", expectedStr: "Normal", enumIn: valueShapes.normal, expectedEnumCCVal: 5 )
            let e = valueShapes.reCreateFromCompactCode(val: 6)         // Out of range... e will be .unset
            let e1: valueShapes = valueShapes()   // Init sets to .unset
            XCTAssert(e==e1)
        }
        
        // MARK: Varnishes
        do {
            testSimpleEnum( strIn: "UNSET",        expectedStr: "Unset",            enumIn: varnishes.unset,      expectedEnumCCVal: 0 )
            testSimpleEnum( strIn: "NONE",         expectedStr: "No Varnish",       enumIn: varnishes.none,       expectedEnumCCVal: 1 )
            testSimpleEnum( strIn: "ALLOVER",      expectedStr: "All Over Varnish", enumIn: varnishes.allOver,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "ALL-OVER",     expectedStr: "All Over Varnish", enumIn: varnishes.allOver,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "AllOver",      expectedStr: "All Over Varnish", enumIn: varnishes.allOver,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "All-Over",     expectedStr: "All Over Varnish", enumIn: varnishes.allOver,    expectedEnumCCVal: 2 )
            testSimpleEnum( strIn: "UNDERPB-2MM",  expectedStr: "2mm Under Bands",  enumIn: varnishes.underPB2mm, expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "UnderPB-2mm",  expectedStr: "2mm Under Bands",  enumIn: varnishes.underPB2mm, expectedEnumCCVal: 3 )
            testSimpleEnum( strIn: "UNDERPB-4MM",  expectedStr: "4mm Under Bands",  enumIn: varnishes.underPB4mm, expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "UnderPB-4mm",  expectedStr: "4mm Under Bands",  enumIn: varnishes.underPB4mm, expectedEnumCCVal: 4 )
            testSimpleEnum( strIn: "NOT-RELAVENT", expectedStr: "Not Relavent",     enumIn: varnishes.notRelavent, expectedEnumCCVal: 5 )
            testSimpleEnum( strIn: "NOTRELAVENT",  expectedStr: "Not Relavent",     enumIn: varnishes.notRelavent, expectedEnumCCVal: 5 )
            let e = valueShapes.reCreateFromCompactCode(val: 6)         // Out of range... e will be .unset
            let e1: valueShapes = valueShapes()   // Init sets to .unset
            XCTAssert(e==e1)
        }
    }

    func testFeatures1CompactCoding() {
        var occupied: UInt64 = 0

        func check<Field: EnumAccessible>(_ type: Field.Type) where Field.T == Field {
            let mask = type.mask
            XCTAssertEqual(occupied & mask, 0, "Overlapping mask for \(type)")
            occupied |= mask
            for value in type.allCases {
                for initial in [UInt64.min, UInt64.max] {
                    var word = initial
                    word.setBits(mask: mask, newValue: value.getOrdinalValue)
                    XCTAssertEqual(word & ~mask, initial & ~mask)
                    let code = word.getBits(mask: mask)
                    XCTAssertEqual(code, value.getOrdinalValue, "\(type).\(value)")
                    XCTAssertEqual(type.reCreateFromCompactCode(val: code), value)
                }
            }
        }

        check(gums.self)
        check(papers.self)
        check(phLayouts.self)
        check(phInks.self)
        check(phWidths.self)
        check(printers.self)
        check(printingMethods.self)
    }

    func testPhosphorInkMappings() {
        XCTAssertEqual(phInks.createEnum(from: "UNSET"), .unset)
        for testCase in phosphorInkTestCases {
            let value = phInks.createEnum(from: testCase.input)
            XCTAssertEqual(value, testCase.value, testCase.input)
            XCTAssertEqual(value.rawValue, testCase.description, testCase.input)
            XCTAssertEqual(value.description, testCase.description, testCase.input)
        }
        XCTAssertEqual(Set(phosphorInkTestCases.map { $0.value }), Set(phInks.allCases.filter { $0 != .unset }))
        XCTAssertEqual(phInks.allCases.count, 15)
        for value in phInks.allCases {
            XCTAssertEqual(phInks.createEnum(from: value.description), value)
        }
        for token in rejectedPhosphorInkTokens {
            XCTAssertEqual(phInks.createEnum(from: token), .unset, token)
        }
        XCTAssertNotEqual(phInks.violetBlue, .violet2Blue)
        XCTAssertNotEqual(phInks.violet2Blue, .violet2BlueBright)
        XCTAssertNotEqual(phInks.violetGreenYellow, .greenYellow)
        XCTAssertNotEqual(phInks.none, .notRelavent)
        XCTAssertNotEqual(phInks.none, .unset)
    }

    func testSourceClassMappings() {
        let mappings: [(input: String, expected: sourceClasses, label: String)] = [
            ("UNSET", .unset, "Unset"),
            ("BARCODE", .barcode, "Barcode"),
            ("COUNTER", .counter, "Counter"),
            ("MINIATURE", .miniature, "Miniature"),
            ("STITCHED", .stitched, "Stitched"),
            ("WINDOW", .window, "Window")
        ]

        XCTAssertEqual(sourceClasses(), .unset)
        XCTAssertEqual(sourceClasses.createEnum(from: ""), .unset)
        XCTAssertEqual(sourceClasses.createEnum(from: "UNKNOWN"), .unset)
        XCTAssertEqual(Set(mappings.map { $0.expected }), Set(sourceClasses.allCases))
        for mapping in mappings {
            let value = sourceClasses.createEnum(from: mapping.input)
            XCTAssertEqual(value, mapping.expected, mapping.input)
            XCTAssertEqual(value.rawValue, mapping.label)
            XCTAssertEqual(value.description, mapping.label)
            XCTAssertEqual(value.isSet(), mapping.expected != .unset)
        }
    }

    func testSourceTypeMappings() {
        let mappings: [(input: String, expected: sourceTypes, label: String)] = [
            ("UNSET", .unset, "Unset"),
            ("BOOKLET", .bookletPane, "Booklet Pane"),
            ("COIL", .coil, "Coil"),
            ("MULTIVALUEBOOKLET", .multiValueBookletPane, "MultiValue Booklet Pane"),
            ("MULTIVALUECOIL", .multiValueCoil, "MultiValue Coil"),
            ("MVBOOKLET", .multiValueBookletPane, "MultiValue Booklet Pane"),
            ("MVCOIL", .multiValueCoil, "MultiValue Coil"),
            ("PRESTIGEBOOKLET", .prestigeBookletPane, "Prestige Booklet Pane"),
            ("SHEET", .sheet, "Sheet")
        ]

        XCTAssertEqual(sourceTypes(), .unset)
        XCTAssertEqual(sourceTypes.createEnum(from: ""), .unset)
        XCTAssertEqual(sourceTypes.createEnum(from: "UNKNOWN"), .unset)
        // Defaults is an internal compiler record, not an input source type.
        XCTAssertEqual(sourceTypes.createEnum(from: "DEFAULTS"), .unset)
        XCTAssertEqual(Set(mappings.map { $0.expected }), Set(sourceTypes.allCases).subtracting([.defaults]))
        for mapping in mappings {
            let value = sourceTypes.createEnum(from: mapping.input)
            XCTAssertEqual(value, mapping.expected, mapping.input)
            XCTAssertEqual(value.rawValue, mapping.label)
            XCTAssertEqual(value.description, mapping.label)
            XCTAssertEqual(value.isSet(), mapping.expected != .unset)
        }
    }

    func testDSLReconciliationAliases() throws {
        let cases: [(String, EnumAccessibleFieldID)] = [
            ("BACKPRINT", .backPrint), ("DOP", .dop),
            ("ELLIPTICALPERFTYPE", .ellipticalPerfType),
            ("REGIONALSYMBOLTYPE", .regionalSymbolType),
            ("SCREENED-VALUE", .screenedValue), ("SECURITYCODES", .securityCode)
        ]
        for (keyword, field) in cases {
            for alias in ["NOTRELAVENT", "NOT-RELAVENT"] {
                let input = "\(keyword) \(alias)"
                let record = try compileStampTestDSL(stampAttributeTestDSL(input)).requireSingleRecord()
                XCTAssertEqual(record.getFieldValueAsStringFromEnum(field: field), "Not Relavent", input)
            }
        }
        for alias in ["PREEME", "PRE-EME"] {
            let record = try compileStampTestDSL(stampAttributeTestDSL("PORTRAIT \(alias)")).requireSingleRecord()
            XCTAssertEqual(record.portrait, .preEME, alias)
        }
        let colours: [(String, StampColour)] = [
            ("BlueBlack", .colour(.blueBlack)), ("SapphireBlue", .colour(.sapphireBlue))
        ]
        for (alias, expected) in colours {
            XCTAssertEqual(StampColour.createColourFromString(from: alias), expected)
            let record = try compileStampTestDSL(stampAttributeTestDSL("COLOUR \(alias)")).requireSingleRecord()
            XCTAssertEqual(record.colour, expected, alias)
        }
    }

}


// Canonical designations and documented aliases, with expected display values.
let phosphorInkTestCases: [(input: String, value: phInks, description: String)] = [
    ("BLUE-GREEN", .blueGreen, "Blue-Green"),
    ("B1", .blueGreen, "Blue-Green"),
    ("PH-B1", .blueGreen, "Blue-Green"),
    ("BLUE", .blue, "Blue"),
    ("B2", .blue, "Blue"),
    ("PH-B2", .blue, "Blue"),
    ("VIOLET", .violet, "Violet"),
    ("B3", .violet, "Violet"),
    ("PH-B3", .violet, "Violet"),
    ("SA", .violet, "Violet"),
    ("VIOLET-FAINT", .violetFaint, "Violet-Faint"),
    ("PH-A", .violetFaint, "Violet-Faint"),
    ("NPI", .violetFaint, "Violet-Faint"),
    ("A", .violetFaint, "Violet-Faint"),
    ("VIOLET-Y", .violetYellow, "Violet-Y"),
    ("AY", .violetYellow, "Violet-Y"),
    ("PH-C", .violetYellow, "Violet-Y"),
    ("C", .violetYellow, "Violet-Y"),
    ("VIOLET-YG", .violetYellowGreen, "Violet-YG"),
    ("AY2", .violetYellowGreen, "Violet-YG"),
    ("VIOLET-GY", .violetGreenYellow, "Violet-GY"),
    ("AY3", .violetGreenYellow, "Violet-GY"),
    ("VIOLET2-Y", .violet2Yellow, "Violet2-Y"),
    ("A2Y", .violet2Yellow, "Violet2-Y"),
    ("VIOLET-B", .violetBlue, "Violet-B"),
    ("AB", .violetBlue, "Violet-B"),
    ("VIOLET2-B", .violet2Blue, "Violet2-B"),
    ("A2B", .violet2Blue, "Violet2-B"),
    ("VIOLET2-B-BRIGHT", .violet2BlueBright, "Violet2-B-Bright"),
    ("GREEN-YELLOW", .greenYellow, "Green-Yellow"),
    ("JET", .greenYellow, "Green-Yellow"),
    ("NOT-RELAVENT", .notRelavent, "Not Relavent"),
    ("NOTRELAVENT", .notRelavent, "Not Relavent"),
    ("NONE", .none, "None")
]

// Former ambiguous or unsupported designations are not silently reinterpreted.
let rejectedPhosphorInkTokens = [
    "GREEN", "YELLOW", "YELLOWGREEN", "YELLOW-GREEN", "LIGHTBLUE",
    "LIGHT-BLUE", "PH-D", "PH-D2", "LIGHTBLUE-AFTERGLOW", "D", "D2",
    "GREENISHYELLOW", "GREENISH-YELLOW", "VIOLET2-B-DULL", "PINK"
]
