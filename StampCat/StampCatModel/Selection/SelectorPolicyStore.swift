//
//  SelectorPolicyStore.swift
//  StampCat
//
//  Created by Anthony Stanners on 08/12/2023.
//

import Foundation


@Observable
final class SelectorPolicyStore: SCListRecordsCollection {

    typealias Record = SelectorPolicy
    
    var records: [ SelectorPolicy ] = []
    
    init(){
        _init()
    }
    
    
    private func _init(){
        records.append( SelectorPolicy(name:"Default-Average-Mint", depth: .averageDepth, mintUsed: .mint) )
        records.append( SelectorPolicy(name:"Fewest-Average-Mint",  depth: .averageDepth, mintUsed: .mint) )
    }
    
    
    subscript( id: SelectorPolicy.ID? ) -> SelectorPolicy? {
        
        if let index = indexOf( id ) {
            return records[ index ]
        }
        return nil
    }
    
    
    func reset() {
        records = []
        _init()
    }
    
    
    func policyIsGenerated( policy: SelectorPolicy.ID? ) -> Bool {
    
        if let policy {
            let index = indexOf( policy )
            if let index {
                return records[ index ].isLocked
            }
        }
        
        return false
    }
    
}
