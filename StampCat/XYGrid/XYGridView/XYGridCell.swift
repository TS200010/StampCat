//
//  XYGridCell.swift
//
//  Created by Anthony Stanners on 20/05/2023.
//

import Foundation
import SwiftUI

struct XYGridCell<XYGridContentType: XYGridPresentableProtocol & Observation.Observable>: View {
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    var text: String
    var rowNum: Int
    var colNum: Int
    @Binding var rowColState: RowColState
    var tapAction: (_ row: Int)->Void
    var expansion: ((Int) -> (() -> Void)?)? = nil

    // MARK: --- Local State Properties
    @State private var showRowPopUp = false
    @State private var showFieldPicker = false
    @State private var showSortPicker = false
    
    // MARK: --- Static constants
    
    // MARK: --- Helpers
    private func isEvenRow(row: Int) -> Bool {
        return rowNum % 2 == 0
    }

    // MARK: --- The body
    var body: some View{
        let bkCol = xyGridContent.fieldsSelectionData.highlightColour
//        let bkCol = CustomColour.lightCyan
        // MARK: --- Show this View
        Text( text )
            .font(.system(size: 12, weight: .regular, design: .default))
            .padding( .leading, 5 )
//            .frame(width: XYGridView.frameWidth, height: XYGrid.frameHeight, alignment: .leading)
            .frame(width: xyGridContent.fieldsSelectionData.getWidthOf(column: colNum), height: /*XYGridView.frameHeight*/25, alignment: .leading)
            .background( ( rowColState.highlightCell(row: rowNum, col: colNum) ) ? /*CustomColour.lighterGray*/ bkCol /*CustomColour.myTableColours*/ :
                            ( isEvenRow(row: rowNum) && rowColState.highlightEvenRows( ) ? /*CustomColour.skyBlue*/ Color.init(NSColor.unemphasizedSelectedTextBackgroundColor) : CustomColour.myTableColours )
            ) // End Background
        
        // MARK: --- INTENTS
            // MARK: --- Row Selection
            .onTapGesture( count: 1, perform: {
                tapAction( rowNum )
                rowColState.rowWasSelected(row: rowNum)
            }) // End OnTapGesture
        
            // This sets the Column Widths bfore the View is displayed
//            .onAppear(){
//                xyGridpresentable.setColumnWidths()
//            }
        
            .contextMenu(  menuItems: {
                if rowColState.showColMenu( col: colNum ) {
                    // MARK: --- COLUMN Context Menu
                    // MARK: --- Ascending Sort MenuItem
                    Button ( action: {
                        rowColState.setSort( col: colNum, ascending: true)
                        xyGridContent.recordsCollection.sort( fieldsSelectionData: xyGridContent.fieldsSelectionData, cols: rowColState.getSortingCols() )
                    } )
                        { Text("Ascending") }
                    
                    // MARK: --- Descending Sort MenuItem
                    Button ( action: {
                        rowColState.setSort( col: colNum, ascending: false)
                        xyGridContent.recordsCollection.sort( fieldsSelectionData: xyGridContent.fieldsSelectionData, cols: rowColState.getSortingCols() )
                    } )
                        { Text("Descending") }
                    
                    // MARK: --- Divider
                    Divider()
                    
                    // MARK: --- Reset Sort MenuItem
                    Button ( action: {
                        rowColState.resetSort()
                    } )
                        { Text("Reset Sort") }
                    
                    // MARK: --- Set Column Widths
                    Button ( action: {
                        xyGridContent.fieldsSelectionData.setColumnWidths( fromCollection: xyGridContent.recordsCollection )
                    } )
                        { Text("Set Column Widths") }
                    
                } else {
                    
                    // MARK: --- ROW Context Menu
                    // MARK: --- Show Detail MenuItem
                    Button ( action: {
                        rowColState.selectedRowNumber = rowNum
                        rowColState.isRowShowingDetailSheet.toggle() } )
                        { Text("Field Detail") }
                    
                    // MARK: --- Divider
                    Divider()
                    
                    // MARK: --- Select Fields MenuItem
                    Button ( action: {
                        rowColState.resetSort()
                        showFieldPicker.toggle() } )
                        { Text("Select Fields") }
                    
                    // MARK: --- Reset Fields MenuItem
                    Button ( action: {
                        rowColState.resetSort()
                        xyGridContent.fieldsSelectionData.reset()
                        xyGridContent.fieldsSelectionData.setColumnWidths( fromCollection: xyGridContent.recordsCollection ) } )
                        { Text("Reset Fields") }
                    
                    if let expand = expansion?(rowNum) {
                        Button("Expand", action: expand)
                    }
                } // End if/else
            }) // End .contextMenu
        
        // MARK: --- Show Detail Sheet
        .sheet(isPresented: $rowColState.isRowShowingDetailSheet) {
            XYGridRecordDetailSheet<XYGridContentType>( xyGridContent: xyGridContent, row: rowColState.selectedRowNumber ?? 0 )
        } // End Sheet
        
        // MARK: --- Show Field Picker
        .sheet(isPresented: $showFieldPicker ) {
            XYGridFieldPicker<XYGridContentType>( xyGridContent: xyGridContent )
                .onDisappear() {
                    xyGridContent.fieldsSelectionData.setColumnWidths( fromCollection: xyGridContent.recordsCollection )
                }
        } // End Sheet
 
        // MARK: --- Show Sort Picker
        .sheet(isPresented: $showSortPicker ) {
            XYGridSortPicker( xyGridContent: xyGridContent )
        } // End Sheet
    } // End Body
} // End Cell View


