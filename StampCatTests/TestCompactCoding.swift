import XCTest
@testable import StampCat

final class TestCompactCoding: XCTestCase {
    private func decode(_ code: String) -> StampRecord {
        StampRecord.createStampItemRecordFromCompactCode(code: code)
    }

    private func roundTrip(_ stamp: StampRecord) -> StampRecord {
        decode(stamp.getCompactCodedRepresentation(form: .full))
    }

    // Record equality has a different purpose. Compare the compact fields explicitly.
    private func checkFields(_ original: StampRecord, _ decoded: StampRecord,
                             file: StaticString = #filePath, line: UInt = #line) {
        func check<T: Equatable>(_ key: KeyPath<StampRecord, T>, _ name: String) {
            XCTAssertEqual(decoded[keyPath: key], original[keyPath: key], name, file: file, line: line)
        }
        check(\.denomination, "denomination")
        check(\.faceValue, "faceValue")
        check(\.country, "country")
        check(\.colour, "colour")
        check(\.issueDate, "issueDate")
        check(\.withdrawalDate, "withdrawalDate")
        check(\.barCodeDate, "barCodeDate")
        check(\.gum, "gum")
        check(\.paper, "paper")
        check(\.phLayout, "phLayout")
        check(\.phInk, "phInk")
        check(\.phWidth, "phWidth")
        check(\.printer, "printer")
        check(\.printingMethod, "printingMethod")
        check(\.backPrint, "backPrint")
        check(\.ellipticalPerfType, "ellipticalPerfType")
        check(\.perforation, "perforation")
        check(\.portrait, "portrait")
        check(\.securityCode, "securityCode")
        check(\.size, "size")
        check(\.varnish, "varnish")
        check(\.dop, "dop")
        check(\.font, "font")
        check(\.headType, "headType")
        check(\.perfEdgesStyle, "perfEdgesStyle")
        check(\.phScreen, "phScreen")
        check(\.regionalSymbolType, "regionalSymbolType")
        check(\.screenedValue, "screenedValue")
        check(\.valuePositionHorizontal, "valuePositionHorizontal")
        check(\.valuePositionVertical, "valuePositionVertical")
        check(\.valueShape, "valueShape")
    }

    func testUnsetColourHasOneCode() {
        let colours = [StampColour(), StampColour.colour(.unset)]
        XCTAssertEqual(Set(colours).count, 1)
        XCTAssertNotEqual(colours[0], .colour(.blue))
        for colour in colours {
            XCTAssertFalse(colour.isSet())
            XCTAssertEqual(colour.compactCodedValue, 0)
            var stamp = StampRecord()
            stamp.colour = colour
            XCTAssertEqual(stamp.getCompactCodedRepresentation(form: .full), "0 . 0 . 0 . 0 . 0")
            guard case .unset(let label) = roundTrip(stamp).colour else {
                return XCTFail("Zero must decode to StampColour.unset")
            }
            XCTAssertEqual(label, gUnset)
        }
    }

    func testEmptyStamp() {
        let empty = StampRecord()
        checkFields(empty, roundTrip(empty))
    }

    private func checkCases<T: CaseIterable & Equatable>(_ key: WritableKeyPath<StampRecord, T>,
                                                         file: StaticString = #filePath, line: UInt = #line) {
        var codes = Set<String>()
        let lost = T.allCases.filter { value in
            var stamp = StampRecord()
            stamp[keyPath: key] = value
            let code = stamp.getCompactCodedRepresentation(form: .full)
            XCTAssertTrue(codes.insert(code).inserted, "Duplicate code for \(T.self).\(value)", file: file, line: line)
            return decode(code)[keyPath: key] != value
        }
        XCTAssertTrue(lost.isEmpty, "\(T.self) lost \(lost)", file: file, line: line)
    }

    func testIndividualFields() {
        checkCases(\.country)
        checkCases(\.gum)
        checkCases(\.paper)
        checkCases(\.phLayout)
        checkCases(\.phInk)
        checkCases(\.phWidth)
        checkCases(\.printer)
        checkCases(\.printingMethod)
        checkCases(\.backPrint)
        checkCases(\.ellipticalPerfType)
        checkCases(\.perforation)
        checkCases(\.securityCode)
        checkCases(\.size)
        for name in colourNames.allCases {
            var stamp = StampRecord()
            stamp.colour = .colour(name)
            XCTAssertEqual(roundTrip(stamp).colour, stamp.colour)
        }
    }

