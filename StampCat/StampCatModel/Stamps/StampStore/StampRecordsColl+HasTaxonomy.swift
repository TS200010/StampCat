//
//  StampRecordsColl+HasTaxonomy.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/12/2023.
//

import Foundation

// MARK: --- HasTaxonomy Conformance (Required functions)

extension StampRecordsCollection {
    
    func applyTaxonomy() {
        
        guard !(taxonomy == nil) else {
            
            // For each rank in the taxonomy
            
            
            for element in records {
                
                
            }
            
            return
        }
    }
    
}
