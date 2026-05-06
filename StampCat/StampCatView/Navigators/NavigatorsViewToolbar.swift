//
//  NavigatorsViewToolbar.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/09/2023.
//

import SwiftUI

struct NavigatorsViewToolbar: View {
    
    @Environment(UIState.self)             var uiState
    @Environment(ModelFSM.self)            var modelFSM
    
    var body: some View {
        VStack (spacing: 0 ) {
            HStack ( alignment: .center ) {
                
                // MARK: --- Test Button
                Button (action: {
                    modelFSM.overrideNavigator(navigator: .testNavigator)
                    modelFSM.overrideCentralView(centralView: .emptyView)
                }, label:  { Image( systemName: "tengesign.square.fill") }
                ).foregroundColor( ( modelFSM.isNavigatorSelected( navigator: .testNavigator ) ) ?
                                   Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                // MARK: --- Home - Workflow View Button
                Button (action: {
                    modelFSM.overrideNavigator(navigator: .startupNavigator)
                    modelFSM.overrideCentralView(centralView: .workflowView)
                }, label:  { Image( systemName: "house") }
                ).foregroundColor( ( modelFSM.isNavigatorSelected( navigator: .startupNavigator ) ) ?
                                   Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                // MARK: --- Choose Sources and Generate Stamps Master Button
                Button (action: {
                    modelFSM.overrideNavigator(navigator: .sourcesNavigator)
                    modelFSM.overrideCentralView(centralView: .sourceListingView)
                }, label:  { Image( systemName: "folder.circle") }
                ).foregroundColor( (modelFSM.isNavigatorSelected( navigator: .sourcesNavigator ) ) ?
                                   Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                // MARK: --- Add/Delete Discriminator Policies and Generate Stamp Lists Button
                Button (action: {
                    // FIXME: This will not always be Stamps Master, will depend where we left off
                    modelFSM.overrideNavigator(navigator: .stampSelectionNavigator)
                    modelFSM.overrideCentralView(centralView: .masterStampsView )
                }, label:  { Image( systemName: "aqi.medium") }
                ) .foregroundColor( (modelFSM.isNavigatorSelected( navigator: .stampSelectionNavigator )) ?
                                    Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                // MARK: Add/Delete Taxonomies and Generate Catalogs Button
                Button (action: {
                    modelFSM.overrideNavigator(navigator: .numberingSystemsNavigator)
                    modelFSM.overrideCentralView(centralView: .taxonomiesView)
                }, label:  { Image( systemName: "textformat.123") }
                ) .foregroundColor( (modelFSM.isNavigatorSelected( navigator: .numberingSystemsNavigator ) ) ?
                                    Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                // MARK: --- View Catalogs Button
                Button (action: {
                    modelFSM.overrideNavigator(navigator: .catalogNavigator)
                    modelFSM.overrideCentralView(centralView: .catalogView)
                }, label:  { Image( systemName: "doc.richtext") }
                ) .foregroundColor( (modelFSM.isNavigatorSelected( navigator: .catalogNavigator )) ?
                                    Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                Divider() .frame( maxHeight: 20 )
                
                // MARK: --- Research Button
                Button (action: {
                    modelFSM.overrideNavigator(navigator: .researchNavigator)
                    modelFSM.overrideCentralView(centralView: .researchView)
                }, label:  { Image( systemName: "graduationcap") }
                ) .foregroundColor( (modelFSM.isNavigatorSelected( navigator: .researchNavigator )) ?
                                    Color( nsColor: .controlAccentColor) : Color( nsColor: .controlTextColor ))
                
                
            }
            .frame( maxWidth: .infinity, minHeight: 30 )
            .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .red )}
            /*.border( Color( nsColor: .separatorColor ) )*/ .if( gViewCheck ) { view in view.border( .green )}
                .buttonStyle( .plain )
        }
        Divider()
            .frame(height: 1)
        
    }
}
