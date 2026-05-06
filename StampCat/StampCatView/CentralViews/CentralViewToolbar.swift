//
//  CentralViewToolbar.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/09/2023.
//

import SwiftUI

struct CentralViewToolbar: View {
    
    @Environment(ModelFSM.self)             var modelFSM
    @Environment(UIState.self)              var uiState
    @Environment(StampStores.self) var stampStores
    
    var body: some View {
        
        let headingSize: CGFloat = 170
        
        VStack {
            
            switch modelFSM.centralViewToShow {
                
            case .workflowView,
                 .sourceRecordsView,
                 .sourceListingView,
                 .subSourceRecordsView,
                 .masterStampsView,
                 .selectedStampsView,
                 .selectorPolicyView,
                 .taxonomiesView,
                 .fieldMapView,
                 .JSONView,
                 .logView:
                
                HStack {
                    if modelFSM.centralViewToShow == .selectedStampsView {
                        let id = uiState.selectedStampStoreID
                        if let id {
                            let ss = stampStores[ id ]
                            if let ss {
//                                let name = ss.name
                                Text(modelFSM.centralViewToShow.rawValue + "\n" + ss.recordsCollection.name)
                                    .frame( width: headingSize, alignment: .leading )
                                    .padding( [.leading], 10 )
                            }
                        }
                    } else {
                        Text(modelFSM.centralViewToShow.rawValue )
                            .frame( width: headingSize, alignment: .leading )
                            .padding( [.leading], 10 )
                    }
                    
                    HStack {
                        // MARK: --- Listing View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .sourceListingView ) },
                            name: "textformat.abc",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .sourceListingView )) )

                        // MARK: --- Source Records View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .sourceRecordsView ) },
                            name: "text.and.command.macwindow",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .sourceRecordsView )) )
                        
                        // MARK: --- Master Stamps View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .masterStampsView ) },
                            name: "circle.grid.3x3.fill",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .masterStampsView )) )
                        
                        // MARK: --- Stamp Selector View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .selectorPolicyView ) },
                            name: "plus",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .selectorPolicyView )) )
                        
                        // MARK: --- Selected Stamps View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .selectedStampsView ) },
                            name: "arrowshape.down.circle",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .selectedStampsView )) )

                        
                        // MARK: --- Taxonomies View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .taxonomiesView ) },
                            name: "tree",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .taxonomiesView )) )
                        
                        Divider() .frame( maxHeight: 20 )
                        
                        // MARK: --- FieldMap View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .fieldMapView ) },
                            name: "f.circle",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .fieldMapView )) )
                        
                        // MARK: --- JSON View Button
                        SCToolBarButton(
                            action: { modelFSM.overrideCentralView( centralView: .JSONView ) },
                            name: "j.circle",
                            isSelected: (modelFSM.isCentralViewSelected( centralView: .JSONView )) )
                        
                        // MARK: --- Log View Button
                        if  StampCatApp.gGlobalAlert.consumeErrorAlert(){
                            Button( action: {  modelFSM.overrideCentralView( centralView: .logView )  },
                                    label:  { Image( systemName: "list.bullet") }
                            ) .foregroundColor(
                                Color( nsColor: .red ))
                        } else {
                            SCToolBarButton(
                                action: { modelFSM.overrideCentralView( centralView: .logView ) },
                                name: "list.bullet",
                                isSelected: (modelFSM.isCentralViewSelected( centralView: .logView )) )
                        }
                                               
                    } .buttonStyle( .plain )
                      .frame( maxWidth: .infinity, minHeight: 30 )
                    

                    if modelFSM.centralViewToShow == .selectedStampsView {
                        
                        HStack {
                            
                            Spacer()
                            
                            Button( action: {
                                uiState.selectedStampStoreID = stampStores.previousStampStore( from: uiState.selectedStampStoreID ) },
                                    label:  { Image( systemName: "chevron.backward") }
                            ).frame( width: 10 )
                            
                            Button( action: {
                                uiState.selectedStampStoreID = stampStores.nextStampStore( from: uiState.selectedStampStoreID ) },
                                    label:  { Image( systemName: "chevron.forward") }
                            ).frame( width: 10 )
                            
                        } .buttonStyle( .plain )
//                          .frame( maxWidth: .infinity, minHeight: 30 )
                          .frame( width: headingSize, alignment: .trailing )
                          .padding( [.leading], 10 )
                        
                    } else {
                        // To get the tools in the centre - same size as the heading at left
                        Text("")
                            .frame( width: headingSize, alignment: .leading )
                            .padding( [.leading], 10 )
                    }
                }
                
//                case .subSourceRecordsView:
//                    HStack {
//                        
//                    }
//                
//                Text("CentralView Toolbar for \( modelFSM.centralViewToShow.rawValue ) To Be Implemented")
                
                default:
                    Text("CentralView Toolbar for \( modelFSM.centralViewToShow.rawValue ) To Be Implemented")
            }
            
        } .frame( maxWidth: .infinity, minHeight: 30 )
          .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .red )}
          .if( gViewCheck ) { view in view.border( .green )}
        
        Divider()
            .frame( height: 1 )
    }
}

