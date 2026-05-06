//
//  NavigatorsCantralView.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/09/2023.
//

import Foundation

import SwiftUI

struct NavigatorsViews: View {
    
//    @Environment(NavigatorsViewState.self) var navigatorsViewState
    @Environment(ModelFSM.self)            var modelFSM
    
    var body: some View {
        
        Group {
            
            switch modelFSM.navigatorToShow {

            case .testNavigator:
                TestNavigator( )

            case .startupNavigator:
                WorkflowNavigator( )
                
            case .sourcesNavigator:
                SourcesNavigator( )

            case .stampSelectionNavigator:
                SelectorsNavigator( )
                
            case .numberingSystemsNavigator:
                TaxonomysNavigator()
                
            case .catalogNavigator:
                Text("Stamp Catalogs View to be developed")
                Spacer()
                
            case .researchNavigator:
                Text("Research View to be developed")
                Spacer()

            }
            
        }
        .frame(maxWidth: .infinity )
        .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .yellow )}
        /*.border( Color( nsColor: .separatorColor ) )*/ .if( gViewCheck ) { view in view.border( .yellow )}
    }
}

