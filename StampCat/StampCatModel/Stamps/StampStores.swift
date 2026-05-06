//
//  StampStores.swift
//  StampCat
//
//  Created by Anthony Stanners on 26/11/2023.
//

import Foundation
import SwiftUI

@Observable
final class StampStores {
    
    /*private*/ var _stores: [ StampStore.ID : StampStore ] = [:]
    
    private var _master: StampStore?
    
    var masterId: StampStore.ID?
    
    var count: Int { get {
        return _stores.count
    } }
    
    func reset() -> Void {
        
        _stores = [:]
    }
    
    func reset( selectorPolicyId: SelectorPolicy.ID? ) {
        
        _stores[ getStampStoreId(forPolicy: getStampStoreId(forPolicy: selectorPolicyId) )!]!.reset()
    }
    
    
    func remove( id: StampStore.ID? ) {
        if let id {
            if id == masterId {
                _masterId = nil
            } else {
                _stores[ id ] = nil
            }
        }
    }
    
    
    subscript( id: StampStore.ID? ) -> StampStore? {
        
        get {
            if let id {
                if id == masterId {
                    return _master
                } else {
                    return _stores[ id ]
                }
            } else {
                return nil
            }
        }
    }
    
    
    func getStampStoreSummaryList() -> [ StampRecordsCollectionSummary ] {
        
        var list: [ StampRecordsCollectionSummary ] = []
        
        for store in _stores {
//            list.append( (store.value.recordsCollection as! StampStore).getStampStoreSummary() )
            list.append( store.value.recordsCollection.getStampStoreSummary())
        }
        
        return list
    }
    
    
    func deleteStampStore( selectorPolicyId: SelectorPolicy.ID? ){
        
        var stampStoreId = getStampStoreId( forPolicy: selectorPolicyId )
        if let stampStoreId {
            _stores.removeValue(forKey:  stampStoreId)
        }
    }
    
    
    func nextStampStore( from: StampStore.ID? ) -> StampStore.ID? {
//        print (_stores)
        var returnNext = false
        if let from {
            for value in _stores.values {
//                let id = (value.recordsCollection as! StampStore).id
                let id = value.id
                if returnNext {
                    return id
                }
                if id == from {
                    returnNext = true
                }
            }
        }
        return _stores.keys.reversed().first
    }
    
    
    func previousStampStore( from: StampStore.ID? ) -> StampStore.ID? {
        var returnNext = false
        if let from {
            for value in _stores.values.reversed() {
//                let id = (value.recordsCollection as! StampStore).id
                let id = value.id
                if returnNext {
                    return id
                }
                if id == from {
                    returnNext = true
                }
            }
        }
        return _stores.keys.first
    }
    
    
    func getMasterStore () -> StampStore? {
        
        guard masterId != nil else {
            return nil
        }
        
        return _master
    }
    
    
    func setMasterStore( master: StampStore ) {
        
        _master = master
        masterId = master.id
    }
    
    
    func getStampStoreId( forPolicy policyId: SelectorPolicy.ID? ) -> StampStore.ID? {
        
        for store in _stores {
//            let i = (store.value.recordsCollection as! StampStore).selectorPolicy
            let i = store.value.recordsCollection.selectorPolicy
            if let i {
                if i.id == policyId {
//                    return (store.value.recordsCollection as! StampStore).id
                    return store.value.id
                }
            }
        }
        return nil
    }
    
    func isStampListGenerated( for policyId: SelectorPolicy.ID?) -> Bool {
        
        let ss = getStampStoreId( forPolicy: policyId )
        if let ss {
//            return (_stores[ ss ]?.recordsCollection as! StampStore).stampsHaveBeenSelected
            return _stores[ ss ]?.recordsCollection.stampsHaveBeenSelected ?? false
        }
        return false
    }
    
    
    func generateNewStampStore( selectorPolicy: inout SelectorPolicy ) -> StampStore.ID? {
        
//        print( selectorPolicy )
        
        let master = getMasterStore()
        
        if let master {
            
            let recordsCollectionWIP = master.recordsCollection.clone( )
            recordsCollectionWIP.selectorPolicy = selectorPolicy
            recordsCollectionWIP.selectStamps()
            let stampStoreWIP = StampStore(recordsCollection: recordsCollectionWIP, fieldsSelectionData: FieldsSelectionData( highlightColour: Color("TableYellow"), selectedFieldsDefault: selectorPolicy.customFields ) )
            stampStoreWIP.fieldsSelectionData.setColumnWidths(fromCollection: recordsCollectionWIP)
            selectorPolicy.isLocked = true
            recordsCollectionWIP.stampsHaveBeenSelected = true
            _stores[ stampStoreWIP.id ] = stampStoreWIP
            assert( stampStoreWIP.isValid() )
            
            return stampStoreWIP.id
            
        }
        
        return nil
    }
    
}
