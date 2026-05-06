//
//  XYGridCell.swift
//
//  Created by Anthony Stanners on 20/05/2023.
//

import Foundation
import SwiftUI

struct XYGridCell<XYGridContentType: XYGridPresentableProtocol & Observation.Observable>: View {
    
    // MARK: --- Global State Properties
    // FIXME: HACK: We should not be doing this.
    // FIXME: Its for feeding back the effect of a tap to select a row.
    @Environment(UIState.self)   var uiState
    @Environment(ModelFSM.self)  var modelFSM
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    var text: String
    var rowNum: Int
    var colNum: Int
    @Binding var rowColState: RowColState
    var tapAction: (_ row: Int)->Void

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
                // FIXME: Two Sources of Truth ... need to get out of this somehow.
                rowColState.rowWasSelected( row: rowNum )
                
                // FIXME: Again all part of the same HACK to get the rowNum out of here on a tap gesture
                // FIXME: Ah!! Perhaps we can pass in a closure to perform when a row is tapped!
                uiState.selectedStampRecord = ( modelFSM.centralViewToShow == .masterStampsView ?  rowNum : uiState.selectedStampRecord )
                
                uiState.selectedStampRecord = ( modelFSM.centralViewToShow == .selectedStampsView ?  rowNum : uiState.selectedStampRecord )
                
                uiState.selectedSourceRecord = ( modelFSM.centralViewToShow == .sourceRecordsView ?  rowNum : uiState.selectedSourceRecord )
                
                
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
                    
                    // MARK: --- Expand Row MenuItem
                    Button ( action: {
                        modelFSM.overrideCentralView(centralView: .subSourceRecordsView )
                    } )
                        { Text("Expand") }
                    // TODO: Need to disable if there are no sub-source records
                        .disabled(false)
                    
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


