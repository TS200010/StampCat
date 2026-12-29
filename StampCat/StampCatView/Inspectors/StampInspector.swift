//
//  StampInspector.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/09/2023.
//

import Foundation
import SwiftUI

struct StampInspector: View {
    
    @Environment(ModelFSM.self) private var modelFSM
    @Environment(SourceStore.self) private var sourceStore
    @Environment(StampStores.self) var stampStores
    @Environment(UIState.self)     var uiState
    
    var body: some View {
        
        VStack ( spacing: 0 ) {
            
            let index = modelFSM.centralViewToShow == .masterStampsView
                ? stampStores.masterId : uiState.selectedStampStoreID
            if let index {
                
                let stampStore = stampStores[ index ]
                if let stampStore {
                    
                    if let selectedRecord = uiState.stampSelection.selected?.index(in: stampStore.recordsCollection) {

                        Text( stampStore.recordsCollection.name )
                            .padding( [.top], 3 )
                        
                        HStack{
                            
                            Text("Record No")
                                .frame( width: 100, alignment: .trailing )
                                .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                            
                            
                            Text("\(selectedRecord)")
                                .frame( width: 200, alignment: .leading )
                                .font( .system(size: 10) )
                            
                        }
                        
                        Divider().padding([.leading, .trailing], 30).frame( height: 10 )
                        
                        Text("Discriminator Policy")
                            .frame( width:300, alignment: .leading )
                            .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                        
//                        if ( (stampStore.recordsCollection as!StampStore).id != stampStores.masterId ) {
                        if ( stampStore.recordsCollection.id != stampStores.masterId ) {
                            Group {
                                
                                HStack {
                                    
//                                    let policy = (stampStore.recordsCollection as! StampStore ).discriminatorPolicy
                                    let policy = stampStore.recordsCollection.discriminatorPolicy
                                    Text("Policy")
                                        .frame( width:100, alignment: .trailing )
                                        .font( .system(size: 10) )
                                        .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                                    
                                    if policy != nil {
                                        Text( "\(policy!.description)" )
                                            .frame( width:200, alignment: .leading )
                                            .font( .system(size: 10) )
                                    }
                                    
                                }
                                
                            } .frame( width: 250 )
                              .background( Color( nsColor: .textBackgroundColor ))
                              .border( Color( nsColor: .separatorColor ) )
                            
                        } else {
                            
                            Text( "Master Stamp List has no Discriminator Policy")
                                .font( .system(size: 10) )
                        }
                        
                        Divider().padding([.leading, .trailing], 30).frame( height: 10 )
                        
                        Text("Record Detail")
                            .frame( width: 300, alignment: .leading )
                            .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                        
                        let names: [ String ]   = stampStore.recordsCollection.getFieldNamesAsTable()
                        let values: [ String ]  = stampStore.recordsCollection.getRecordAsTable( row: selectedRecord )
                        
                        VStack{
                            
                            ForEach( Array(zip(names, values)), id: \.0) { item in
                                
                                HStack{
                                    Text( "\(item.0)" )
                                        .frame( width:100, alignment: .trailing )
                                        .font( .system(size: 10) )
                                        .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                                    
                                    Text( "\(item.1)" )
                                        .frame( width:200, alignment: .leading )
                                        .font( .system(size: 10) )
                                }
                            }
                        }
                        
                        let types = stampStore.recordsCollection[selectedRecord]
                            .possibleSourceTypes(in: sourceStore.recordsCollection)
                            .map(\.rawValue).sorted()
                        if !types.isEmpty {
                            LabeledContent("Source types", value: types.joined(separator: ", "))
                        }

                        let aliases = stampStore.recordsCollection.getAliases( row: selectedRecord ).description
                        
                        Divider().padding([.leading, .trailing], 30).frame( height: 10 )
                        
                        Text("Aliases")
                            .frame( width: 300, alignment: .leading )
                            .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                        
                        HStack{
                            Text("Same stamps")
                                .frame( width:100, alignment: .trailing )
                                .font( .system(size: 10) )
                                .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                            
                            Text( aliases )
                                .frame( width:200, alignment: .leading )
                                .font( .system(size: 10) )
                            
                        } .frame( width: 250 )
                          .background( Color( nsColor: .textBackgroundColor ))
                          .border( Color( nsColor: .separatorColor ) )
                        //                }
                        
//                        let s = (stampStoreVM.recordsCollection as! StampStore).getDiscriminatorAsString( row: selectedRecord )
                        let s = stampStore.recordsCollection.getDiscriminatorAsString( row: selectedRecord )
                        
                        if s != "" {
                            
                            Divider().padding([.leading, .trailing], 30).frame( height: 10 )
                            
                            Text("Discriminator")
                                .frame( width: 300, alignment: .leading )
                                .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                            
                            HStack{
                                
                                Text( "Fields" )
                                    .frame( width:100, alignment: .trailing )
                                    .font( .system(size: 10) )
                                    .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                                
                                Text( "\(s)" )
                                    .frame( width:200, alignment: .leading )
                                    .font( .system(size: 10) )
                                
                            } .frame( width: 250 )
                                .background( Color( nsColor: .textBackgroundColor ))
                                .border( Color( nsColor: .separatorColor ) )
                            
                        }
                        
                        Spacer()
                    }
                }
                
            } else {
                
                Spacer()
                
            }
        }
    }
}
