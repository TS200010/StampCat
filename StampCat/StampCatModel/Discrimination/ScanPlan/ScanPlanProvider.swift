//
//  ScanPlanProvider.swift
//  StampCat
//
//  Created by Anthony Stanners on 27/07/2023.
//

import Foundation

public struct ScanPlanProvider {
    
    var count: Int { get {
        return scanPlan.count
    }}
    
    var hasFurtherPlans: Bool { get {
        return !(nextPlan>count)
    }}
    private var scanPlan: ScanPlan
    private var nextPlan = 0
    
    
    init( forNItems num: Int, inTotalItems total: Int) {
        scanPlan = ScanPlan.makeScanPlan( forNItems: num, inTotalItems: total )
    }
    
    mutating func getNextPlan() -> [Bool] {
        if (nextPlan<scanPlan.count) {
            let p = scanPlan.plan[nextPlan]
            nextPlan+=1
            return p
        }
        return []
    }
}
