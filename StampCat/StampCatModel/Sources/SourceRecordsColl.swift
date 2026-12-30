//
//  SourceRecordsCollection.swift
//  StampCat
//
//  Created by Anthony Stanners on 31/05/2023.
//

import Foundation
import SwiftUI

@Observable
final class SourceRecordsCollection: CompilerConstructable, EnumAccessibleRecordsCollection  {


    // MARK: --- EnumAccessibleRecordsCollection Conformance
    
    typealias Record = SourceRecord
    
    var records: [ SourceRecord ] = []

    // Count validated entries before duplicate keys are resolved.
    var acceptedCount = 0
    var rejectedCount = 0

    func mergeValidatedSources(_ batch: SourceRecordsCollection, filename: String) {
        let summary = "\(filename) — \(batch.acceptedCount) accepted, \(batch.rejectedCount) rejected."
        guard !batch.records.isEmpty else {
            StampCatApp.gGlobalAlert.publish(alert: summary + " No records imported.", type: .information)
            return
        }
        merge(from: batch, summary: summary)
    }

    var id = UUID()
    
    var name = "Unset"
    
    var createdOn: Date = .now
    
    var sourceURL = URL(string: "https://NoURL")
    
    
    subscript(i: Int) -> SourceRecord {
        get {
            return records[ i ]
        }
        set {
            records[ i ] = newValue
        }
    }
    init( records: [ SourceRecord ] ) {
        
        self.records = records
    }
    
    func reset() {
        
        records = []
        
        createdOn = .now
        
        sourceURL = URL(string: "https://NoURL")

        let s1 = "Source Records Collection was reset."
        StampCatApp.gGlobalAlert.publish( alert: s1, type: .verbose)
  
    }
    
    
    func createMasterStampStore( stampStores: StampStores  ) -> StampStore.ID {
        
        var creator = StampItemCreator()
        
        let masterStampRecordsCollection
        = creator.createStampsFromSources( sourceRecordsCollection: self )
        
        let fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TableGreen"), selectedFieldsDefault: EnumAccessibleFieldID.averageFieldsDepthMint )
        
        fieldsSelectionData.setColumnWidths(fromCollection: masterStampRecordsCollection )
        
        let masterStampStore = StampStore(recordsCollection: masterStampRecordsCollection, fieldsSelectionData: fieldsSelectionData  )

        stampStores.setMasterStore( master: masterStampStore )
//        stampStores.masterId = masterStampStore.id

        return masterStampStore.id
    }
    
    
    func paneAlreadyDefined( pane: PaneID ) -> SourceRecord? {
        
        for item in records {
            if item.paneID == pane {
                return item
            }
        }
        return nil
    }
    
    init( name: String ) {
        
        self.name = name
        let info = "Stamp Records Collection (\(name)) created."
        StampCatApp.gGlobalAlert.publish( alert: info, type: .information)
    }
    
    init() {
        
        let info = "Stamp Sources Store (\(name)) created."
        StampCatApp.gGlobalAlert.publish( alert: info, type: .information)
    }
    
    deinit {
        
        let info = "Stamp Records Collection (\(name)) destroyed."
        StampCatApp.gGlobalAlert.publish( alert: info, type: .information)
    }
    
    func dump() {
        
        print( records )
    }
    
    func add( record: SourceRecord ) -> Void {
        
        //TODO: Need to compare content as well as just keys?
        if (findItem(key: record.recordKey) == nil){
            records.append(record)
        } else {
            let error = "SourceRecord: Source record with key: (\(record.recordKey)) already exists. It was replaced."
            StampCatApp.gGlobalAlert.publish(alert: error, type: .error)
            deleteItem(key: record.recordKey)
            records.append(record)
        }
    }
    

    func addItemReference( from to: SourceRecord ) {
        if let rec2 = findItem( key: to.recordKey ) {
 //           rec2.referenceEntry +=
            
        }
    }
    

