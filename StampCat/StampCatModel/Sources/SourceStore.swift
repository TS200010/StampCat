//
//  SourceStore.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/05/2023.
//

import Foundation
import SwiftUI

@Observable
final class SourceStore: XYGridPresentableProtocol, Identifiable {
    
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
        self.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TableYellow"), selectedFieldsDefault: [.empty])
    }
    
    // Needed for testing
    init( recordsCollection: SourceRecordsCollection ){
        self.recordsCollection = recordsCollection
        self.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TableYellow"), selectedFieldsDefault: [.empty])
    }
    
    func setColumnWidths() -> Void {
        fieldsSelectionData.setColumnWidths( fromCollection: recordsCollection )
    }
    
}
