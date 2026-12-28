//
//  InspectorsViews.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/09/2023.
//

import Foundation
import SwiftUI

struct InspectorsViews: View {
    
    @Environment(UIState.self)              var uiState
    @Environment(ModelFSM.self)             var modelFSM
    @EnvironmentObject                      var globalAlert: GlobalAlert
    
    var body: some View {
        
        // Keep the selected log mounted when another message arrives.
        if globalAlert.logChanged && modelFSM.inspectorToShow != .log {
            
            LogView().onAppear(
                perform: { globalAlert.logChanged = false
//                    print(globalAlert.logChanged)
                }
            )
            
        } else {
            
            Group {
    
                switch modelFSM.inspectorToShow {
                    
                case .contextInspector:
                    
                    switch modelFSM.centralViewToShow {
                        
                    case .emptyView:
                        Text("No Detail Implemented yet - emptyView")
                        Spacer()
                        
                    case .sourceRecordsView:
                        SourceInspector()
                            
                    case .subSourceRecordsView:
                        SourceInspector()
                            
                    case .sourceListingView:
                        SourceListingInspector()
 
                    case .masterStampsView:
                        StampInspector()
                        
                    case .selectedStampsView:
                        StampInspector()
                        
                    case .logView:
                        Text("No Detail Implemented yet - logView")
                        Spacer()
                        
                    case .fieldMapView:
                        Text("No Detail Implemented yet - FieldMapView")
                        Spacer()
                        
                    case .JSONView:
                        Text("No Detail Implemented yet - JSONView")
                        Spacer()
                        
                    case .selectorPolicyView:
                        SelectorPolicyInspector()
                        Spacer()
                        
                    case .discriminatorPolicyView:
                        DiscriminatorPolicyInspector()
                        Spacer()
                        
                    case .catalogView:
                        Text("No Detail Implemented yet - catalogView")
                        Spacer()
                        
                    case .taxonomiesView:
                        TaxonomyInspector()
                        Text("No Detail Implemented yet - taxonomiesView")
                        Spacer()
                        
                    case .researchView:
                        Text("No Detail Implemented yet - researchView")
                        Spacer()
                        
                    case .workflowView:
                        Text("No Detail Implemented yet - workflowView")
                        Spacer()
                    }
                    
                case .log:
                    LogView()
                        .font(Font.custom("Menlo", size: 10))
                        .onChange(of: globalAlert.logChanged, initial: true) { _, changed in
                            if changed { globalAlert.logChanged = false }
                        }
                    
                }
                
            }
//            .frame(maxWidth: .infinity )
            .frame( maxWidth: gInspectorMaxWidth )
            .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .yellow )}
            .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .red )}
        }
    }
}