    func findItem( key: String ) -> SourceRecord? {
        
        for item in records {
            if item.recordKey==key{
                return item
            }
        }
        return nil
        
//        let cnt = recordsCollection.records
        
//        for i in 0...recordsCollection.records.count {
//            if recordsCollection.records[i].recordKey==key {
//                return recordsCollection.records[i]
//            }
//        }
//        return nil
    }

    func deleteItem( key: String ) -> Void {
        for (index, item) in records.enumerated() {
            if item.recordKey==key{
                records.remove(at: index)
            }
        }
    }
    
    func importAndGenerateMasterSourcesList( ) -> Void {

        guard let sourceURL else {
            StampCatApp.gGlobalAlert.publish(alert: "No import source selected.", type: .error)
            return
        }

        // Share IDs across files in this import, but start fresh on every retry.
        let ids = USID.Registry()
        guard sourceURL.isDirectory else {
            guard sourceURL.isCSVFile else {
                StampCatApp.gGlobalAlert.publish(
                    alert: "Cannot import '\(sourceURL.lastPathComponent)'. Select a CSV file.", type: .error)
                return
            }
            _importAndProcessSource(source: sourceURL, ids: ids)
            return
        }

        guard let files = FileManager.default.enumerator(at: sourceURL,
            includingPropertiesForKeys: [.isRegularFileKey], options: [.skipsHiddenFiles],
            errorHandler: { url, error in
                StampCatApp.gGlobalAlert.publish(
                    alert: "Cannot read '\(url.path)'. \(error.localizedDescription)", type: .error)
                return true
            }) else {
            StampCatApp.gGlobalAlert.publish(alert: "Cannot read '\(sourceURL.path)'.", type: .error)
            return
        }
        for case let file as URL in files where file.isCSVFile {
            guard (try? file.resourceValues(forKeys: [.isRegularFileKey]))?.isRegularFile == true else { continue }
            _importAndProcessSource(source: file, ids: ids)
        }
    }

    func generateMasterSourcesList( ) -> Void {
        
        if sourceURL == nil {
            let error = "Source is empty - URL is nil."
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error )
            return
        }
        
        let fm = FileManager.default
        let tree = fm.getTree( url: sourceURL )
        
