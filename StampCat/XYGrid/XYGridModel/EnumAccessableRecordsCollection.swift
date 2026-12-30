//
//  EnumAccessibleRecordsCollection.swift
//
//  Created by Anthony Stanners on 29/05/2023.
//

import Foundation
import SwiftUI

// MARK: --- Protocol for a collection of EnumAccessibleRecords

/// A type for a random access collection of ``EnumAccessibleRecord``s.
protocol EnumAccessibleRecordsCollection: Codable, Identifiable, AnyObject, HasAName {
    
    associatedtype Record where Record: EnumAccessibleRecord
    
    /// The Records forming the Collection.
    var  records: [ Record ] { get set }
    
    /// An id to identify this type.
    var  id: UUID { get }
    
    /// The Date this collection was created.
    var createdOn: Date { get }
    
    /// Allows the Records to be accessed by subscripting the Collection
    subscript( _ i: Int ) -> Record { get }
    
}


// MARK: --- Extensions and Default Implementations

extension EnumAccessibleRecordsCollection {
    
    // MARK: --- Static
   
    // MARK: --- Public

    // MARK: --- Conformance
    
    // MARK: --- Internal
    
    /// Returns the i'th Record
    subscript( _ i: Int ) -> EnumAccessibleRecord {
        get {
            return records[ i ]
        }
    }
    
    
    /// Resets this collection
    func reset() {
        
        records = []
    }
    
    
    /// Appends a Record to this Collection.
    /// - Parameter record: The record to append.
    func appendRecord( record: EnumAccessibleRecord ) -> Void {
        
        records.append( record as! Self.Record )
    }
    
    
    ///Determines if this Collection contains Records with a specified Field.
    /// - Parameter field: The Field of interest.
    /// - Returns: A Boolean.
    func containsField( field: EnumAccessibleFieldID ) -> Bool {
        
        // TODO: Make this work even if there are no records.
        // This same issue was fixed xomewhere else
//        var rec = Record()
        if records.count>0 {
            return records[0].recordContainsField( field: field )
        }
        return false
    }
    
    
    /// The number of Records in this Collection.
    var count: Int { get {
        
        return records.count
    }}
    
    
    /// Prints all the Records to the console.
    func dump() -> Void {
        
        print( records )
    }
    
    
    /// The date and time this collection was created aas a String
    var dateTimeAsString: String { get {
        
        return createdOn.formatted( date: .abbreviated, time: .shortened )
    }}
    
    
    /// Creates a String of all the Field Names (Names of the Columns) used in this Collection separated by newline characters.
    /// - Returns: The String created
    func getAllFieldNames( ) -> String {
        
        var sWIP: String = ""
        // TODO: This can be done with a reduce...
        for field in EnumAccessibleFieldID.allCases {
            if containsField( field: field ) {
                sWIP = sWIP + "\n" +  field.description + ": "
            }
        }
        return sWIP
    }
    
    
    /// Creates a table of all the fields of the identified Record
    /// - Parameter row: The row of interest.
    /// - Returns: An Array of Strings of the fields of the Record at row ``row``
    func getRecordAsTable( row: Int ) -> [ String ] {
        // TODO: This can be done with a reduce...
        var tableWIP: [ String ] = []
        if row >= 0 {
            for field in EnumAccessibleFieldID.allCases {
                if containsField( field: field ) {
                    tableWIP.append(  getFieldValueAsString( index: row, field: field ) )
                }
            }
        }
        return tableWIP
    }
    
    ///
    func getAliases( row: Int ) -> String {
        
        return records[ safe: row ]?.getFieldValueAsStringFromEnum(field: .aliases ) ?? ""
    }
    
    
    func getFieldNamesAsTable( ) -> [ String ] {
        // TODO: This can be done with a reduce...
        var tableWIP: [ String ] = []
        for field in EnumAccessibleFieldID.allCases {
            if containsField( field: field ) {
                tableWIP.append( field.description )
            }
        }
        return tableWIP
    }
    
    /// Creates a String of all the Field values in a Record in this Collection, separated by newline characters.
    /// - Parameter row: The row of interest
    /// - Returns: THe String created
    func getAllFieldValues( index: Int ) -> String {
        
        return records[ index ].getAllFieldValuesAsString()
    }
    
    
    /// For the identified Field, determines the width (in characters) of the largest value of a Field in the collection.
    /// - Parameter field: The Field of interest.
    /// - Returns: Largest width in characters.
    func getWidestFieldWidth( field: EnumAccessibleFieldID ) -> Int {
        
        var fieldWidth = 10
        if records.count==0 {
            return fieldWidth
        }
        for i in 0...records.count-1 {
            let f = getFieldValueAsString(index: i, field: field).count
            if f > fieldWidth {
                fieldWidth = f
            }
        }
        
        // TODO: Replace these Magic Numbers with a properly considered formula
        // It seems that larger field widths require smaller adjustment
        return fieldWidth*7 + 90/fieldWidth
    }
    
    
    /// Gets the value of a Field in the indexed Record of the collection.
    /// - Parameters:
    ///   - index: The index (row) of interest.
    ///   - field: the Field of Interest
    /// - Returns: The value of the indexed Record as a String.
    func getFieldValueAsString( index: Int, field: EnumAccessibleFieldID ) -> String {
        
        var strWIP = ""
        if records.indices.contains(index) {
            strWIP = records[ index ].getFieldValueAsStringFromEnum( field: field )
        }
        if (strWIP=="") { strWIP = "Empty" }
        return strWIP
    }
    
    
    /// Gets a Record from this Collection.
    /// - Parameter key: The key of the Record of interest.
    /// - Returns: The Record with the key of interest or `nil` if not present.
    func getRecord( key: String ) -> EnumAccessibleRecord? {
        
        for i in 0...count-1 {
            if records[i].recordKey == key {
                return records[ i ]
            }
        }
        return nil
    }
    
