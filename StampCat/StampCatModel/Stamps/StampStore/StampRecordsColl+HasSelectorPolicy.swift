//
//  StampRecordsColl+HasSelectorPolicy.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/12/2023.
//

import Foundation

// MARK: --- HasSelectorPolicy Conformance (Required functions)

extension StampRecordsCollection {
    
    func selectStamps() {
        
        name = selectorPolicy!.name
        selectorPolicy!.isLocked = true
        _unsetFieldsNotSelected()
        var seen: Set< String > = []
        var result: [ StampRecord ] = []
        for element in records {
            if seen.insert( element.getAllFieldValuesForEquatable() ).inserted {
                result.append(element)
            } else {
                for i in 0...result.count-1 {
                    if element == result[ i ] {
                        result[ i ].aliases.append(stamp: element.recordKey)
                    }
                }
            }
        }
        stampsHaveBeenSelected = true
        records = result
    }
    
    
    private func _unsetFieldsNotSelected( ) -> Void {
        
        if let selectorPolicy  {
            let fields = selectorPolicy.fieldsToConsider()
            for (index, _) in records.enumerated() {
                for field in EnumAccessibleFieldID.allCases {
                    if !fields.contains( field ) {
                        records[index].unsetFieldValueFromEnum( field: field )
                    }
                }
            }
        }
    }
    
}
