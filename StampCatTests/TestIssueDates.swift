//
//  TestDates.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 10/06/2023.
//

import XCTest

@testable import StampCat

final class TestDates: XCTestCase {

    func testDates() -> Void {
        let previousRunningTests = gRunningTests
        gRunningTests = true
        defer { gRunningTests = previousRunningTests }
        
        func t(s:String){
            do {
                try ssDBFactory.initStampSourcesFactory()
                try ssDB = SourceStore( recordsCollection: ssDBFactory.createSourceRecordsCollection(input: s, type: inputType.string) )
            } catch {
                print("\(error)")
                XCTAssert(false)
            }
            ssDBref = SourceStore(/*name: ""*/)
        }
        
        var ssDBrec = SourceRecord(sourceType: .bookletPane)
        let ssDBFactory = StampSourcesFactory()
        var ssDB = SourceStore(/*name: ""*/)
        var ssDBref = SourceStore(/*name: ""*/)
        var testStr: String = ""
        
        print("-------------------------START OF DATES TESTS---------------------------")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-01-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 1, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        var s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-1-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-01-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 1, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-1-31")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-02-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 2, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-2-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-02-28
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 28, month: 2, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-2-28")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-03-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 3, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-3-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-03-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 3, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-3-31")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-04-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 4, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-4-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-04-30
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 30, month: 4, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-4-30")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-05-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 5, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-5-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-05-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 5, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-5-31")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-06-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 6, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-6-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-06-30
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 30, month: 6, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-6-30")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-07-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 7, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-7-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-07-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 7, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-7-31")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-08-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 8, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-8-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-08-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 8, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-8-31")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-09-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 9, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-9-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-09-30
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 30, month: 9, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-9-30")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-10-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 10, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-10-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-10-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 10, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-10-31")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-11-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 11, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-11-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-11-30
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 30, month: 11, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-11-30")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-12-01
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 1, month: 12, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-12-1")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1967-12-31
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 31, month: 12, year: 1967 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1967-12-31")
        
// ******************

