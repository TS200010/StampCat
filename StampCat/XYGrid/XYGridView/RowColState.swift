//
//  RowColState.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/08/2023.
//

import Foundation
import SwiftUI

// MARK: --- Helper Struct

struct OrdinalSortedCol {
    
    var sortOrdinal: Int
    var col: Int
    var ascending: Bool = true
}


@Observable class RowColState{

    private var isRowSelected: Bool = false
    private var isColSelected: Bool = false
    private var highlight: Bool = true
            var selectedRowNumber: Int? = nil
    private var selectedColNumber: Int? = nil
            var isRowShowingDetailSheet: Bool = false
    private var sortedCols: [ OrdinalSortedCol? ] = [ ]
    
    func getSortingCols() -> [ OrdinalSortedCol? ] {
        
        return sortedCols
    }
    
    func isAscending( col: Int ) -> Bool {
        
        return getSortedCol( col: col )?.ascending ?? false
    }
    
    func sortColumn( col: Int ) -> Int {
        
        return getSortedCol( col: col )?.sortOrdinal ?? 0
    }
    
    private func getSortedCol( col: Int ) -> OrdinalSortedCol? {
        
        return sortedCols.first(where: {$0?.col == col}) ?? nil
    }
    
    func colIsSortedCol( col: Int ) -> Bool {
        
        let col = getSortedCol( col: col )
        return col != nil
    }
    
    func setSort( col: Int, ascending direction: Bool ) -> Void {
        
        for i in 0..<sortedCols.count {
            // Columns already sorted on so just update direction
            if sortedCols[ i ]?.col == col {
                sortedCols[ i ]?.ascending = direction
                return
            }
        }
        // if not already there, add a new Sort column
        let newSort = OrdinalSortedCol( sortOrdinal:sortedCols.count+1 ,col: col, ascending: direction )
        sortedCols.append( newSort )
    }
    
    func resetSort() -> Void {
        
        sortedCols = []
    }

    func highlightEvenRows() -> Bool {
        
        return highlight
    }
    
    func highlightCell( row: Int, col: Int ) -> Bool {
        
        if ( isRowSelected && selectedRowNumber==row ) || ( isColSelected && selectedColNumber==col ) {
            return true
        }
        return false
    }
    
    func showColMenu( col: Int ) -> Bool {
        
        return isColSelected && col==selectedColNumber
    }
    
    func highlightTitle( col: Int ) -> Bool {
        
        if ( isColSelected && selectedColNumber==col ) {
            return true
        }
        return false
    }
    
    func rowWasSelected( row: Int ) {
        
        isRowSelected = true
        isColSelected = false
        highlight = true
        selectedRowNumber = row
        selectedColNumber = nil
    }
    
    func colWasSelected( col: Int ) {
        
        isRowSelected = false
        isColSelected = true
        highlight = false
        selectedRowNumber = nil
        selectedColNumber = col
    }
}
