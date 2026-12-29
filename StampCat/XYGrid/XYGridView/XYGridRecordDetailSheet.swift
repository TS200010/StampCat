//
//  XYGridRecordDetailSheet.swift
//
//  Created by Anthony Stanners on 26/05/2023.
//

import Foundation
import SwiftUI

struct XYGridRecordDetailSheet<XYGridContentType: XYGridPresentableProtocol & Observation.Observable>: View {
    
    // MARK: --- Global State Properties
    @Environment(\.dismiss) var dismiss
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    let recordID: GridRowID
    
    // MARK: --- Local State Properties
    
    // MARK: --- Static constants
    
    // MARK: --- Helpers
    
    var body: some View {
        VStack{
            HStack{
                Spacer(minLength: 20)
                Text( xyGridContent.recordsCollection.getAllFieldNames( ) )
                if let row = recordID.index(in: xyGridContent.recordsCollection) {
                    Text(xyGridContent.recordsCollection.getAllFieldValues(index: row))
                }
                Spacer(minLength: 20)
            }
            Button("Done", role: .cancel ) { dismiss() }
            Spacer(minLength: 20)
        }.frame(minWidth: 200, maxWidth: .infinity, minHeight: 250, maxHeight: .infinity)
    }
}
