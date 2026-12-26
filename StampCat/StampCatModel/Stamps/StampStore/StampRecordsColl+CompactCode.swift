//
//  StampRecordsColl+CompactCode.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/12/2023.
//

import Foundation

// MARK: --- CompactCode support methods

extension StampRecordsCollection {
    
    func getAllFieldValuesFromCompactCode( code: String ) -> String {
        
        guard let v = StampRecord.decodeCompactCode(code) else {
            return "Invalid compact code"
        }
        return v.getAllFieldValuesAsString()
    }
}
