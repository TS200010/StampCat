//
//  XYGridTitleCell.swift
//
//  Created by Anthony Stanners on 20/05/2023.
//

import Foundation
import SwiftUI


struct XYGridTitleCell<XYGridContentType: XYGridPresentableProtocol>: View {
    
    // MARK: --- Global State Properties
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    var text: String
    var colNum: Int
    
    @Binding var rowColState: RowColState
    
    // MARK: --- Local State Properties
    
    // MARK: --- Static constants
    
    // MARK: --- Helpers

    // MARK: --- The Body
    var body: some View{
        // MARK: --- Show this View
//        col = xyGridpresentable.model.columnCount()
        let bkCol = xyGridContent.fieldsSelectionData.highlightColour
        HStack (spacing: 0) {
            Text( text )
                .font(.system(size: 12, weight: .regular, design: .default))
                .padding(.leading, 5 )
//                .frame(width: xyGridpresentable.getColumnWidth(col: col), height: XYGridView.frameHeight, alignment: .leading)
                .frame(width: xyGridContent.fieldsSelectionData.getWidthOf(column: colNum), height: 30, alignment: .leading)
            //            .background( Color.init(NSColor.unemphasizedSelectedTextBackgroundColor) )
                .background (
                    //        ( rowColData.isColSelected && rowColData.selectedColNumber==colNum ? CustomColour.lemonYellow : Color.init(NSColor.unemphasizedSelectedTextBackgroundColor) )
                    ( rowColState.highlightTitle( col: colNum) ) ? bkCol : Color.init(NSColor.unemphasizedSelectedTextBackgroundColor)
                )
        }

            .onTapGesture( count: 1, perform: {
                rowColState.colWasSelected( col: colNum )
            })
        
            .contextMenu(  menuItems: {
                // MARK: --- COLUMN Context Menu
                // MARK: --- Ascending Menu Item
                Button ( action: {
                    rowColState.setSort( col: colNum, ascending: true)
                    xyGridContent.recordsCollection.sort( fieldsSelectionData: xyGridContent.fieldsSelectionData, cols: rowColState.getSortingCols() )
                } )
                { Text("Ascending") }
                
                // MARK: --- Descending Menu Item
                Button ( action: {
                    rowColState.setSort( col: colNum, ascending: false)
                    xyGridContent.recordsCollection.sort( fieldsSelectionData: xyGridContent.fieldsSelectionData, cols: rowColState.getSortingCols() )
                } )
                { Text("Descending") }
                
                Divider()
                
                // MARK: --- Reset Sort Menu Item
                Button ( action: {
                    rowColState.resetSort()
                } )
                    { Text("ResetSort") }
                
                Divider()
                
                // MARK: --- Add Column Menu Item
                Button ( action: {
                    xyGridContent.fieldsSelectionData.addField( at: colNum )
                    xyGridContent.fieldsSelectionData.setColumnWidths( fromCollection: xyGridContent.recordsCollection )
                } )
                    { Text("Add Column") }
                
                // MARK: --- Remove Column Menu Item
                Button ( action: {
                    xyGridContent.fieldsSelectionData.removeField( atIndex: colNum )
                    xyGridContent.fieldsSelectionData.setColumnWidths( fromCollection: xyGridContent.recordsCollection )
                } )
                    { Text("Remove Column") }
                
            }) // End ContextMenu

    } // End Body
} // End TitleCell View
