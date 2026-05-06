//
//  LogListView.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/07/2023.
//

import SwiftUI

// MARK: --- LogListRow
struct LogListRow: View {
    
    var logEntry: LogEntry
    
    var body: some View {
        
        Text( logEntry.entry + " " )
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .cyan )}
    }
}


// MARK: --- LogList View
struct LogView: View {
    
    @EnvironmentObject var gGlobalAlert: GlobalAlert
    
    var body: some View {
        HStack{
            ScrollView {
                VStack( alignment: .leading, spacing: 0) {
                    ForEach( gGlobalAlert.alertLog ) { row in
                        LogListRow( logEntry: row )
                    } //.padding( [.bottom], -7 )
                }
            }
            Spacer()
        } .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .green )}
        
        // TODO: When Sonoma installed
        //.scrollPosition(initialAnchor: .bottom)

    }
}