        tree[0].traverse( visit: { child in _processSource( source: child.id ) } )
    }
    
    
    private func _importAndProcessSource(source: URL, ids: USID.Registry) {
        let importedStr: String
        var rejectedRows = 0
        
        do {
            importedStr = try _importCSV(inputURL: source.absoluteString, ids: ids, rejectedRows: &rejectedRows)
        } catch {
            // _importCSV has already reported the import error.
            return
        }
        
        let output = source.deletingPathExtension().appendingPathExtension("txt")
        do {
            try importedStr.write(to: output, atomically: true, encoding: .utf8)
        } catch {
            let message = "Could not import '\(source.lastPathComponent)'. Failed to write '\(output.path)'. \(error.localizedDescription)"
            StampCatApp.gGlobalAlert.publish(alert: message, type: .error)
            return
        }

        if let batch = Self.compileResearchCSV(importedStr) {
            batch.rejectedCount += rejectedRows
            mergeValidatedSources(batch, filename: source.lastPathComponent)
        }
    }

    static func compileResearchCSV(_ importedStr: String) -> SourceRecordsCollection? {
        let constructor = Constructor()
        constructor.setSubjectMatterGrammer(input: "StampsGrammer", type: .resource)
        return constructor.constructSomething(input: importedStr, type: .string,
            tokenListToUse: StampSourceCompilerTokenList(),
            semAnalyserToUse: StampSourceCompilerSemantics(validation: .researchImport)) as? SourceRecordsCollection
    }

    private func _importCSV(inputURL: String, ids: USID.Registry, rejectedRows: inout Int) throws -> String {
        
        var data: String = ""
        // FIXME: Exactly the same code as in Constructor - so refactor for both
        guard let fileURL = URL(string: inputURL) else {
            let error = StampCatError.cannotGetURLForResource
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
            throw error
        }

        do {
            try data = String( contentsOf: fileURL, encoding: .utf8 )
        } catch {
            let error = StampCatError.cannotReadResource( "\(inputURL)" )
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError)
            throw error
        }

        do {
            return try Self.parseCSV(data, ids: ids) { message in
                rejectedRows += 1
                StampCatApp.gGlobalAlert.publish(alert: "\(fileURL.lastPathComponent) - \(message)", type: .error)
            }
        } catch let error as StampCatError {
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError)
            throw error
        }
    }

    static func parseCSV(_ data: String, ids: USID.Registry = USID.Registry(),
                         onRejectedRow: (String) -> Void = { _ in }) throws -> String {
        var strWIP: String = ""
        var headers: [ String ] = []
        var originalHeaders: [String] = []
        var synonyms: [ String : String ] =  [:]
        var contentType: String = ""
        var sourceID: String = ""
        var paneID: String = ""
        var postOfficeID: String = ""
        
        // Initialise common (and difficult) Synonyms
        synonyms[ "Q" ] = "QUESTA"
        synonyms[ "W" ] = "WALSALL"
        synonyms[ "U" ] = "UP"
        synonyms[ "D" ] = "DOWN"
        synonyms[ "L" ] = "LEFT"
        synonyms[ "R" ] = "RIGHT"
        synonyms[ "T1" ] = "NORMAL"
        synonyms[ "T2" ] = "THICK"
        synonyms[ "T3" ] = "LARGE"
        synonyms[ "A3" ] = "TYPE-A3"
        synonyms[ "Litho" ] = "LITHO"
        synonyms[ "Grav" ] = "GRAVURE"
        synonyms[ "TTTT" ] = "LEFT TORN RIGHT TORN TOP TORN BOTTOM TORN"
        synonyms[ "TCCC" ] = "LEFT TORN RIGHT CUT TOP CUT BOTTOM CUT"
        synonyms[ "TIII" ] = "LEFT TORN RIGHT IMPERF TOP IMPERF BOTTOM IMPERF"
        synonyms[ "TCII" ] = "LEFT TORN RIGHT CUT TOP IMPERF BOTTOM IMPERF"
        synonyms[ "TCTT" ] = "LEFT TORN RIGHT CUT TOP TORN BOTTOM TORN"
        
        
        // Skip full-line comments without changing physical row numbers for diagnostics.
        var rows = data.components(separatedBy: "\r\n")
        if rows[0].first == "\u{FEFF}" { rows[0].removeFirst() }
        var currRow = 0
        func skipComments() {
            while currRow < rows.count && rows[currRow].first == "#" { currRow += 1 }
        }

        // Search for and process Preprocessor Directives (Starred)
        while currRow < rows.count {
            skipComments()
            guard currRow < rows.count, rows[currRow].first == "*" else { break }
            let rowContents = rows[ currRow ].components( separatedBy: "," )
            
            switch rowContents[ 0 ] {
            case "*CONTENTS":
                contentType = rowContents.count > 1
                    ? rowContents[1].trimmingCharacters(in: .whitespaces)
                    : ""
                currRow += 1
//                print("CONTENTS: \(contentType)")
                continue
                
            case "*SOURCEID":
                sourceID = rowContents.dropFirst().first?.trimmingCharacters(in: .whitespaces).uppercased() ?? ""
                currRow += 1
//                print("SOURCEID: \(sourceID)")
                continue
                
            case "*DEFAULTS", "*SYNONYMS":
                let directive = rowContents[0]
                let startRow = currRow + 1
                let isDefaults = directive == "*DEFAULTS"
                let pair = isDefaults ? "a field and its default value" : "a synonym and its replacement"
                var hasEntries = false
                currRow += 1
                if isDefaults { strWIP += "DEFAULTS\n" }

                while currRow < rows.count && rows[currRow].first != "*" {
                    if rows[currRow].first == "#" { currRow += 1; continue }
                    let cells = rows[currRow].components(separatedBy: ",").map {
                        $0.trimmingCharacters(in: .whitespaces)
                    }
                    currRow += 1
                    // Spreadsheet exports can include blank rows and trailing empty cells.
                    if cells.allSatisfy(\.isEmpty) { continue }
                    guard cells.count >= 2, !cells[0].isEmpty, !cells[1].isEmpty,
                          cells.dropFirst(2).allSatisfy(\.isEmpty) else {
                        throw StampCatError.invalidDirectiveBlock(directive, row: currRow,
                            reason: "Expected \(pair) in the first two columns only.")
                    }
                    hasEntries = true
                    if isDefaults {
                        if let dateField = StampCatDate.Field(header: cells[0].uppercased()),
                           dateField.parse(cells[1]) == nil {
                            throw StampCatError.invalidDirectiveBlock(directive, row: currRow,
                                reason: "Invalid \(dateField.rawValue) '\(cells[1])'.")
                        }
                        let field = cells[0].padding(toLength: max(20, cells[0].count),
                                                     withPad: " ", startingAt: 0)
                        strWIP += "\t\(field)\t\(cells[1])\n"
                    } else {
                        synonyms[cells[0]] = cells[1]
                    }
                }
                guard hasEntries else {
                    throw StampCatError.invalidDirectiveBlock(directive, row: startRow,
                        reason: "Empty block. Each entry needs \(pair).")
                }
                guard currRow < rows.count else {
                    throw StampCatError.invalidDirectiveBlock(directive, row: startRow,
                        reason: "File ended before the next directive.")
                }
                if isDefaults { strWIP += "END-OF-ENTRY\n\n" }
                continue

            case "*HEADERS":
                // Skip Preprocessor command and get next row
                currRow += 1
                skipComments()
                guard currRow < rows.count else { throw StampCatError.noHeadersDefined }
                originalHeaders = rows[currRow].components(separatedBy: ",")
                headers = originalHeaders.map { raw in
                    let name = raw.trimmingCharacters(in: .whitespaces)
                    return (synonyms[name] ?? name).trimmingCharacters(in: .whitespaces).uppercased()
                }
                currRow += 1
                continue
                
            case "*POSTOFFICEID":
                postOfficeID = rowContents.dropFirst().first ?? ""
                currRow += 1
                continue
                
            case "*PANEID":
                paneID = rowContents.dropFirst().first?.trimmingCharacters(in: .whitespaces).uppercased() ?? ""
                currRow += 1
                continue
                
            default:
                throw StampCatError.unknownImportDirective(rowContents[0], row: currRow + 1)
            }
        }

        
        // MARK: Now loop around each row and process
        guard !contentType.isEmpty else {
            throw StampCatError.noContentsDefined
        }
        guard !sourceID.isEmpty else {
            throw StampCatError.noSourceIDDefined
        }
        guard headers.contains(where: { !$0.isEmpty }) else {
            throw StampCatError.noHeadersDefined
        }
        guard let sourceIDColumn = headers.firstIndex(of: sourceID) else {
            throw StampCatError.missingSourceIDColumn(sourceID)
        }

        let fields = Constructor.sourceFieldNames
        guard !fields.isEmpty else { throw StampCatError.unavailableCSVGrammar }
        var problems: [String] = []
        var columns: [Int] = []
        for (index, name) in headers.enumerated() {
            // The ID may be an arbitrary key. A catalogue field can also supply the ID.
            if index == sourceIDColumn && (index == 0 || !fields.contains(name)) { continue }
            if name.hasPrefix("#") || name.isEmpty { continue }
            guard fields.contains(name) else {
                var message = "Column \(index + 1) '\(originalHeaders[index])' is not a supported stamp field."
                if name == "SOURCETYPE" {
                    message += " Remove 'SourceType'. *CONTENTS already specifies the source type."
                }
                problems.append(message)
                continue
            }
            columns.append(index)
        }
        guard problems.isEmpty else { throw StampCatError.invalidCSVHeaders(problems) }
        let labels = headers.map { ($0 + ":").padding(toLength: max(20, $0.count + 2),
                                                     withPad: " ", startingAt: 0) }

        let dateColumns = columns.compactMap { index in
            StampCatDate.Field(header: headers[index]).map { (index, $0) }
        }
        rowsLoop: for i in currRow..<rows.count {
            let cols = rows[ i ].components( separatedBy: "," )
            
            // Skip Empty Rows
            if cols.allSatisfy({ $0.trimmingCharacters(in: .whitespaces).isEmpty }) {
                continue
            }
            
            if cols[0].first == "#" { continue }

            // Skip TODO's
            if cols[ 0 ].hasPrefix("TODO") {
                continue
            }

            let key = cols.indices.contains(sourceIDColumn)
                ? cols[sourceIDColumn].trimmingCharacters(in: .whitespaces) : ""
            guard !key.isEmpty else {
                onRejectedRow("CSV row \(i + 1) - Rejected. Missing SOURCEID in column \(sourceIDColumn + 1).")
                continue
            }
            // Reject malformed date text before it can stop the DSL lexer for the entire file.
            for (index, field) in dateColumns where cols.indices.contains(index) {
                let raw = cols[index]
                if raw.isEmpty { continue }
                guard field.parse(synonyms[raw] ?? raw) != nil else {
                    onRejectedRow("CSV row \(i + 1) - \(key) - Rejected. Invalid \(field.rawValue) '\(raw)'.")
                    continue rowsLoop
                }
            }
            guard let usid = USID(from: key, in: ids) else {
                let reason = USID.isOpenMachinID(key) ? "Duplicate" : "Invalid"
                onRejectedRow("CSV row \(i + 1) - Rejected. \(reason) SOURCEID '\(key)'.")
                continue
            }
            // Now process the row, one column at a time
            strWIP += contentType + " " + usid.value + "\n"
            for j in columns where cols.indices.contains(j) {
                // Add a column for the PaneID so that we can keep the original Ref/Cat
                if !paneID.isEmpty &&
                    headers[j] == paneID &&
                    !cols[j].isEmpty {
                    // FIXME: Need to calculate the trailing spaces here.
                    // ... Formatting will break if we change the headers array trailoing spaces
                    strWIP += "\t" + "PANEID:             " + cols[ j ] + "\n"
                }
                if cols[ j ] != "" {
                    if let synonym = synonyms[ cols[ j ] ] {
                        strWIP += "\t" + labels[ j ] + synonym + "\n"
                    } else {
                        strWIP += "\t" + labels[ j ] + cols[ j ] + "\n"
                    }
                }
            }
            strWIP += "END-OF-ENTRY\n\n"
        }
        
        strWIP += "END-OF-STAMPS\n\n"
        return strWIP
    }
    
    
    private func _processSource( source: URL? ) -> Void{

        if source == nil {
            let info = "Source is empty."
            StampCatApp.gGlobalAlert.publish(alert: "\(info)", type: .information )
            return
        }
        
        if source!.isDirectory {
            // Just ignore directories, we will traverse them later
            return
        }
        
        if !source!.isTextFile {
            let error = "Attempted to process a file that was not a text file: (\(String(describing: source)))."
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error )
            return
        }
        
        let constructor = Constructor()
        constructor.setSubjectMatterGrammer(input: "StampsGrammer", type: .resource )
        let sSrcTemp = constructor.constructSomething(input: source!.absoluteString, type: inputType.url, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: StampSourceCompilerSemantics())

        if let batch = sSrcTemp as? SourceRecordsCollection, let source {
            mergeValidatedSources(batch, filename: source.lastPathComponent)
        }
        
//        let factory = StampSourcesFactory()
//        
//        do {
//            try factory.initStampSourcesFactory()
//        } catch {
//            let error = StampCatError.errorAttemptingToInitiateStampSourcesCreation
//            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .fatalError )
//            // FIXME: throw error
//            return
//        }
//        
//        var sSrcTemp = SourceRecordsCollection( name: "Creating from URL" )
//        do {
//            sSrcTemp = try factory.createSourceRecordsCollection(input: source!.absoluteString, type: inputType.url)
//        } catch {
//            let error = StampCatError.errorAttemptingToCreateStampSourcesList
//            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
//        }
//
//        merge( from: sSrcTemp)
        
    }
}
