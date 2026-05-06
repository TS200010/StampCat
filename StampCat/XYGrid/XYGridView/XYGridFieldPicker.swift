//
//  XYGridFieldPicker.swift
//  XYGridTest
//
//  Created by Anthony Stanners on 27/05/2023.
//

import Foundation
import SwiftUI
import Observation


struct XYGridFieldPicker<XYGridContentType: XYGridPresentableProtocol & Observation.Observable >: View {
    
    // MARK: --- Global State Properties
    @Environment(\.dismiss) var dismiss
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    
    // MARK: --- Local State Properties
    
    // MARK: --- Static constants
    
    // MARK: --- Helpers

    var body: some View {
        
        @Bindable var xyGridContent = xyGridContent
        
        let nCols = xyGridContent.fieldsSelectionData.selectedFields.count
        Spacer()
        HStack {
            Spacer()
            VStack {
                Spacer()
                ForEach( 0..<nCols, id: \.self){ i in
                    Picker( "Select Column \(i+1)", selection: $xyGridContent.fieldsSelectionData.selectedFields[i] ) {
                            ForEach( EnumAccessibleFieldID.allCases ){ f in
                                if xyGridContent.recordsCollection.containsField( field: f ) {
                                    Text( f.description ).frame( maxWidth: 20 )
                                }
                        } // End ForEach
                    } // End Picker
                } // End ForEach
                Spacer()
             Button("Done") { dismiss() }
            }
            Spacer()
        } // End HStack
        Spacer()
    }
}
