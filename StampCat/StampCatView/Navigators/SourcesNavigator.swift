//
//  SourcesNavigator.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/09/2023.
//

import SwiftUI
// import OutlineView


struct SourcesNavigator: View {
    
    @Environment(SourceStore.self) var sourceStore
    @Environment(StampStores.self) var stampStores
    @Environment(UIState.self)     var uiState
    @Environment(ModelFSM.self)    var modelFSM
    
    @State var showTaxonomyCreationSheet: Bool = false
    
    var body: some View {
        
        @Bindable var uiState = uiState
        @Bindable var sourceStore = sourceStore
        
        Text( "Add Sources and Generate Stamps Master" )
            .multilineTextAlignment(.center)
        
        VStack (/*alignment: .leading,*/ spacing: 0) {
                
            Spacer(minLength: 5)
            
//            // MARK: TEMPORARILY HERE FOR FAST TESTING
//            FSMActionButton(stepNo: "  \u{246B}",
//                      buttonText: "Create Taxonomy",
//                      buttonAction:
//                        {
//                            showTaxonomyCreationSheet.toggle()
//                        },
//                      buttonIsEnabled: true,
//                      undoIsDisplayed: false,
//                      undoAction:
//                        {
//                        }
//            )
            
            // MARK: --- Actions: Choose SourceFile or Directory
            
            FSMActionButton( stepNo: "  \u{2461}",
                buttonText: "Add Source File or Directory",
                buttonAction: {
                    let panel = NSOpenPanel()
                    panel.allowsMultipleSelection = false
                    panel.canChooseDirectories = true
                    if ( panel.runModal() == .OK ) {
//                        (sourceStore.recordsCollection as! SourceStore).sourceURL = panel.url
                        sourceStore.recordsCollection.sourceURL = panel.url
                        uiState.selectedSourceFile = panel.url
                        modelFSM.changeState( trigger: .addSource )
                    }
                },
                buttonIsEnabled: modelFSM.canChooseSources,
                undoIsDisplayed: modelFSM.canBacktrackChooseSources,
                undoAction: {
                    // FIXME: Duplicated code below
//                    (sourceStore.recordsCollection as! SourceStore).sourceURL = URL(string: gNoURL)
                    sourceStore.recordsCollection.sourceURL = URL(string: gNoURL)
                    uiState.selectedSourceFile = URL(string: gNoURL)
                    modelFSM.changeState(trigger: .undo )
                }
            )
            
            
            // MARK: --- Source Files/Directories Tree Listing

            let fm = FileManager.default
//            let tree = fm.getTree( url: (sourceStore.recordsCollection as! SourceStore).sourceURL )
//            let u: URL = sourceStore.recordsCollection.sourceURL
            let tree = fm.getTree( url: sourceStore.recordsCollection.sourceURL )
            List( tree, id: \.id, children: \.children, selection: $uiState.selectedSourceFile ) { item in
                Text( item.value )
                    .onChange( of: uiState.selectedSourceFile ) {
                        modelFSM.overrideCentralView(centralView: .sourceListingView )
                    }
            } .contextMenu {
                Button( action: {
                    // FIXME: Duplicated code  above
                    modelFSM.changeState(trigger: .undo )
//                    (sourceStore.recordsCollection as! SourceStore).sourceURL = URL(string: gNoURL)
                    sourceStore.recordsCollection.sourceURL = URL(string: gNoURL)
                    uiState.selectedSourceFile = URL(string: gNoURL)
                } )
                { Text("Delete") }
            }

            // MARK: --- Actions: Import and Master Source List
            
            FSMActionButton ( stepNo: "  \u{2462}",
                buttonText: "Import/Create Master Sources List",
                buttonAction: {
                    StampCatApp.gGlobalAlert.reportingImportErrors {
                        sourceStore.recordsCollection.importAndGenerateMasterSourcesList()
                    }
                    sourceStore.fieldsSelectionData.setColumnWidths( fromCollection: sourceStore.recordsCollection )
                    modelFSM.changeState( trigger: .generateMasterSourcesList )
                },
                buttonIsEnabled: modelFSM.canCreateMasterSourcesList,
                undoIsDisplayed: modelFSM.canBackTrackMasterSourcesList,
                undoAction: {
                    sourceStore.reset( )
                    modelFSM.changeState(trigger: .undo )
                }
            )
                
            // MARK: --- Actions: Create Master Source List
            
            FSMActionButton ( stepNo: "  \u{2462}",
                buttonText: "Generate Master Sources List",
                buttonAction: {
                    StampCatApp.gGlobalAlert.reportingImportErrors {
                        sourceStore.recordsCollection.generateMasterSourcesList()
                    }
                    sourceStore.fieldsSelectionData.setColumnWidths( fromCollection: sourceStore.recordsCollection )
                    modelFSM.changeState( trigger: .generateMasterSourcesList )
                },
                buttonIsEnabled: modelFSM.canCreateMasterSourcesList,
                undoIsDisplayed: modelFSM.canBackTrackMasterSourcesList,
                undoAction: {
                    sourceStore.reset( )
                    modelFSM.changeState(trigger: .undo )
                }
            )
            
//            Divider()
            
//            Spacer(minLength: 5)
            
            // MARK: --- Actions: Create Master Stamps List
            
            FSMActionButton( stepNo: "  \u{2463}",
                buttonText: "Generate Master Stamps List",
                buttonAction: {
//                    let id = sourceStore.recordsCollection.createMasterStampStore( stampStores: stampStores )
                    uiState.selectedStampStoreID
                        = sourceStore.recordsCollection.createMasterStampStore(stampStores: stampStores )
                    modelFSM.changeState( trigger: .generateMasterStampList )
                },
                buttonIsEnabled: modelFSM.canCreateMasterStampsList,
                undoIsDisplayed: modelFSM.canBacktrackMasterStampsList,
                undoAction: {
                    stampStores.reset()
                    uiState.selectedStampStoreID = nil
                    modelFSM.changeState( trigger: .undo )
                }
            )
            
//            Spacer(minLength: 5)
            
            // MARK: --- Actions: Move on to Stamp Selection
            
            FSMActionButton ( stepNo: "  \u{2464}",
                        buttonText: "Start Stamp Selection",
                        buttonAction: {
                            // No actual action takes place, just navigation
                            modelFSM.changeState( trigger: .startStampSelection )
                        },
                        buttonIsEnabled: modelFSM.canStartStampSelection,
                        undoIsDisplayed: modelFSM.canUndoStampSelectorPolicies,
                        undoAction: {
                            modelFSM.changeState(trigger: .undo )
                        }
            )
        }  .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .green )}
           .frame( maxWidth: .infinity )
        
        // FIXME: Remove this, Only here to allow fast testing of Taxonomy
           .sheet( isPresented: $showTaxonomyCreationSheet ) {
//               TaxonomyEditCreationSheet( taxonomyWIP: Taxonomy(), inputFeatureStack: FramedStack( stack: [EnumAccessibleFieldID.country, .backPrint, .gum, .colour, .font ] ) )
        }
    }
}

