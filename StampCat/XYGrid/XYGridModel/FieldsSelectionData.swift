//
//  FieldsSelectionData.swift
//
//  Created by Anthony Stanners on 26/05/2023.
//

import Foundation
import SwiftUI

/// A Class representing a selection of ``EnumAccessibleFieldID``s for display in an ``XYGridPresentable``.
///
/// This type wraps an Array of ``EnumAccessibleFieldID`` together with other related parameters that are needed to display
/// an ``EnumAccessibleRecord``. Such parameters include the field width and highlight colour.
@Observable
class FieldsSelectionData: Codable {

    // MARK: --- Static private properties
    
    private static var _defaultFieldDisplayWidth = 100
    
    // MARK: --- Static methods
    
    // MARK: --- Public properties and methods
    
    // MARK: --- Conformance
    
    enum CodingKeys: CodingKey {
        case selectedFields, highlightColour, _selectedFieldsDisplayWidths, _selectedFieldsDefault
    }
    
    // MARK: --- Internal properties
    
    /// An array of ``EnumAccessibleFieldID``s that represent the selected (and hence displayed) fields.
    var selectedFields: [ EnumAccessibleFieldID ] = []
    
    // FIXME: Why have we got the highlight colour here in the FieldsSelectionData...?
    // ... Feels like it needs need a FieldsAttributes or something like that
    // ... but we also use [ EnumAccessableFieldID ] everywhere so perhaps we should make
    // ... that a Type too.
    
    var highlightColour: Color
     
    // MARK: --- Initialiser
    
    /// Initialiser.
    init( highlightColour: Color, selectedFieldsDefault: [ EnumAccessibleFieldID ] ) {
        
        self.highlightColour = highlightColour
        self._selectedFieldsDefault = selectedFieldsDefault
        reset()
    }
    
    required init( from decoder: Decoder ) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        highlightColour = try container.decode( Color.self, forKey: .highlightColour)
        selectedFields = try container.decode( [ EnumAccessibleFieldID ].self, forKey: .selectedFields )
        _selectedFieldsDefault = try container.decode( [ EnumAccessibleFieldID ].self, forKey: ._selectedFieldsDefault )
        _selectedFieldsDisplayWidths = try container.decode( [ Int ].self, forKey: ._selectedFieldsDisplayWidths )
    }
    
    func encode( to encoder: Encoder ) throws {
        var container = encoder.container( keyedBy: CodingKeys.self )
        try container.encode( highlightColour, forKey: .highlightColour)
        try container.encode( selectedFields, forKey: .selectedFields)
        try container.encode( _selectedFieldsDefault, forKey: ._selectedFieldsDefault)
        try container.encode( _selectedFieldsDisplayWidths, forKey: ._selectedFieldsDisplayWidths)
    }
    
    // MARK: --- Internal methods
    
    /// Adds a Field to this Selection
    func addField( at position: Int ) -> Void {
        
        selectedFields.insert( .empty, at: position )
        _selectedFieldsDisplayWidths.append( 50 )
    }
    
    
    /// Gets the selection at the index supplied.
    /// - Parameter atIndex: The index of interest.
    /// - Returns: the ``EnumAccessibleFieldID`` at that index
    func getField( atIndex: Int) -> EnumAccessibleFieldID {
        
        return selectedFields[ atIndex ]
    }
    
    
    /// Gets the display width of the field at the Index supplied.
    /// - Parameter atIndex: The Index of Interest,
    /// - Returns: the diaplay width of the field at the index supplied.
    func getFieldDisplayWidth( atIndex: Int ) -> Int {
        
        if atIndex > _selectedFieldsDisplayWidths.count-1 {
            return FieldsSelectionData._defaultFieldDisplayWidth
        }
        return _selectedFieldsDisplayWidths[ atIndex ]
    }
      
    
    /// Removes a Field from this Selection
    /// - Parameter atIndex: The index of the field to be removed
    func removeField( atIndex: Int ) -> Void {
        
        if selectedFields.count==1 {
            return
        }
        selectedFields.remove( at: atIndex )
        _selectedFieldsDisplayWidths.remove ( at: atIndex )
    }

    /// Resets this Selection to the fields passed.
    func reset( fields: [EnumAccessibleFieldID] ) -> Void {
        selectedFields = fields
        _selectedFieldsDisplayWidths = Array(repeating: 50, count: selectedFields.count )
        
    }
    
    /// Resets this Selection to its default values.
    func reset() -> Void{
        
        selectedFields = _selectedFieldsDefault
        _selectedFieldsDisplayWidths = Array(repeating: 50, count: _selectedFieldsDefault.count )
    }
    
    
    /// Sets the display width of a field in this Selection.
    /// - Parameters:
    ///   - atIndex: The Index of the field whose display width to set.
    ///   - width: The display width to set.
//    private func setFieldDisplayWidth( atIndex: Int, width: Int ) -> Void {
//        
//        _selectedFieldsDisplayWidths[ atIndex ] = width
//    }

    func setColumnWidths( fromCollection collection: some EnumAccessibleRecordsCollection ) -> Void {
        
        let n = selectedFields.count
        
        if n == 0 { return }
        
        for i in 0...n-1 {
            let w = collection.getWidestFieldWidth( field: selectedFields[ i ] )
//            setFieldDisplayWidth( atIndex: i, width: w )
            _selectedFieldsDisplayWidths[ i ] = w
        }
    }
    
    public func getWidthOf( column: Int ) -> CGFloat {
        
        return CGFloat( getFieldDisplayWidth(atIndex: column) )
    }
    

    // MARK: --- Private properties
    
    // FIXME: We have two arrays here that have to stay in sync (same length) otherwise we crash
    // Only this class needs to be modified to implement a fix
    
    private var _selectedFieldsDisplayWidths: [ Int ] = []

    private var _selectedFieldsDefault: [ EnumAccessibleFieldID ] = []
    
}


