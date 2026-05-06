//
//  SourceListingView.swift
//  StampCat
//
//  Created by Anthony Stanners on 15/09/2023.
//

import Foundation

import SwiftUI

let sourceListingFont = Font
    .system(size: 12)
//    .custom("Menlo", size: 11, relativeTo: .body)fixedSize
//    .custom("Abril Fatface", size: 11, relativeTo: .body)
    .monospaced()





struct SourceListingView: View {
    
    @Environment(UIState.self)    var uiState
    
    // TODO: There has to be a better and more efficient way of doing this.
    // ... it is necessary as I cannot get the screen formatting to work fo
    //      (1) TexEdit
    //      (2) THis Listing View
    //      (3) Editing directly in XCode
    //     something is not right the way view is handling tabs. Removing them like this
    //     resolves the problem.
    
    func expandTabs( s: String ) -> String {
        
        var strOut: String = ""
        var chrPos: Int = 0
        for ch in s {
            switch ch {
                case "\t":
                    let spacesToInsert = 4 - chrPos % 4
                    for _ in 1...spacesToInsert {
                        strOut.append( " " )
                    }
                    chrPos += spacesToInsert
                    
                case "\n":
                    strOut.append( ch )
                    chrPos = 0
        
                default:
                    strOut.append( ch )
                    chrPos += 1
            }
        }
        return strOut
    }
    
    var body: some View {

        
        let string1 = uiState.selectedSourceFile?.asString() ?? ""
        let string = expandTabs( s: string1 )
        
        if string != "" {
            HStack {
                ScrollView {
                    Text( string )
                        .font(sourceListingFont)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading) .if( gViewCheck ) { view in view.border( .yellow )}
                        .padding( 10 )
                    
                } .if( gViewCheck ) { view in view.border( .yellow )}
            } .if( gViewCheck ) { view in view.border( .blue )}
        } else {
            Text(gNothingToShow)
        }
    }
}
