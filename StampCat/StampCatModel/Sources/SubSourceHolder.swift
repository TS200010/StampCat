//
//  SubSourceHolder.swift
//  StampCat
//
//  Created by Anthony Stanners on 20/01/2024.
//

import Foundation
import SwiftUI

@Observable
final class SubSourceHolder: XYGridPresentableProtocol, Identifiable {
    
    typealias XYGridPresentableCollection = SourceRecordsCollection
    
    var recordsCollection: SourceRecordsCollection
    
    var fieldsSelectionData: FieldsSelectionData
    
    init(recordsCollection: SourceRecordsCollection, fieldsSelectionData: FieldsSelectionData) {
        self.recordsCollection = recordsCollection
        self.fieldsSelectionData = fieldsSelectionData
    }
    
        // Needed for testing
    init(){
        self.recordsCollection = SourceRecordsCollection()
        self.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TablePink"), selectedFieldsDefault: [.empty])
    }
    
        // Needed for testing
    init( recordsCollection: SourceRecordsCollection ){
        self.recordsCollection = recordsCollection
        self.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TablePink"), selectedFieldsDefault: [.empty])
    }
    
    func setColumnWidths() -> Void {
        fieldsSelectionData.setColumnWidths( fromCollection: recordsCollection )
    }
    
}
