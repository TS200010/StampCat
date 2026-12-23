//
//  SourceRecordsCollection.swift
//  StampCat
//
//  Created by Anthony Stanners on 31/05/2023.
//

import Foundation
import SwiftUI

//protocol FieldsSelectable {
//    
//}



//class SourceRecordsCollection: EnumAccessibleRecordsCollection {
//    
//    
//    // MARK: --- EnumAccessibleRecordsCollection Conformance
//
//    typealias Record = SourceRecord
//    
//    var records: [ Record ] = []
//    
//    var id: UUID = UUID()
//    
//    
//    // MARK: --- Equatable Conformance
//    
//    static func == (lhs: SourceRecordsCollection, rhs: SourceRecordsCollection) -> Bool {
//        lhs === rhs
//    }
//    
//
//    // MARK: --- HasAName Conformance
//    
//    var createdOn: Date = .now
//    
//    var name: String = gUnset
//
//    
//    // MARK: --- Hashable Conformance
//    
//    func hash(into hasher: inout Hasher) {
//        
//        return hasher.combine( id  )
//    }
//    
//}


@Observable
final class SourceRecordsCollection: CompilerConstructable, Equatable, EnumAccessibleRecordsCollection  {


    // MARK: --- EnumAccessibleRecordsCollection Conformance
    
    typealias Record = SourceRecord
    
    var records: [ SourceRecord ] = []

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
    
    static func == (lhs: SourceRecordsCollection, rhs: SourceRecordsCollection) -> Bool {
        
        lhs.records == rhs.records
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
    
    
    // MARK: --- Hashable Conformance
    
    func hash(into hasher: inout Hasher) {
        
        hasher.combine( id )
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

        // FIXME: We can reuse same code as in generateMasterSourcesList below and just
        // call a different function instead of _processSource
        if sourceURL == nil {
            let error = "Source is empty - URL is nil."
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error )
            return
        }
        
        let fm = FileManager.default
        let tree = fm.getTree( url: sourceURL )
        
        tree[0].traverse( visit: { child in _importAndProcessSource( source: child.id ) } )
        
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
    
    
    private func _importAndProcessSource ( source: URL? ) -> Void {
        
        // FIXME: Reuse code in _processSource
        if source == nil {
            let info = "Import File is empty."
            StampCatApp.gGlobalAlert.publish(alert: "\(info)", type: .information )
            return
        }
        
        if source!.isDirectory {
            // Just ignore directories, we will traverse them later
            return
        }
        
        if !source!.isCSVFile {
            let error = "Attempted to process a file that was not a CSV file: (\(String(describing: source)))."
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error )
            return
        }
        
        // Do the IMPORT
        
        let importedStr: String
        
        do {
            importedStr =  try _importCSV( inputURL: source!.absoluteString )
        } catch {
            let error = "Attempted to process a file that was not a CSV file: (\(String(describing: source)))."
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error )
            return
        }
        
        // Write to a file of the same name but with txt extension
        
        var newURL = source?.deletingPathExtension().appendingPathExtension("txt")
        
        if newURL!.isFileURL {
            
        }
        do {
            try importedStr.write( to: newURL!, atomically: true, encoding: .utf8 )
        } catch {
            assert( false )
        }
            
        
        
        // Now Compile it
        
        let constructor = Constructor()
        constructor.setSubjectMatterGrammer(input: "StampsGrammer", type: .resource )
        let sSrcTemp = constructor.constructSomething(input: importedStr, type: inputType.string, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: StampSourceCompilerSemantics())