    func testA2BVarietiesHaveDistinctCompactCodes() {
        var standard = StampRecord()
        standard.phInk = .violet2Blue
        var bright = standard
        bright.phInk = .violet2BlueBright
        XCTAssertNotEqual(standard.getCompactCodedRepresentation(form: .full),
                          bright.getCompactCodedRepresentation(form: .full))
        XCTAssertEqual(roundTrip(standard).phInk, .violet2Blue)
        XCTAssertEqual(roundTrip(bright).phInk, .violet2BlueBright)
    }

    func testDenominationWithoutFaceValue() {
        checkCases(\.denomination)
    }

    func testPortraitAndVarnish() {
        checkCases(\.portrait)
        checkCases(\.varnish)
    }

    func testProductionVariants() {
        checkCases(\.dop)
        checkCases(\.font)
        checkCases(\.headType)
        checkCases(\.phScreen)
        checkCases(\.regionalSymbolType)
        checkCases(\.screenedValue)
        checkCases(\.valuePositionHorizontal)
        checkCases(\.valuePositionVertical)
        checkCases(\.valueShape)
    }

    func testPerforationEdges() {
        var lost = 0
        for code in UInt64(0)...255 {
            var stamp = StampRecord()
            stamp.perfEdgesStyle = PerfEdgesStyle.reCreateFromCompactCode(val: code)
            XCTAssertEqual(stamp.perfEdgesStyle.compactCodedPerfEdgesStyle, code)
            if roundTrip(stamp).perfEdgesStyle != stamp.perfEdgesStyle { lost += 1 }
        }
        XCTAssertEqual(lost, 0, "Perforation edge combinations lost")
    }

    func testFifthWordPreservesSize() {
        XCTAssertEqual(decode("0 . 0 . 0 . 900 . 0").size, .sz59x65)
    }

    private func example() -> StampRecord {
        var stamp = StampRecord()
        stamp.denomination = .vi
        stamp.faceValue = .viValue(.decimal(decimalValue(pounds: 0, pence: 50, halfPenny: false)))
        stamp.country = .greatBritain
        stamp.colour = .colour(.blue)
        stamp.issueDate = .createIssueDateFromUInts(day: 1, month: 1, year: 1970)
        stamp.withdrawalDate = .createWithdrawalDateFromUInts(day: 30, month: 12, year: 2023)
        stamp.barCodeDate = .createBarCodeDateFromUInts(day: 15, month: 6, year: 2023)
        stamp.gum = .ga
        stamp.paper = .acp
        stamp.phLayout = .pbl1
        stamp.phInk = .none
        stamp.phWidth = .notRelavent
        stamp.printer = .bradbury
        stamp.printingMethod = .embossed
        stamp.backPrint = .letterD
        stamp.ellipticalPerfType = .rugbyBall
        stamp.perforation = .perf15x14
        stamp.securityCode = .present
        stamp.size = .sz59x65
        return stamp
    }

    func testKnownCompactCodes() {
        // Independently calculated words: 558665, 103810489554896417, 9236617, 37929.
        let code = "28p9 . 5MPNspUgox . zf29 . 9gF"
        let stamp = example()
        checkFields(stamp, decode(code))
        let words = stamp.getCompactCodedRepresentation(form: .full).components(separatedBy: " . ")
        XCTAssertEqual(words.prefix(4).joined(separator: " . "), code)
    }

    func testAllFieldsTogether() {
        var stamp = example()
        stamp.portrait = .preEME
        stamp.varnish = .allOver
        stamp.dop = .dopU
        stamp.font = .matthews
        stamp.headType = .typeA1
        stamp.perfEdgesStyle.left = .cut
        stamp.perfEdgesStyle.right = .torn
        stamp.perfEdgesStyle.top = .imperf
        stamp.perfEdgesStyle.bottom = .torn
        stamp.phScreen = .dpi150
        stamp.regionalSymbolType = .type1
        stamp.screenedValue = .screened
        stamp.valuePositionHorizontal = .left
        stamp.valuePositionVertical = .high
        stamp.valueShape = .thick
        // Word 4 includes portrait and varnish. Word 5 includes edges 0x76 and all variants.
        let known = "28p9 . 5MPNspUgox . zf29 . FkF . lkKMF"
        XCTAssertEqual(stamp.getCompactCodedRepresentation(form: .full), known)
        checkFields(stamp, decode(known))
        checkFields(stamp, roundTrip(stamp))
    }

