//
//  CellRow.swift
//  XYGridTest
//
//  Created by Anthony Stanners on 30/05/2023.
//

import SwiftUI

struct XYGridRow<XYGridContentType: XYGridPresentableProtocol & Observation.Observable>: View {
    
    var nCols: Int
    var xyGridContent: XYGridContentType
    var row: Int
    @Binding var rowColData: RowColState
    var selected: Bool
    var tapAction: () -> Void
    var showDetail: () -> Void
    var expansion: ((Int) -> (() -> Void)?)? = nil
    
    var body: some View {
        if xyGridContent.recordsCollection.count>0 {
            if nCols == xyGridContent.fieldsSelectionData.selectedFields.count {
                HStack (spacing: 0) {
                    ForEach( (0...nCols-1), id: \.self ) { col in
                        // "if true" below is required otherwise id for each ForEach is not unique - do not understand why!
                        if true {
                            XYGridCell(xyGridContent: xyGridContent,
                                       text: xyGridContent.recordsCollection.getFieldValueAsString(
                                        index: row,
                                        field: xyGridContent.fieldsSelectionData.getField( atIndex: col ) ),
                                       rowNum: row,
                                       colNum: col,
                                       rowColState: $rowColData,
                                       selected: selected,
                                       tapAction: tapAction,
                                       showDetail: showDetail,
                                       expansion: expansion
                            ) // End XYGridCell
                        } // End If
                    } // End ForEach
                }.clipShape(RoundedRectangle(cornerRadius: 5, style: .continuous))
            } else {
                Text("Error: nCols \(nCols) xyGridContent.fieldsSelectionData.selectedFields.count \(xyGridContent.fieldsSelectionData.selectedFields.count)")
            }
        }

        
    }
}