// ******************
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: Oct-99
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        ssDBrec = SourceRecord(sourceType: .bookletPane)
        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 0, month: 10, year: 1999 )
        ssDBrec.recordKey  = "bref"
        ssDBref.appendRecord( record: ssDBrec)
        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
        s1 = ssDB.recordsCollection[0].issueDate.description
        XCTAssert(s1=="1999-10")
        
        testStr =
    """
    BOOKLET bref
    ISSUEDATE: 1839-12-12
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        XCTAssertTrue(ssDB.recordsCollection.records.isEmpty)
    }

    func testIssueDatePrecisionAndCalendar() {
        for text in ["1967-02-29", "31-Apr-70", "00-Jan-67", "1967-0-1", "1967-1-0",
                     "1967-13-1", "Foo-70", "Oct-2", "1839", "1967-12", "2200-01-01"] {
            XCTAssertNil(BaseDate.parse(text), text)
        }
        XCTAssertEqual(BaseDate.parse("Oct-99")?.description, "1999-10")
        XCTAssertEqual(BaseDate.parse("29-Feb-00")?.description, "2000-2-29")
        XCTAssertEqual(BaseDate.parse("1968-2-29")?.description, "1968-2-29")
        XCTAssertEqual(BaseDate.parse("2023-12-31")?.description, "2023-12-31")
    }

    func testTwoDigitYearWindow() {
        for year in 1967...2066 {
            let suffix = String(year).suffix(2)
            XCTAssertEqual(BaseDate.parse("Dec-\(suffix)")?.description, "\(year)-12")
            XCTAssertEqual(BaseDate.parse("31-Dec-\(suffix)")?.description, "\(year)-12-31")
        }
        XCTAssertEqual(BaseDate.parse("Jan-2067")?.description, "2067-1")
    }

    func testAllDateFieldsValidatePrecisionAndBounds() {
        for field in [StampCatDate.Field.issue, .withdrawal, .barcode] {
            for text in ["", "Unset", "2200", "1967-2", "1967-02-29", "31-Apr-70", "29-Feb-99",
                         "00-Jan-67", "1967-00-01", "1967-01-00", "1839-12-31", "1900-02-29", "Dec-666",
                         "2200-01-01", "Jan-2200", "2100-02-29", "29-Feb-2100", "1967-00-00", "2000-2-29-extra", "1967--01"] {
                XCTAssertNil(field.parse(text), "\(field) \(text)")
            }
            for (text, expected) in [("1840-1-1", "1840-1-1"), ("1840-02-29", "1840-2-29"), ("Jan-67", "1967-1"),
                                     ("29-Feb-00", "2000-2-29"), ("2023-12-31", "2023-12-31"),
                                     ("Dec-23", "2023-12"), ("1967", "1967"), ("2199", "2199"),
                                     ("2024-02-29", "2024-2-29"), ("Feb-2100", "2100-2"),
                                     ("29-Feb-2048", "2048-2-29"), ("2199-12-31", "2199-12-31")] {
                XCTAssertEqual(field.parse(text)?.description, expected, "\(field) \(text)")
            }
        }
    }

    func testYearOnlyAndExtendedDatesInDSL() throws {
        let input = """
        SHEET S-000001
        ISSUEDATE 1840
        WITHDRAWALDATE 2199
        BARCODEDATE 2048
        END-OF-ENTRY
        SHEET S-000002
        ISSUEDATE 29-Feb-2048
        WITHDRAWALDATE Feb-2100
        BARCODEDATE 2199-12-31
        END-OF-ENTRY
        END-OF-STAMPS
        """
        let result = try compileStampTestDSL(input)
        let records = try XCTUnwrap(result.records?.records, result.diagnosticText)
        XCTAssertEqual(records.map { $0.issueDate.description }, ["1840", "2048-2-29"], result.diagnosticText)
        XCTAssertEqual(records.map { $0.withdrawalDate.description }, ["2199", "2100-2"])
        XCTAssertEqual(records.map { $0.barCodeDate.description }, ["2048", "2199-12-31"])
    }

    func testResearchDatePrecisionThroughStampCreationAndCompactStorage() throws {
        let previous = gRunningTests
        gRunningTests = false
        defer { gRunningTests = previous }
        let csv = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*HEADERS",
                   "ID,CURRENCY,VALUE,COLOUR,ISSUEDATE,WITHDRAWALDATE,BARCODEDATE",
                   "S-000001,DECIMAL,VI 3p,Olive,2048,Dec-2199,2048-02-29"].joined(separator: "\r\n")
        let text = try SourceRecordsCollection.parseCSV(csv)
        let batch = try XCTUnwrap(SourceRecordsCollection.compileResearchCSV(text))
        XCTAssertEqual(batch.acceptedCount, 1)
        var creator = StampItemCreator()
        let stamps = creator.createStampsFromSources(sourceRecordsCollection: batch)
        let stamp = try XCTUnwrap(stamps.records.first)
        let code = stamp.getCompactCodedRepresentation(form: .full)
        let decoded = try XCTUnwrap(StampRecord.decodeCompactCode(code))
        XCTAssertEqual(decoded.issueDate.description, "2048")
        XCTAssertEqual(decoded.withdrawalDate.description, "2199-12")
        XCTAssertEqual(decoded.barCodeDate.description, "2048-2-29")
    }

    func testDateCodesPreserveAllPrecisionsAcrossCatalogue() {
        var codes = Set<UInt64>()
        for year in UInt(1840)...2199 {
            for month in UInt(0)...12 {
                for day: UInt in month == 0 ? [0] : [0, 1, 28] {
                    let date = StampCatDate.createIssueDateFromUInts(day: day, month: month, year: year)
                    let code = date.compactCodedValue
                    XCTAssertTrue(codes.insert(code).inserted)
                    XCTAssertTrue((1..<0xFFFFF).contains(code))
                    XCTAssertEqual(code, UInt64((year - 1839) * 512 + month * 32 + day))
                    XCTAssertEqual(StampCatDate.reCreateIssueDateFromCompactCode(val: code), date)
                    XCTAssertEqual(StampCatDate.reCreateWithdrawalDateFromCompactCode(val: code).description, date.description)
                    XCTAssertEqual(StampCatDate.reCreateBarCodeDateFromCompactCode(val: code).description, date.description)
                }
            }
        }
        XCTAssertFalse(StampCatDate.createIssueDateFromUInts(day: 0, month: 0, year: 2200).isSet())
    }

    func testDateUnsetAndCompactPrecision() {
        for empty in ["", "  ", "Unset"] {
            var value = StampCatDate.notRelavent
            value.setIssueDateFromString(from: empty)
            XCTAssertFalse(value.isSet())
            value = .notRelavent
            value.setWithdrawalDateFromString(from: empty)
            XCTAssertFalse(value.isSet())
            value = .notRelavent
            value.setBarCodeDateFromString(from: empty)
            XCTAssertFalse(value.isSet())
        }
        let month = StampCatDate.createWithdrawalDateFromUInts(day: 0, month: 2, year: 2000)
        XCTAssertEqual(month.description, "2000-2")
        XCTAssertEqual(StampCatDate.reCreateWithdrawalDateFromCompactCode(val: month.compactCodedValue), month)
        let invalid = UInt64((160 << 9) | (2 << 5) | 29)
        for code in [0, invalid, 0xFFFFF, UInt64((1 << 9) | (13 << 5)), UInt64(1967 << 9)] {
            XCTAssertFalse(StampCatDate.reCreateIssueDateFromCompactCode(val: code).isSet())
            XCTAssertFalse(StampCatDate.reCreateWithdrawalDateFromCompactCode(val: code).isSet())
        }
        XCTAssertFalse(StampCatDate.reCreateBarCodeDateFromCompactCode(val: invalid).isSet())
        XCTAssertEqual(StampCatDate.reCreateBarCodeDateFromCompactCode(val: 0xFFFFF), .notRelavent)
    }

    func testInvalidOptionalDatesRejectOnlyAffectedRecords() throws {
        let input = """
        SHEET S-000001
        BARCODEDATE 1999-2-29
        END-OF-ENTRY
        SHEET S-000002
        WITHDRAWAL-DATE 31-Apr-70
        END-OF-ENTRY
        SHEET S-000003
        WITHDRAWALDATE Feb-00
        BARCODE-DATE 2000-2-29
        END-OF-ENTRY
        END-OF-STAMPS
        """
        let result = try compileStampTestDSL(input)
        XCTAssertEqual(result.records?.records.map(\.recordKey), ["S-000003"], result.diagnosticText)
        XCTAssertTrue(result.diagnosticText.contains("S-000001 - Rejected. Invalid BARCODEDATE '1999-2-29'"))
        XCTAssertTrue(result.diagnosticText.contains("S-000002 - Rejected. Invalid WITHDRAWALDATE '31-Apr-70'"))
    }

    func testOptionalDateColumnsAndDefaults() throws {
        let prefix = ["*CONTENTS,SHEET", "*SOURCEID,ID"]
        let rows = ["*HEADERS", "ID,WITHDRAWALDATE,BARCODE-DATE",
                    "S-000001,not-a-date,", "S-000002,,1999-02-29", "S-000003,Feb-00,NOT-RELAVENT"]
        var errors: [String] = []
        let text = try SourceRecordsCollection.parseCSV((prefix + rows).joined(separator: "\r\n")) {
            errors.append($0)
        }
        XCTAssertEqual(errors.count, 2)
        XCTAssertTrue(errors.first?.contains("Invalid WITHDRAWALDATE 'not-a-date'") == true)
        XCTAssertTrue(errors.last?.contains("Invalid BARCODEDATE '1999-02-29'") == true)
        XCTAssertTrue(text.hasPrefix("SHEET S-000003\n"))
        let invalid = prefix + ["*DEFAULTS", "BARCODEDATE,1999-02-29"] + rows
        XCTAssertThrowsError(try SourceRecordsCollection.parseCSV(invalid.joined(separator: "\r\n"))) { error in
            guard case StampCatError.invalidDirectiveBlock("*DEFAULTS", row: 4, reason: _) = error else {
                return XCTFail("Unexpected error \(error)")
            }
        }
    }

    func testBadIssueDatesDoNotStopLaterRows() throws {
        let csv = ["*CONTENTS,SHEET", "*SOURCEID,ID", "*HEADERS", "ID,VALUE,COLOUR,ISSUE-DATE",
                   "S-000001,VI 3d,Violet,1967-02-29", "S-000002,VI 4d,Sepia,unknown",
                   "S-000003,VI 9d,DarkGreen,1967-08-08"].joined(separator: "\r\n")
        var errors: [String] = []
        let text = try SourceRecordsCollection.parseCSV(csv) { errors.append($0) }
        XCTAssertEqual(errors, ["CSV row 5 - S-000001 - Rejected. Invalid ISSUEDATE '1967-02-29'.",
                                "CSV row 6 - S-000002 - Rejected. Invalid ISSUEDATE 'unknown'."])
        let batch = try XCTUnwrap(SourceRecordsCollection.compileResearchCSV(text))
        XCTAssertEqual(batch.records.map(\.recordKey), ["S-000003"])
    }
}
