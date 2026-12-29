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


// Keys are unique within a collection, not across different stamp lists.
struct GridRowID: Identifiable, Hashable {
    let collectionID: UUID
    let key: RecordKey
    var id: Self { self }

    func index<C: EnumAccessibleRecordsCollection>(in collection: C) -> Int? {
        guard collection.id == collectionID else { return nil }
        return collection.records.firstIndex { $0.recordKey == key }
    }
}

extension EnumAccessibleRecordsCollection {
    var gridRowIDs: [GridRowID] {
        records.map { GridRowID(collectionID: id, key: $0.recordKey) }
    }
}

@Observable final class GridSelection {
    var selected: GridRowID?

    // Called on reordering, filtering and collection replacement, including empty lists.
    func reconcile(with rows: [GridRowID]) -> GridRowID? {
        guard let selected else { return nil }
        guard rows.contains(selected) else {
            self.selected = nil
            return nil
        }
        return selected
    }
}

@Observable class RowColState{

    private var isColSelected: Bool = false
    private var highlight: Bool = true
    private var selectedColNumber: Int? = nil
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
    
    func highlightCell( selected: Bool, col: Int ) -> Bool {
        
        if selected || ( isColSelected && selectedColNumber==col ) {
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
    
    func rowWasSelected() {
        
        isColSelected = false
        highlight = true
        selectedColNumber = nil
    }
    
    func colWasSelected( col: Int ) {
        
        isColSelected = true
        highlight = false
        selectedColNumber = col
    }
}