        if let sSrcTemp {
            merge( from: sSrcTemp as! SourceRecordsCollection )
        }
        
    }
        
    private func _importCSV( inputURL: String ) throws -> String {
        
        var data: String = ""
        var strWIP: String = ""
        var headers: [ String ] = []
        var synonyms: [ String : String ] =  [:]
        var contentType: String = ""
        var sourceID: String = ""
        var sourceIDColumn: Int = 0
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
        
        
        // FIXME: Exactly the same code as in Constructor - so refactor for both
        var fileURL = URL( string: inputURL )
        guard fileURL != nil else {
            let error = StampCatError.cannotGetURLForResource
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
            throw error
        }
        
        do {
            try data = String( contentsOf: fileURL!, encoding: .utf8 )
        } catch {
            let error = StampCatError.cannotReadResource( "\(inputURL)" )
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError)
            throw error
        }
        
        // Split into Rows
        var rows = data.components( separatedBy: "\r\n" )
        var currRow: Int = 0
        
        // Remove UTF-8 BOM if present
        if rows[0].first == "\u{FEFF}" {
            rows[0].removeFirst()
        }
        
        // Search for and process Preprocessor Directives (Starred)
        while rows[ currRow ].first == "*" {
            var rowContents = rows[ currRow ].components( separatedBy: "," )
            
            switch rowContents[ 0 ] {
            case "*CONTENTS":
                contentType = rowContents[ 1 ]
                currRow += 1
//                print("CONTENTS: \(contentType)")
                continue
                
            case "*SOURCEID":
                sourceID = rowContents[ 1 ]
                currRow += 1
//                print("SOURCEID: \(sourceID)")
                continue
                
            case "*DEFAULTS":
                // Skip Preprocessor command and get next row
                currRow += 1
                rowContents = rows[ currRow ].components( separatedBy: "," )
                
                strWIP += "DEFAULTS\n"
                
                // Keep processing rows as defaults until * is reached
                // ... IE another Preprocessing Directive
                while rows[ currRow ].first != "*" {
                    rowContents[0].pad(padChar: " ", padCount: 20-rowContents[0].count)
                    strWIP += "\t\(rowContents[0])\t\(rowContents[1])\n"
                    currRow += 1
                    rowContents = rows[ currRow ].components( separatedBy: "," )
                }
                strWIP += "END-OF-ENTRY\n\n"
//                print(strWIP)
                continue
                
            case "*HEADERS":
                // Skip Preprocessor command and get next row
                currRow += 1
                rowContents = rows[ currRow ].components( separatedBy: "," )
                headers = rows[currRow].components( separatedBy: "," )
                currRow += 1
                for i in 0...headers.count-1 {
                    if let synonym = synonyms[ headers[ i ] ] {
                        headers[ i ] = synonym
                    }
                    headers[ i ] = headers[ i ].uppercased()
                }
                
                // Find the SourceID Column number
                if let offset = headers.firstIndex(where: {$0 == sourceID}) {
                    sourceIDColumn = offset
                } else {
                    // FIXME: Should be an error here
                    assert( false )
                }
                
                // Prettify the headers so they display nicely
                headers.addColons()
                headers.pad( addChar: " ", toLength: 20 )
//                print(headers)
                continue
                
            case "*SYNONYMS":
                // Skip Preprocessor command and get next row
                currRow += 1
                rowContents = rows[ currRow ].components( separatedBy: "," )
                
                // Keep processing rows as synonyms until * is reached
                // ... IE another Preprocessing Directive
                while rows[ currRow ].first != "*" {
                    synonyms[ rowContents[0] ] = rowContents[1]
                    currRow += 1
                    rowContents = rows[ currRow ].components( separatedBy: "," )
                }
                continue
                
            case "*POSTOFFICEID":
                postOfficeID = rowContents[ 1 ]
                currRow += 1
                continue
                
            case "*PANEID":
                paneID = rowContents[ 1 ]
                currRow += 1
                continue
                
            default:
                let error = "Error: Unknown Preprocessor Directive: (\(rowContents[ 0 ]))."
                StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .fatalError )
                currRow += 1
                continue
            }
        }

        
        // MARK: Now loop around each row and process
        if headers.count == 0 {
            StampCatApp.gGlobalAlert.publish(alert: StampCatError.noHeadersDefined.description, type: .fatalError )
            throw StampCatError.noHeadersDefined
        }
        
        for i in currRow...rows.count-1 {
            let cols = rows[ i ].components( separatedBy: "," )
            
            // Skip Empty Rows
            if cols[ 0 ] == "" {
                continue
            }
            
            // Skip Comments
            if cols[ 0 ].first == "#" {
                continue
            }
            
            // Skip TODO's
            if cols[ 0 ].hasPrefix("TODO") {
                continue
            }

            // Create a USID for this row
            if let usid = USID( from: cols[ sourceIDColumn ] ) {
                // Now process the row, one column at a time
                strWIP += contentType + " " + usid.value + "\n"
                for j in 1...headers.count-1 {
                    // Add a column for the PaneID so that we can keep the original Ref/Cat
                    if headers[ j ].starts(with: paneID) {
                        // FIXME: Need to calculate the trailing spaces here.
                        // ... Formatting will break if we change the headers array trailoing spaces
                        strWIP += "\t" + "PANEID:             " + cols[ j ] + "\n"
                    }
                    if cols[ j ] != "" {
                        if let synonym = synonyms[ cols[ j ] ] {
                            strWIP += "\t" + headers[ j ] + synonym + "\n"
                        } else {
                            strWIP += "\t" + headers[ j ] + cols[ j ] + "\n"
                        }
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

        if let sSrcTemp {
            merge( from: sSrcTemp as! SourceRecordsCollection )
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
