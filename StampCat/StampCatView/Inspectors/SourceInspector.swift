//
//  SourceInspector.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/09/2023.
//

import Foundation
import SwiftUI

struct SourceInspector: View {
    
    @Environment(SourceStore.self) var sourceStore
    @Environment(UIState.self)     var uiState
    
    var body: some View {
        
        if let row = uiState.sourceSelection.selected?.index(in: sourceStore.recordsCollection) {
            details(row: row)
        } else {
            Text("Select a source record")
        }
    }

    private func details(row: Int) -> some View {
        VStack {
            
            Text("Source Records")
                .padding( [.top], 3 )
            
            HStack{Text("Record No")
                    .frame( width: 100, alignment: .trailing )
                    .foregroundColor( Color( nsColor: .secondaryLabelColor ))
                
                Text("\(row)")
                    .frame( width: 200, alignment: .leading )
                
                Text(" of ... to implement")
                    .frame( width: 200, alignment: .leading )
            }
            
            Divider().padding([.leading, .trailing], 30).frame( height: 10 )
            
            Text("Record Detail")
                .frame( width: 300, alignment: .leading )
                .foregroundColor( Color( nsColor: .secondaryLabelColor ))
            
            let values: [ String ] = sourceStore.recordsCollection.getRecordAsTable( row: row )
            let names:  [ String ] = sourceStore.recordsCollection.getFieldNamesAsTable()

//            VStack{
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
//                }
//                Spacer()
            }
            
//            Spacer()
            
        } // .frame( maxWidth: gInspectorMaxWidth )
//        .frame( maxHeight: 500 )
    }
}
