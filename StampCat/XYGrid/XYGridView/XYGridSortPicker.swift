//
//  XYGridSortPicker.swift
//
//  Created by Anthony Stanners on 28/05/2023.
//

import Foundation

import SwiftUI

struct XYGridSortPicker<XYGridContentType: XYGridPresentableProtocol & Observation.Observable>: View {
    
    // MARK: --- Global State Properties
    @Environment(\.dismiss) var dismiss
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    
    // MARK: --- Local State Properties
    
    // MARK: --- Static constants
    
    // MARK: --- Helpers

    var body: some View {
        
        @Bindable var xyGridVM = xyGridContent
        
        let nCols = xyGridVM.fieldsSelectionData.selectedFields.count
        
        Spacer()
        HStack {
            Spacer()
            VStack {
                Spacer()
                ForEach( 0..<nCols, id: \.self){ i in
                    Picker( "Select Column To", selection: $xyGridVM.fieldsSelectionData.selectedFields[i] ) {
                            ForEach( EnumAccessibleFieldID.allCases ){ f in
                                if xyGridVM.recordsCollection.containsField( field: f ) {
                                    Text( f.description ).frame( maxWidth: 20 )
                                }
                        } // End ForEach
                    } // End Picker
                } // End ForEach
                Spacer()
             Button("Done") { dismiss() }
            }
            Spacer()
        }
        Spacer()
    }
}
