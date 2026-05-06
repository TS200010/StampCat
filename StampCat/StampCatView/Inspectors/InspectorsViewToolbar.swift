//
//  InspectorsToolbar.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/09/2023.
//

import Foundation
import SwiftUI

struct InspectorsViewToolbar: View {

    @Environment(ModelFSM.self)            var modelFSM
    
    var body: some View {
//        VStack( spacing:0 ) {
            HStack( alignment: .center ) {
                
                Button (action: {
                    modelFSM.overrideInspector(inspector: .contextInspector )
                }, label:  { Image( systemName: "contextualmenu.and.cursorarrow") }
                ).foregroundColor( ( modelFSM.isInspectorSelected( inspector: .contextInspector )) ?
                                   Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                Button (action: {
                    modelFSM.overrideInspector(inspector: .log )
                }, label:  { Image( systemName: "list.bullet") }
                ).foregroundColor( (modelFSM.isInspectorSelected( inspector: .log )) ?
                                   Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
            }
            .frame( maxWidth: gInspectorMaxWidth, minHeight: 30 )
            .buttonStyle( .plain )
            .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .red )}
//            .overlay( LeftBorder().stroke( Color( nsColor: .separatorColor ), lineWidth: 1) )
            .leftBorder()
            /*.border( Color( nsColor: .separatorColor ) )*/ .if( gViewCheck ) { view in view.border( .green )}

            
        }
//        .frame( maxWidth: 300, minHeight: 30 )
//        Divider()
//            .frame(height: 1)
//    }
}
