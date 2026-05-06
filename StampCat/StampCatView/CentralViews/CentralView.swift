//
//  CentralView.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/08/2023.
//

import SwiftUI

struct CentralView: View {
    
    @Environment(StampStores.self) var stampStores
    @Environment(UIState.self)     var uiState
    @Environment(ModelFSM.self)    var modelFSM
    
    func tapAction( rowTapped: Int ) -> Void {
        uiState.selectedStampRecord = rowTapped
        // FIXME: Is this OK to do this. seems a bit HACKy
        modelFSM.overrideInspector(inspector: .contextInspector)
    }
    
    
//    @ViewBuilder
    var body: some View {
        
        VStack (spacing: 0) {

            // MARK: --- Body of Central View
            Text("as")
                
//                switch modelFSM.centralViewToShow {
//                    
//                case .sourceListingView:
//                    SourceListingView()
//                    
//                case .sourceRecordsView:
//                    SourceRecordsView()
//                        
//                case .subSourceRecordsView:
//                    SubSourceRecordsView()
//                    
//                case .masterStampsView:
//                    MasterStampsView()
//                    
//                case .selectedStampsView:
//                    SelectedStampsView()
//                    
//                case .selectorPolicyView:
//                    SelectorPoliciesView()
//                    
//                case .logView:              
//                    LogView()
//                        .font(Font.custom("Menlo", size: 12))
//                    
//                case .fieldMapView:
//                    FieldMapView( )
//                    
//                case .JSONView:
//                    JSONView( )
//                        .frame(maxWidth: .infinity, maxHeight: .infinity)
//
//                case .taxonomiesView:       
//                    TaxonomiesView()
//                        .frame(maxWidth: .infinity, maxHeight: .infinity)
//                
//                default:
//                    Text("CentralView Toolbar for \( modelFSM.centralViewToShow.rawValue ) To Be Implemented")
//
//                }
            } .frame(maxWidth: .infinity, maxHeight: .infinity)
              .background( Color( NSColor.textBackgroundColor ) )
    }
}