    func testMaskCapacity() {
        func check<T: CaseIterable & CompactCodeableEnum>(_ type: T.Type, _ mask: UInt64) where T.T == T {
            let count = UInt64(type.allCases.count)
            XCTAssertLessThanOrEqual(count - 1, mask >> mask.trailingZeroBitCount, "\(type)")
            for bad in [count, UInt64.max] {
                XCTAssertEqual(type.reCreateFromCompactCode(val: bad), type.allCases.first!, "\(type)")
            }
        }
        check(denominations.self, denominations.mask)
        check(currencies.self, currencies.mask)
        check(NVIValues.self, FaceValue.mask)
        check(SIValues.self, FaceValue.mask)
        check(countries.self, countries.mask)
        check(colourNames.self, StampColour.mask)
        for mask in [perfLeft.mask, perfRight.mask, perfTop.mask, perfBottom.mask] {
            check(onePerfEdgeStyle.self, mask)
        }
        check(gums.self, gums.mask)
        check(papers.self, papers.mask)
        check(phLayouts.self, phLayouts.mask)
        check(phInks.self, phInks.mask)
        check(phWidths.self, phWidths.mask)
        check(printers.self, printers.mask)
        check(printingMethods.self, printingMethods.mask)
        check(backPrints.self, backPrints.mask)
        check(ellipticalPerfTypes.self, ellipticalPerfTypes.mask)
        check(perforations.self, perforations.mask)
        check(portraits.self, portraits.mask)
        check(securityCodes.self, securityCodes.mask)
        check(sizes.self, sizes.mask)
        check(varnishes.self, varnishes.mask)
        check(dops.self, dops.mask)
        check(fonts.self, fonts.mask)
        check(headTypes.self, headTypes.mask)
        check(phScreens.self, phScreens.mask)
        check(regionalSymbolTypes.self, regionalSymbolTypes.mask)
        check(screenedValues.self, screenedValues.mask)
        check(valuePositionsHorizontal.self, valuePositionsHorizontal.mask)
        check(valuePositionsVertical.self, valuePositionsVertical.mask)
        check(valueShapes.self, valueShapes.mask)
    }

    func testSourceFieldsUseNoStampBits() {
        XCTAssertEqual(sourceClasses.mask, 0)
        XCTAssertEqual(sourceTypes.mask, 0)
    }

    func testMaskOverlap() {
        func check(_ masks: [UInt64], line: UInt = #line) {
            var used: UInt64 = 0
            for mask in masks {
                XCTAssertNotEqual(mask, 0, line: line)
                XCTAssertEqual(used & mask, 0, "Overlapping mask \(String(mask, radix: 16))", line: line)
                let bits = mask >> mask.trailingZeroBitCount
                XCTAssertEqual(bits & (bits &+ 1), 0, "Non-contiguous mask", line: line)
                used |= mask
            }
        }
        let parts = [denominations.mask, currencies.mask, halfPenny.mask, FaceValue.mask]
        check(parts)
        XCTAssertEqual(parts.reduce(0, |), FaceValue.fullMask)
        check([FaceValue.fullMask, countries.mask, StampColour.mask])
        check([scDay.mask, scMonth.mask, scYear.mask])
        XCTAssertEqual(scYear.mask.nonzeroBitCount, 11)
        XCTAssertEqual(scDay.mask | scMonth.mask | scYear.mask, 0xFFFFF)
        let dates = [StampCatDate.issueDateMask, StampCatDate.withdrawalDateMask, StampCatDate.barCodeDateMask]
        check(dates)
        XCTAssertEqual(dates.map(\.nonzeroBitCount), [20, 20, 20])
        XCTAssertEqual(dates.reduce(0, |), (UInt64(1) << 60) - 1)
        check([gums.mask, papers.mask, phLayouts.mask, phInks.mask, phWidths.mask, printers.mask, printingMethods.mask])
        check([backPrints.mask, ellipticalPerfTypes.mask, perforations.mask, portraits.mask,
               securityCodes.mask, sizes.mask, varnishes.mask])
        check([perfLeft.mask, perfRight.mask, perfTop.mask, perfBottom.mask])
        let variants = [dops.mask, fonts.mask, headTypes.mask, PerfEdgesStyle.mask, phScreens.mask,
                        regionalSymbolTypes.mask, screenedValues.mask, valuePositionsHorizontal.mask,
                        valuePositionsVertical.mask, valueShapes.mask]
        check(variants)
        XCTAssertEqual(variants.reduce(0, |), 0x7FFF_FFFF, "Production variants must fill bits 0–30")
    }

