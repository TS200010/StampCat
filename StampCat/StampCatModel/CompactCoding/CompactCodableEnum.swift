//
//  CompactCodableEnum.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/12/2023.
//

import Foundation

protocol CompactCodeableEnum {
    
    associatedtype T where T:CaseIterable, T:Equatable
    
    static func reCreateFromCompactCode( val: UInt64 ) -> T
}

extension CompactCodeableEnum {

    static func reCreateFromCompactCode( val: UInt64 ) -> T {
        
        if val>=T.allCases.count {
            
            // FIXME: Rectify this hack ... return an optional maybe ...
            // Trouble is, it should never happen so maybe the hack is OK
            // ... if we forget to make .unset the first it should not matter
            // ... as we should never get here anyway.
            // ... Except we might in future if CompactCoded numbers can be entered manually!
            return T.allCases.first!    // This should always be the .unset value
            
        } else {
            
            return T.allCases[ Int(val) as! Self.T.AllCases.Index ]
        }
    }
}
