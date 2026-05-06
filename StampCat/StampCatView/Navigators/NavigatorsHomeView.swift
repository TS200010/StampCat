//
//  MainSidebar.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/08/2023.
//

import SwiftUI


struct NavigatorsHomeView: View {
     
//    @State fileprivate var whichNavigator: WorkflowSteps = .home
    
//    @Binding var whichCentralView: CentralViews
    
//    @EnvironmentObject fileprivate var navigatorsViewState: NavigatorsViewState
//    @EnvironmentObject fileprivate var modelFSM: modelFSM
    
    var body: some View {
        
        VStack ( spacing: 0 ) {
            
            NavigatorsViewToolbar( )

            NavigatorsViews( )
            
        }
        .background( Color( nsColor: .windowBackgroundColor ) )
        /*.border( Color( nsColor: .separatorColor ) )*/ .if( gViewCheck ) { view in view.border( .cyan )}
    }
}
