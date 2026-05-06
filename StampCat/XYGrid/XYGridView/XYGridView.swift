//
//  XYGridView.swift
//
//  Created by Anthony Stanners on 20/05/2023.
//

import Foundation
import SwiftUI

enum _Focusable: Hashable {
   case none
   case row(id: Int)
}

// TODO: Change the scrolling behaviour so thaat we do not have to scroll all the way to the right
// TODO: ... to get to the vertical scroll bar.
// ... perhaps can use https://betterprogramming.pub/simultaneously-scrolling-scrollviews-in-swiftui-2e8ef70ee993
// ... Its on GitHub too
//
// ... and here https://stackoverflow.com/questions/71122712/swiftui-pin-headers-in-scrollview-which-has-vertical-and-horizontal-scroll-in-e
//
//

// MARK: --- XYGrid
struct XYGridView<XYGridContentType: XYGridPresentableProtocol & Observation.Observable> : View  {
    
    // MARK: --- Global State Properties
    @Environment(UIState.self)   var uiState
    @Environment(ModelFSM.self)  var modelFSM
    
    // MARK: --- Injected Properties
    var xyGridContent: XYGridContentType
    var tapAction: (Int)->Void
    
    // MARK: --- Initialisers

    // MARK: --- Local State Properties
    // FIXME: Why is RowColState this not in UIState?
    @State private var rowColState = RowColState()

    // TODO: Focussed is not working correctly. We can select and our row cursor moves up and down
    // ... but the focus is lost once the cursor moves.
//    @FocusState private var focused: EnumAccessibleRecord.ID?
    @FocusState private var focussedRow: _Focusable?

    
    // MARK: --- Local Properties

    
    
    // MARK: --- Constants
//    let frameHeight: CGFloat = 25
//    let leadingPadding: CGFloat = 5
    
    // MARK: --- Helpers
    private func _createGrid(nCols: Int) -> [GridItem]{
        
        var g:[GridItem] = []
        for i in 0...nCols-1{
            g.append(GridItem(.fixed(xyGridContent.fieldsSelectionData.getWidthOf(column: i)), spacing: 0))
        }
        return g
    }
    
    // MARK: --- The body
    var body: some View {
        
        let nRows: Int = xyGridContent.recordsCollection.count
        let nCols: Int = xyGridContent.fieldsSelectionData.selectedFields.count

        if (nCols > 0) && (nRows > 0) {
            let columns = _createGrid(nCols: nCols)

            // MARK: --- Show this View
            VStack (spacing: 0) {
                
                ScrollView ( .horizontal ) {
                    
                    // MARK: Headings
                    HStack (spacing: 0) {
                        
                        LazyVGrid(columns: columns, alignment: .leading, spacing: 0 ){
                            
                            ForEach((0...nCols-1), id: \.self) { i in
                                let colName = xyGridContent.fieldsSelectionData.getField( atIndex: i ).description
                                let colPrefix = ( rowColState.isAscending( col: i ) ? "\u{25b2}" : "\u{25bc}") + String(rowColState.sortColumn( col: i ))
                                let colHeader = ( rowColState.colIsSortedCol( col: i ) ? (colPrefix + " " + colName) : colName)
                                XYGridTitleCell(xyGridContent: xyGridContent,
                                                text: colHeader,
                                                colNum: i,
                                                rowColState: $rowColState
                                )
                            }
                        }
                    }

                    // MARK: Data
                    ScrollViewReader { proxy in
                        
                        ScrollView ( .vertical ) {
                            
                            Spacer(minLength: 3)
                            
                            LazyVGrid( columns: columns, alignment: .leading, spacing: 0 ) {
                                
                                VStack( spacing: 0 ) {
                                    
                                    ForEach( (0...nRows-1), id: \.self) { i in
                                        
                                        XYGridRow( nCols: nCols,
                                                   xyGridContent: xyGridContent,
                                                   row: i,
                                                   rowColData: $rowColState,
                                                   tapAction: tapAction )
                                            .focusable( true )
                                            .onKeyPress( keys: [.downArrow, .upArrow] ) { press in
                                                switch press.key {
                                                    case .downArrow:
                                                        if rowColState.selectedRowNumber != nil {
                                                            // FIXME: This is all a mess like tapGesture
                                                            // FIXME: Multiple sources of truth that does not even work!
                                                            if rowColState.selectedRowNumber! < nRows-1 {
                                                                rowColState.selectedRowNumber! += 1

                                                            }
                                                            tapAction( rowColState.selectedRowNumber! )
                                                            rowColState.rowWasSelected( row: rowColState.selectedRowNumber! )
                                                            uiState.selectedSourceRecord = ( rowColState.selectedRowNumber! )
                                                            uiState.selectedStampRecord = ( rowColState.selectedRowNumber! )
                                                            focussedRow = .row(id: rowColState.selectedRowNumber ?? 0)
                                                        }
                                                    case .upArrow:
                                                        if rowColState.selectedRowNumber != nil {
                                                            if rowColState.selectedRowNumber! >= 1 {
                                                                rowColState.selectedRowNumber! -= 1
                                                            }
                                                            tapAction( rowColState.selectedRowNumber! )
                                                            rowColState.rowWasSelected( row: rowColState.selectedRowNumber! )
                                                            uiState.selectedSourceRecord = ( rowColState.selectedRowNumber! )
                                                            uiState.selectedStampRecord = ( rowColState.selectedRowNumber! )
                                                            focussedRow = .row(id: rowColState.selectedRowNumber ?? 0)
                                                        }
                                                    default:
                                                        break
                                                }
                                                return .handled
                                            }
                                            .focused( $focussedRow, equals: .row(id: rowColState.selectedRowNumber ?? 0 ) )

//                                            .focused( $focussedRow, equals: .row(id: rowColState.selectedRowNumber ?? 0) )
//                                            .focused( $focussedRow, equals: .row(id: 10) )

//                                            .onAppear {
//                                                focussedRow = .row(id: 1)
//                                                print( "\(String(describing: focussedRow))" )
//                                            }
                                    }
                                    // .id( UUID()) // This may speed things up per Hudson - HackingWithSwift
                                }

                            }
                        }
                    }
                }
            }                                             
//            .onAppear { DispatchQueue.main.async {
//                focussedRow = _Focusable.row(id: 1)
//                focussedRow = _Focusable.none
//                let v = _Focusable.row(id:1)
//                print(v)
//                print( "\(String(describing: $focussedRow))" )
//            }
//            }
        } else {
            Text( gNothingToShow )
        }
    }
}
    
