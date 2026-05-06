//
//  StampRecordsCollectionSummary.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/12/2023.
//

import Foundation


struct StampRecordsCollectionSummary: Hashable, Identifiable, Equatable {
    
    var stampStoreName: String  = ""
    var stampSelectorPolicyName: String = ""
    var taxonomyName: String = ""
    var stampsCount: Int = 0
    var dateAndTime: String = ""
    var id = UUID()
}

