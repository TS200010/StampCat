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
    
    let selection = GridSelection()
    var recordsCollection: SourceRecordsCollection
    
    var fieldsSelectionData: FieldsSelectionData
    
    init(recordsCollection: SourceRecordsCollection, fieldsSelectionData: FieldsSelectionData) {
        self.recordsCollection = recordsCollection
        self.fieldsSelectionData = fieldsSelectionData
    }
    
    convenience init?(layout: SubSourceStore) {
        guard layout.isSet() else { return nil }
        let records = SourceRecordsCollection(records: layout.getSubSourceRecords())
        let fields = records.getSetAndUsedFieldIDs()
        guard !fields.isEmpty else { return nil }
        // Assign coordinates only to display copies, after discovering visible fields.
        for index in records.records.indices {
            records.records[index].recordKey = "R\(index / layout.columns + 1)C\(index % layout.columns + 1)"
        }
        self.init(recordsCollection: records,
                  fieldsSelectionData: FieldsSelectionData(highlightColour: Color("TablePink"),
                                                           selectedFieldsDefault: fields))
        setColumnWidths()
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
