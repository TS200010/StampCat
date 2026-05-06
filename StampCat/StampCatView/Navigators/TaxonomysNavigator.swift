//
//  TaxonomysNavigator.swift
//  StampCat
//
//  Created by Anthony Stanners on 01/10/2023.
//

import Foundation
import SwiftUI

struct TaxonomysNavigator: View {
    
    @Environment(StampStores.self) var stampStores
    @Environment(UIState.self)              var uiState
    @Environment(ModelFSM.self)             var modelFSM
    @Environment(TaxonomyStore.self)        var taxonomyStore
    
    @State var taxonomyEditCreateSheetIsPresented: Bool = false
    
    // TODO: Make Optional
    @State var taxonomyWIP: Taxonomy = Taxonomy()
    
    var body: some View {
        Text( "   Create/Edit Taxonomies and add to Stamp Lists   " )
            .multilineTextAlignment(.center)
//            .padding( 10 )
        
        VStack (alignment: .leading, spacing: 0) {
            
            // MARK: --- Create a Taxonomy
            
            FSMActionButton(stepNo: "  \u{2469}",
                buttonText: "Create Taxonomy",
                buttonAction: {
                    if let sp = stampStores[ uiState.selectedStampStoreID ]?.recordsCollection.selectorPolicy {
                        taxonomyWIP = Taxonomy(featureStack: FramedStack( stack: sp.customFields ))
                    }
                    uiState.selectedTaxonomyId = nil
                    taxonomyEditCreateSheetIsPresented = true
                    if taxonomyStore.records.count > 0 {
                        modelFSM.changeState(trigger: .addTaxonomy )
                    }
                },
                buttonIsEnabled: modelFSM.canAddTaxonomy && stampStores[ uiState.selectedStampStoreID ] != nil,
                undoIsDisplayed: modelFSM.canUndoTaxonomy,
                undoAction: {
                    modelFSM.changeState(trigger: .undo )
                    taxonomyStore.reset()
                }
            )
            
            // MARK: --- List Taxonomies
            
            Spacer(minLength: 5)
            
            TaxonomiesList()
                .padding([.leading, .trailing], 10)
            
            Spacer(minLength: 5)
            
            // MARK: --- Create Catalog(s)
            
            FSMActionButton( stepNo: "  \u{246A}",
                buttonText: "Create Catalogs",
                buttonAction: {
                },
                buttonIsEnabled: modelFSM.canCreateCatalogs,
                undoIsDisplayed: false,
                undoAction:{
                }
            )
        } .frame( maxWidth: .infinity )
          .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .yellow )}
          .sheet( isPresented: $taxonomyEditCreateSheetIsPresented ) {
              TaxonomyEditCreationSheet( taxonomyWIP: $taxonomyWIP )
          }

//        
//        Button( action: {
//            taxonomyEditCreateSheetIsPresented.toggle()
//        } , label: {
//            Text("Edit Selection")
//        })
//        
//        Button( action: {
//            // TODO: need to add action to add selected taxonomy to selected model
//            _addTaxonomyToModel()
//        } , label: {
//            Text("Add selected Taxonomy")
//        })
//        
//        Spacer()
        
    }
    
//    func _addTaxonomyToModel() -> Void {
//        // FIXME: Need to rewrite afer new implementation complete
////        let model = stampStoreVM.getStampStore( id: centralViewState.selectedStampModel )
////        if model != nil {
////            model!.taxonomy = modelTaxonomy.records[ navigatorsViewState.selectedTaxonomyID! ]!
////        }
////        centralViewState.forceRedrawCentralView.toggle()
//    }
//    

    
//    struct xxShowTaxonomyEditCreationSheet: View {
//        
//        @Environment(UIState.self)  var uiState
//        @EnvironmentObject          var modelTaxonomy:  TaxonomyStore
//
//        var body: some View {
//            let id = uiState.selectedTaxonomyID
//            if id != nil {
//                let index = modelTaxonomy.indexOf( uiState.selectedTaxonomyID! )
//                if index != nil {
//                    TaxonomyEditCreationSheet( taxonomyWIP: $modelTaxonomy.records[ index! ], inputFeatureStack: FramedStack( stack: [EnumAccessibleFieldID.country, .backPrint, .gum, .colour, .font ] ) )
//                }
//            } else {
//                TaxonomyEditCreationSheet( taxonomyWIP: Taxonomy(), inputFeatureStack: FramedStack( stack: [EnumAccessibleFieldID.country, .backPrint, .gum, .colour, .font ] ) )
//            }
//        }
//    }
}

