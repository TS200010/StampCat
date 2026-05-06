//
//  XYGridPresentable.swift
//
//  Created by Anthony Stanners on 20/05/2023.
//

import Foundation
import SwiftUI
import Observation


// MARK: --- Base Class for the XYGridView ViewModel

/// A protocol for a type that can be presented in an XYGrid
///
/// An XYGrid is a View within which an ``EnumAccessibleRecordsCollection`` Model is displayed.
///
/// The fields from the Model that are displayed are enumerated in a ``FieldsSelectionData``
///
/// An XYGrid is a View that supports the following
/// * A large ( >> 10) number of Columns
/// * A variable number of Columns selectable dynamically
/// * A selectable Column order
/// * A large numer of Rows (100's)
/// * Row and Column highlighting on selection
/// * Context menus for Rows and Columns

protocol XYGridPresentableProtocol: AnyObject {
    
    associatedtype XYGridPresentableCollection where XYGridPresentableCollection: EnumAccessibleRecordsCollection
       
    /// The data to be presented in an ``XYGrid``.
    var recordsCollection: XYGridPresentableCollection { get set }
    
    /// The Fields of a Model to be presented together with formatting options.
    var fieldsSelectionData: FieldsSelectionData { get set }
    
    func reset()
    
    func appendRecord( record: EnumAccessibleRecord )
    
    
}

extension XYGridPresentableProtocol {
    
    func reset() {
        
        recordsCollection.reset()
        fieldsSelectionData.reset()
    }
    
    func appendRecord( record: EnumAccessibleRecord ) {
        recordsCollection.appendRecord( record: record )
    }
    
    subscript( _ i: Int ) -> EnumAccessibleRecord {
        return recordsCollection[ i ]
    }
}

