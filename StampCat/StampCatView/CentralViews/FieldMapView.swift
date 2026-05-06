//
//  fieldMapView.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/07/2023.
//

import SwiftUI

// MARK: --- fieldMap View
struct FieldMapView: View {
    
    @Environment(UIState.self)              var uiState
    @Environment(StampStores.self) var stampStores
    
    // TODO: Refactor this helper it is used elswhere
    func createGrid(nCols: Int, width: CGFloat ) -> [GridItem] {
        
        var g:[GridItem] = []
        for _ in 0...nCols-1{
            g.append(GridItem(.fixed( width ), spacing: 0))
        }
        return g
    }
    
    // TODO: Sort out the Magic Numbers
    let headColWidth: CGFloat = 150
    
    var body: some View {
        
        let id = uiState.selectedStampStoreID
        if let id {
            let stampStore = stampStores[ id ]
            if let stampStore {
                //                FieldMapView( stampStoreVM: xyGridContent )
                //                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                
                let map = stampStore.recordsCollection.createStampfieldMap()
                let nRows = map.rowCount
                
                if (nRows == 0) {
                    Text("FieldMap has not been created yet.")
                }
                
                if (nRows > 0) {
                    let nCols = map.map[0].count
                    if (nCols > 0) {
                        let columns = createGrid( nCols: nCols, width: 10 )
                        let rowHeadings = createGrid( nCols: 1, width: headColWidth)
                        
                        // MARK: --- Show this View
                        HStack {
                            VStack {
                                // MARK: Layout spacer
                                // ... creates the empty "Top Left Box"
                                Text("")
                                    .frame(height: 150 )
                                    .frame( width: headColWidth )
                                // MARK: Row Headings
                                LazyVGrid( columns: rowHeadings, alignment: .trailing, spacing: 2 ){
                                    ForEach( ( 0...nRows-1 ), id: \.self) { i in
                                        let rowName = map.rowHeadings[ i ]
                                        Text( rowName )//.padding([.leading])
                                            .frame( height: 18 )
                                    }
                                }
                                .frame( width: headColWidth )
                            }.frame( width: headColWidth )
                            
                            VStack {
                                // MARK: Column Headings
                                HStack {
                                    ZStack (alignment: .bottomLeading){
                                        ForEach( (0...nCols-1), id: \.self) { i in
                                            let offset = i * 20
                                            Text( map.colHeadings[ i ] )
                                                .rotationEffect(.degrees( -45 ),anchor: UnitPoint(x: 0, y: 0) )
                                                .offset(x:CGFloat(offset), y:75)
                                        }
                                    }
                                    .frame(height: 150 )
                                    // .background( .blue )
                                    Spacer() // Need this to push the headings to the left
                                }
                                
                                // MARK: The fieldMap itself
                                LazyVGrid( columns: columns, alignment: .leading ) {
                                    VStack ( spacing: 0 ) {
                                        ForEach( 0...nRows-1, id: \.self ) { i in
                                            fieldMapRow(map: map, row: i, nCols: nCols)
                                        }
                                    }
                                }// .background( .yellow )
                            }
                            Spacer()
                        }
                    }
                }
            } else { Text(gNothingToShow) }
        } else { Text(gNothingToShow) }
    }
}

// MARK: --- fieldMapRow
struct fieldMapRow: View {
    var map: EnumAccessibleFieldMap
    var row: Int
    var nCols: Int
    var body: some View {
        HStack (spacing: 0) {
            ForEach( (0...nCols-1), id: \.self ) { j in
                // TODO: "if true" below is required otherwise id for each ForEach is not unique
                if true {
                    fieldMapCell(map: map, row: row, col: j)
                } // End If
            } // End ForEach
        }
    }
}

// MARK: --- fieldMapCell
struct fieldMapCell: View {
    var map: EnumAccessibleFieldMap
    var row: Int
    var col: Int
    var body: some View {
        Rectangle()
            .frame( width: 20, height: 20 )
            .foregroundColor( map.map[row][col] ? .green : .red  )
            .border(.black, width: 1)
    }
}



