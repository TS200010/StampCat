//
//  SubSourceStore.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/06/2023.
//

import Foundation

import SwiftUI

struct SubSourceStore: Equatable, CustomStringConvertible, Codable {
    
    var description: String {
        let s = ""
        if columns==1 && rows==1 {
            return "Single Stamp"
        } else {
            return s + "\(columns) x \(rows) Block"
        }
    }
    
    var rows: Int { get { return subSources.count } }
    
    var columns: Int { get { return subSources[0].count } }
    
    private var subSources: [ [ SourceRecord? ] ] = [[]]
    
    mutating func initSubSources(){
        
        // There has to be at least one entry otherwise the computed properties may fail
        // TODO: Figure out if we can somehow put this back in init. The problem is that it causes infinite recursion on creation
//        subSources = Array(repeating: Array(repeating: SourceRecord(), count: 1), count: 1)
    }
    
    
    // MARK: --- Custom CompactCoded conformance
    public var compactCodedSourceLayout: UInt64 { get {
        
        // TODO: Implement this if we do CompactCoding for Sources
        assert( false )
        return 0
    }}
    
    static func reCreateFromCompactCode(val: UInt64) -> SubSourceStore {
        
        // TODO: Implement this if we do CompactCoding for Sources
        assert( false )
        let sl = SubSourceStore()
        return sl
    }
    
    
    // MARK: --- Helpers
    
    private func _inRange( row: Int, column: Int ) -> Bool {
        
        let rows = subSources.count
        let cols = subSources[0].count
        return row <= rows && column <= cols
    }
    
    
    // MARK: --- User Interface
    
    mutating func addIdenticalSubSources( subSource: SourceRecord ) throws -> Void {
        
        guard rows>0 && columns>0 else {
            throw CompilerError.SourceLayoutError("Rows or Columns 0")
        }
        for i in 0...rows-1 {
            for j in 0...columns-1 {
                subSources[i][j] = subSource
            }
        }
    }
    
    
    mutating func addSubSource( subSource: SourceRecord, row: Int, column: Int ) throws -> Void {
        
        guard row>0 && column>0 else {
            throw CompilerError.SourceLayoutError("Error: Rows or Columns 0, Row: \(row) Column: \(column)")
        }
        if _inRange(row: row, column: column) {
            // We cannot do this test because it may be legitimate
//            if stamps[row-1][column-1] != nil {
//                let s = "Error: Row: \(row) Column \(column) numbering has generated a duplicate entry."
//                StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
////                throw CompilerError.SourceLayoutError("Row / Column numbering has generated a duplicate entry.")
//            } else {
                subSources[row-1][column-1] = subSource
//            }
            return
        }
        let s = "Error: Row or Column out of range Row: \(row) Column: \(column)"
        StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
//        throw CompilerError.SourceLayoutError("Row or Column out of range Row: \(row) Column: \(column)")
    }
    
    
    mutating func createSourceLayout ( rows: Int, columns: Int ){
        
        self.subSources = Array(repeating: Array(repeating: nil, count: columns), count: rows)
//        print(self.subSources)
    }
    
    
    func getSubSource( row: Int, column: Int ) -> SourceRecord? {
        
        if _inRange(row: row, column: column ) {
            return subSources[ row ][ column ]
        } else {
            return nil
        }
    }
    
    
    func getSubSourceStore() -> SourceStore {
        
        guard rows>0 && columns>0 else {
//            throw CompilerError.SourceLayoutError("Rows or Columns 0")
            assert( false )
        }
        
        let src = SourceRecordsCollection( name: "Sub-Source Store")
        
        let subSourceStore = SourceStore(
            recordsCollection: src,
            fieldsSelectionData: FieldsSelectionData(highlightColour: Color("TablePink"), selectedFieldsDefault: EnumAccessibleFieldID.subSourceFields ) )
        
        subSourceStore.setColumnWidths( )
        
        for i in 0...rows-1 {
            for j in 0...columns-1 {
                subSourceStore.recordsCollection.records.append( subSources[i][j] ?? SourceRecord() )
            }
        }
        
        return subSourceStore
    }
    
    func getSubSourceRecords() -> [ SourceRecord ] {
        
        guard rows>0 && columns>0 else {
                //            throw CompilerError.SourceLayoutError("Rows or Columns 0")
            assert( false )
        }
        
        var recs = [ SourceRecord ]()
        for i in 0...rows-1 {
            for j in 0...columns-1 {
                recs.append( subSources[i][j] ?? SourceRecord() )
            }
        }
        
        return recs
    }
    
    
    func isOneByOne() -> Bool {
        
        return rows==1 && columns==1
    }
    
    
    func isSet() -> Bool {
      
        return  rows != 0  && columns != 0
    }
}