    private func checkFace(_ face: FaceValue, _ denomination: denominations,
                           file: StaticString = #filePath, line: UInt = #line) {
        var stamp = StampRecord()
        stamp.denomination = denomination
        stamp.faceValue = face
        let result = roundTrip(stamp)
        XCTAssertEqual(result.denomination, denomination, file: file, line: line)
        XCTAssertEqual(result.faceValue, face, file: file, line: line)
    }

    func testBoundaryValues() {
        for n in 0...1023 {
            for half in [false, true] {
                checkFace(.viValue(.decimal(decimalValue(pounds: n / 100, pence: n % 100, halfPenny: half))), .vi)
                checkFace(.viValue(.lsd(lsdValue(pounds: n / 240, shillings: n % 240 / 12,
                                                pence: n % 12, halfPenny: half))), .vi)
            }
        }
        for v in NVIValues.allCases { checkFace(.nviValue(v), .nvi) }
        for v in SIValues.allCases { checkFace(.siValue(v), .si) }
    }

    func testTenPoundStamp() {
        XCTAssertEqual(FaceValue.mask, 0x3FF << 5)
        var stamp = example()
        stamp.faceValue = .viValue(.decimal(decimalValue(pounds: 10, pence: 0)))
        XCTAssertEqual(stamp.faceValue.checkedCompactCode, (1000 << 5) | 9)
        checkFields(stamp, roundTrip(stamp))
    }

    func testFaceValueOverflow() {
        var stamp = example()
        let invalid: [CurrencyVal] = [
            .decimal(decimalValue(pounds: 10, pence: 24)),
            .decimal(decimalValue(s: "1024p")),
            .lsd(lsdValue(pounds: 4, shillings: 5, pence: 4)),
            .decimal(decimalValue(pounds: Int.max, pence: 0)),
            .decimal(decimalValue(pounds: -1, pence: 0))
        ]
        for value in invalid {
            stamp.faceValue = .viValue(value)
            XCTAssertNil(stamp.faceValue.checkedCompactCode)
            XCTAssertTrue(stamp.getCompactCodedRepresentation(form: .full).isEmpty)
        }
        // Reject a former high-pence bit instead of decoding 1024p as zero.
        let extended = (UInt64(1) << 26) | 9
        XCTAssertNil(StampRecord.decodeCompactCode(extended.encode64() + " . 0 . 0 . 0"))
    }

    func testStandaloneDenominationDoesNotInventFaceValue() {
        for value in denominations.allCases {
            var stamp = StampRecord()
            stamp.denomination = value
            checkFields(stamp, roundTrip(stamp))
        }
    }

    func testInvalidCompactCodes() {
        // A rejected input must not manufacture values or shift words into other fields.
        for code in ["", " . . ", "0 . . 1 . 0", "0 . 0 . . 1", "0 . 0 . : . 0",
                     "0.0.-----------.0", "0.0.000000000000.0", "0.0.1 1.0",
                     "0.0.0.0.0.0", "0.0.0.", "0.0.é.0"] {
            XCTAssertNil(StampRecord.decodeCompactCode(code), code)
            let stamp = decode(code)
            XCTAssertEqual(stamp.gum, .unset, code)
            XCTAssertEqual(stamp.paper, .unset, code)
            XCTAssertFalse(stamp.issueDate.isSet(), code)
        }
    }
}
