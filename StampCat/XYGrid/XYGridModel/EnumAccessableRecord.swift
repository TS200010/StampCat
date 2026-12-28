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
    
    /// A copy stripped of identity, provenance, annotations and derived links.
    var philatelicSignature: Self { get }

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

    func isPhilatelicallyIdentical(to other: Self) -> Bool where Self: Equatable {
        philatelicSignature == other.philatelicSignature
    }
}
