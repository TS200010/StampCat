//
//  StampStore.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/11/2023.
//

import Foundation
import SwiftUI

@Observable
final class StampStore: XYGridPresentableProtocol, Identifiable {

    typealias XYGridPresentableCollection = StampRecordsCollection
    
    var recordsCollection: StampRecordsCollection
    
    var fieldsSelectionData: FieldsSelectionData
    
    var id = UUID()
    
    init(recordsCollection: StampRecordsCollection, fieldsSelectionData: FieldsSelectionData) {
        self.recordsCollection = recordsCollection
        self.fieldsSelectionData = fieldsSelectionData
    }
    
    // Needed for testing
    init(){
        self.recordsCollection = StampRecordsCollection(name: gUnset)
        self.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TableYellow"), selectedFieldsDefault: [.empty])
    }
    
    // Needed for testing
//    init( recordsCollection: SourceRecordsCollection ){
//        self.recordsCollection = recordsCollection
//        self.fieldsSelectionData = FieldsSelectionData(highlightColour: Color("TableYellow"), selectedFieldsDefault: [.empty])
//    }
//    
    func isValid()-> Bool{
        return recordsCollection.isValid()
    }
    
    func getSummary() -> StampRecordsCollectionSummary {
        return recordsCollection.getStampStoreSummary()
    }
}