    /// Creates a list of all the FieldIDs used (ie not Unset) in any of the ``Record``s of the Colection
    /// - Returns: An Array of FieldIDs used
    func getSetAndUsedFieldIDs() -> [ EnumAccessibleFieldID ] {
        
        var fieldIDsWIP: Set< EnumAccessibleFieldID > = []
        
        for record in records {
            let fieldIDs = record.getSetAndUsedFieldIDs()
            fieldIDsWIP = fieldIDsWIP.union( fieldIDs )
        }
        return Array( fieldIDsWIP )
    }
    
    
    /// Sorts the Collection
    /// - Parameters:
    ///   - fieldsSelectionData: A FieldsSelecionData structure
    ///   - cols: An array of Optional OrdinalSortedCol
    public func sort( fieldsSelectionData: FieldsSelectionData, cols: [ OrdinalSortedCol? ] ) -> Void {
        
        var fieldSortedCols: [ FieldSortedColumnDef ] = []
        for i in 0..<cols.count {
            if cols[i]==nil { return }
            let j:Int = cols[i]!.col
            let f = fieldsSelectionData.getField( atIndex: j )
            let fsc = FieldSortedColumnDef(field: f, ascending: cols[i]!.ascending)
            fieldSortedCols.append( fsc )
        }
        sort( columnsToSort: fieldSortedCols )
    }
    
    
    /// Merges another Collection into this Collection.
    /// If a duplicate Record is found, a GlobalAlert is created. The new Record replaces the one already in this Collection.
    /// - Parameter from: The Collection to merge in.
    func merge(from: some EnumAccessibleRecordsCollection, summary: String? = nil) -> Void {
        
        func _tryAddingRecord( rec: EnumAccessibleRecord ) -> Void {
            //FIXME: Need to compare content as well as just keys?
            if !_findItem(key: rec.recordKey ) {
                appendRecord( record: rec )
            } else {
                let error = "EnumAccessibleRecordsCollection: Source record with key: \(rec.recordKey) already exists. It was replaced.\n "
                StampCatApp.gGlobalAlert.publish(alert: error, type: .error)
                _deleteItem(key: rec.recordKey)
                records.append( rec as! Self.Record )
            }
        }
        
        func _findItem( key: String ) -> Bool {
            for item in records {
                if item.recordKey==key{
                    return true
                }
            }
            return false
        }
        
        func _deleteItem( key: String ) -> Void {
            for (index, item) in records.enumerated() {
                if item.recordKey == key {
                    records.remove( at: index )
                }
            }
        }
        
        for item in from.records {
            _tryAddingRecord(rec: item)
        }
        
        let info = summary ?? "Source (\(from.name)) merged into (\(name))."
        StampCatApp.gGlobalAlert.publish(alert: "\(info)", type: .information )
    }
    
    
    /// Rests this Collection to the default sort order.
    func resetSort() -> Void {
        
        // TODO: Implement something here if we decide a sort reset reverts to some earlier sort state
    }
    
    
    /// Sorts this Collection into the order defined.
    /// - Parameter columnsToSort: An Array of ``FieldSortedColumnDef`` defining the desired sort fields and whether they are sorted in ascenting or descinding order.
    func sort( columnsToSort: [ FieldSortedColumnDef ] ) -> Void {
        
        func _compare( lhs: String, rhs: String, ascending: Bool ) -> Bool {
            
            if ascending {
                return lhs < rhs
            } else {
                return lhs > rhs
            }
        }
        
        func _sort( index: Int, lhs: EnumAccessibleRecord, rhs: EnumAccessibleRecord ) -> Bool {
            
            // Just get out if there is nothing to sort on
            if columnsToSort.count == 0 {
                return true
            }
            // If we have reached the end of the sort columns then the return result is that for the previous index
            if index == columnsToSort.count {
                return _compare( lhs: lhs.getFieldValueAsStringFromEnum(field: columnsToSort[index-1].field),
                                rhs: rhs.getFieldValueAsStringFromEnum(field: columnsToSort[index-1].field),
                                ascending: columnsToSort[index-1].ascending )
            }
            // If the current fields are equal then we have to dive deeper in our sort
            if lhs.getFieldValueAsStringFromEnum( field: columnsToSort[index].field ) == rhs.getFieldValueAsStringFromEnum( field: columnsToSort[index].field ) {
                return _sort( index: index+1, lhs: lhs, rhs: rhs )
            } else {
                return _compare( lhs: lhs.getFieldValueAsStringFromEnum(field: columnsToSort[index].field),
                                rhs: rhs.getFieldValueAsStringFromEnum(field: columnsToSort[index].field),
                                ascending: columnsToSort[index].ascending )
            }
        }
        
        records.sort { (lhs: EnumAccessibleRecord, rhs: EnumAccessibleRecord) -> Bool in
            return _sort(index: 0, lhs: lhs, rhs: rhs )
        }
    }
     
    // MARK: --- Private
}
