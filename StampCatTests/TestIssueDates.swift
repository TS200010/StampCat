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
        
//        testStr =
//    """
//    BOOKLET bref
//    ISSUEDATE: 1967
//    END-OF-ENTRY
//    END-OF-STAMPS
//    """
//        t(s: testStr)
//        ssDBrec = SourceRecord(sourceType: .bookletPane)
//        ssDBrec.issueDate = StampCatDate.createIssueDateFromUInts( day: 0, month: 0, year: 1967 )
//        ssDBrec.recordKey  = "bref"
//        ssDBref.appendRecord( record: ssDBrec)
//        XCTAssert(ssDB.recordsCollection == ssDBref.recordsCollection)
//        var s1 = ssDB.recordsCollection[0].issueDate.description
//        XCTAssert(s1=="1967")
        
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
    ISSUEDATE: 1950-12-12
    END-OF-ENTRY
    END-OF-STAMPS
    """
        t(s: testStr)
        XCTAssertTrue(ssDB.recordsCollection.records.isEmpty)
    }

    func testIssueDatePrecisionAndCalendar() {
        for text in ["1967-02-29", "31-Apr-70", "00-Jan-67", "1967-0-1", "1967-1-0",
                     "1967-13-1", "Foo-70", "Oct-24", "1967", "1967-12", "2024-01-01"] {
            XCTAssertNil(BaseDate.parseIssueDate(text), text)
        }
        XCTAssertEqual(BaseDate.parseIssueDate("Oct-99")?.description, "1999-10")
        XCTAssertEqual(BaseDate.parseIssueDate("29-Feb-00")?.description, "2000-2-29")
        XCTAssertEqual(BaseDate.parseIssueDate("1968-2-29")?.description, "1968-2-29")
        XCTAssertEqual(BaseDate.parseIssueDate("2023-12-31")?.description, "2023-12-31")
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
