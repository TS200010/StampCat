//
//  EnumAccessibleRecord.swift
//
//  Created by Anthony Stanners on 29/05/2023.
//

import Foundation

///# ``EnumAccessibleRecord``

// MARK: --- TypeAlias for RecordKey
typealias RecordKey = String

// MARK: --- Protocol for EnumAccessible Records
///
/// A type whose `var` properties are accessible using an ``EnumAccessibleFieldID``
///
/// This type is for use in conjunction with ``XYGridPresentable``.
///
/// ``EnumAccessibleRecord``s are rarely displayed in their entirety and may also be displayed in any order. This functionality cannot be easily
/// implemented with the base constructs provided by Swift and SwiftUI.
///
/// With ``EnumAccessibleRecord``, software needing to refer to its properties need only track the
/// ``EnumAccessibleFieldID``s of interest. When Views need to display a property(field)
/// the reference is resolved to a description of that property {field).
protocol EnumAccessibleRecord: Codable, CompactCodeable {
    
    /// Given an  ``EnumAccessibleFieldID`` of a field (property) returns the value of that field as a String.
    /// If the record does not implement the requested property, the string "Field Not Used" is returned.
    /// - Parameter field: ID of a field
    /// - Returns: Value of identified property as a String
    func getFieldValueAsStringFromEnum( field: EnumAccessibleFieldID ) -> String
    
    /// A key to identify the record uniquely
    var  recordKey: RecordKey { get set }
    
    var  name: String { get set }
    
}


// MARK: --- Extensions

extension EnumAccessibleRecord {
    
    /// Given an ``EnumAccessibleFieldID`` returns `true` if this record contains a supplied field.
    /// - Parameter field: The ``EnumAccessibleFieldID`` of interest
    /// - Returns: `true` if this record contains `field`
    func recordContainsField( field: EnumAccessibleFieldID ) -> Bool {
        
        return getFieldValueAsStringFromEnum( field: field ) != EnumAccessibleFieldID.fieldNotUsed
    }
    
    
    /// Returns a string of all the fields present in the record separated by newline characters.
    /// - Returns: The string referenced above
    func getAllFieldValuesAsString( ) -> String {
        
        var sWIP: String = ""
        for field in EnumAccessibleFieldID.allCases {
            if recordContainsField( field: field ) {
                sWIP = sWIP + "\n" +  getFieldValueAsStringFromEnum( field: field )
            }
        }
        return sWIP
    }
    
    func getSetAndUsedFieldIDs() -> Set< EnumAccessibleFieldID > {
        
        var fieldIDsWIP: Set< EnumAccessibleFieldID > = []
        
        for fieldID in EnumAccessibleFieldID.allCases {
            if recordContainsField( field: fieldID ) {
                if getFieldValueAsStringFromEnum( field: fieldID ) != gUnset {
                    fieldIDsWIP.insert( fieldID )
                }
            }
        }
        
        return fieldIDsWIP
    }
    
    
    /// Returns a string represention that can be used by `Equatable` to compare two ``EnumAccessibleRecord``.
    /// A strict `Equatable` comparison would not yield valid results as we want `Equatable` to be a Philatelic comparison.
    /// - Returns: A String.
    func getAllFieldValuesForEquatable( ) -> String {
        
        // For comparison of records we do not want the keys (and potentially any other
        // non philatelitic stuff) to be part of the comparison
        // ... thus we do not want the recordKey, sourcePaneList and aliases to be included
        // FIXME: We also need to treat Value as a special case otherwise 1/2p is in the wrong place in a sort
        var sWIP: String = ""
        for field in EnumAccessibleFieldID.allCases {
            if recordContainsField( field: field ) {
                if (field != .recordKey) && (field != .sourcesList) && (field != .aliases) && (field != .sourceName) && (field != .sourceFileName ){
                    sWIP = sWIP + "\n" +  getFieldValueAsStringFromEnum( field: field )
                }
            }
        }
        return sWIP
    }
    
}



