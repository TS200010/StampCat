//
//  SCList.swift
//  StampCat
//
//  Created by Anthony Stanners on 02/11/2023.
//

import Foundation

import SwiftUI

// MARK: --- Protocl SCListRecord and Extensions
protocol SCListRecord: Hashable, Identifiable, Equatable, HasAName, CustomStringConvertible {
    
    var id: UUID { get }
}


extension SCListRecord {
    
    // MARK: --- Hashable Conformance
    
    func hash(into hasher: inout Hasher) {
        
        return hasher.combine( id  )
    }
}

// MARK: --- SCListRecordsCollection and Extensions
protocol SCListRecordsCollection: AnyObject, ObservableObject {
    
    associatedtype Record where Record: SCListRecord
    
    var records: [ Record ] { get set }
    
    func reset() -> Void
    
}


extension SCListRecordsCollection {
    
    func indexOf( _ id: UUID? ) -> Int? {
        
        if let id {
            return records.firstIndex( where: { $0.id == id } )
        }
        return nil
    }
    
    
    subscript( _ id: UUID? ) -> Record? {
        
        if let index = indexOf( id ) {
            return records[ index ]
        } else {
            return nil
        }
    }
    
    func save( _ record: Record ) -> Void {
        
        if indexOf( record.id ) == nil {
            records.append( record )
        } else {
            records[ record.id ] = record
        }
    }
}



// MARK: --- DiscriminatorPolicyStore
@Observable
final class DiscriminatorPolicyStore: SCListRecordsCollection {

    typealias Record = DiscriminatorPolicy
    
    var records: [ DiscriminatorPolicy ] = []
    
    init(){
        _init()
    }
    
    private func _init(){

    }
    
    func reset() {
        records = []
        _init()
    }
}


// MARK: ---  TaxonomyStore
@Observable
final class  TaxonomyStore: SCListRecordsCollection {
    
    typealias Record = Taxonomy
    
    var records: [ Taxonomy ] = []
    
    func reset() {
        
        records = []
    }
}


// MARK: --- SCListView< SCListRecordsCollection >

@MainActor
struct SCList<SCListContentType : SCListRecordsCollection>  : View {
    
    var selectionAction: (inout SCListContentType.Record.ID?)->Void
    
    @ObservedObject var scListContent: SCListContentType
    
    @Binding var selectedItem: SCListContentType.Record.ID?
    
    var body: some View {
        
        VStack ( alignment: .leading ) {
            
            Spacer(minLength: 5)
            
            List( scListContent.records, id: \.id, selection: $selectedItem ) { record in
                Text( record.name )
            } .onChange( of: selectedItem ){
                selectionAction( &selectedItem )
            }
            
            Spacer()
            
//        }.frame( width: 280 )
        }.frame( minWidth: 280, maxWidth: .infinity )
            .border( Color( nsColor: .separatorColor ) )

    }
    
    
    struct SCListRow: View {
        
        var rowData: any SCListRecord
        
        var body: some View {
            
            Text(rowData.name)
        }
    }
    
    
}
