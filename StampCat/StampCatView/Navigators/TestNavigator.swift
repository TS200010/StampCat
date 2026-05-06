//
//  NavigatorsRoot.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/08/2023.
//

import SwiftUI

struct TestNavigator: View {
    
    @Environment(UIState.self)    var uiState

    @State fileprivate var selectedFileName = "Filename"
    @State fileprivate var selectedFileURL = URL(string: "")
    @State fileprivate var selectedFileURLAsString = "Nothing yet"
    @State fileprivate var showNavigatorsRoot: Bool = false
    @State fileprivate var showDiscriminatorsNavbar: Bool = false
    @State fileprivate var compactCodeToUnpack: String = "No value yet"
    @State fileprivate var showCompactCodedDetailSheet = false
    
    //    @Binding var whichNavigator: WorkflowSteps
    
    var body: some View {
        
        Text(" Test Navigator Temporarily unavailable ")
        
        //        VStack (alignment: .leading, spacing: 0){
        //
        //            Group {
        //                // MARK: --- Add Stamp Sources
        ////                Button( action: {
        ////                    let oldCount = scVM.sourceStoreVM.rowCount
        ////                    scVM.sourceStoreVM.mergeSourceStore( from: "TestBooklet" )
        ////                    centralViewState.centralViewToDisplay = .sourceFileView
        ////                    scVM.sourceStoreVM.setColumnWidths()
        ////                    let newCount = scVM.sourceStoreVM.rowCount
        //////
        ////                    StampCatApp.gGlobalAlert.publish(alert: "\(newCount-oldCount) Source Records added. There are now \(newCount) in total\n", type: .information)
        ////
        ////                }, label: { Image(systemName: "tray.and.arrow.down.fill" ) .foregroundColor(Color.blue)
        ////                    Text("Add Stamp Sources") }
        ////                )   .buttonStyle(.plain)
        ////                    .padding(5)
        //
        //                Divider().padding([.leading, .trailing], 30)
        //            }
        //
        //
        //            Group {
        //
        //                // MARK: --- View Stamp Sources
        ////                Button( action: {
        ////                    centralViewState.centralViewToDisplay = .sourceFileView
        ////                }, label: { Image(systemName: "rectangle.fill.on.rectangle.fill.circle").foregroundColor(Color.blue)
        ////                    Text("View Stamp Sources") }
        ////                ).buttonStyle(.plain)
        ////                 .padding(5)
        //
        //                // MARK: --- View Stamps
        ////                Button( action: {
        ////                    centralViewState.centralViewToDisplay = .stampsMasterView
        ////                }, label: { Image(systemName: "squareshape.split.3x3").foregroundColor(Color.blue)
        ////                    Text("View Stamps") }
        ////                ).buttonStyle(.plain)
        ////                 .padding(5)
        //
        //                // MARK: --- View Log
        ////                Button( action: {
        ////                    centralViewState.centralViewToDisplay = .logView
        ////                }, label: { Image(systemName: "rectangle.fill.on.rectangle.fill.circle").foregroundColor(Color.blue)
        ////                    Text("View Log") }
        ////                ).buttonStyle(.plain)
        ////                 .padding(5)
        //
        //                Divider().padding([.leading, .trailing], 30)
        //            }
        //
        //            Group {
        //                // MARK: --- Create Catalog
        ////                Button( action: {
        ////                    do {
        ////                        let oldCount = scVM.stampStoreVM[ 0 ].rowCount
        ////                        try scVM.createStampItemsFromSources( )
        ////                        centralViewState.centralViewToDisplay = .stampsMasterView
        ////                        scVM.stampStoreVM[ 0 ].setColumnWidths()
        ////                        let newCount = scVM.stampStoreVM[ 0 ].rowCount
        ////                        StampCatApp.gGlobalAlert.publish(alert: "\(newCount-oldCount) Stamps added. There are now \(newCount) stamps in total\n", type: .information)
        ////                    } catch {
        ////                        StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .error)
        ////                    }
        ////                }, label: { Image(systemName: "arrowshape.zigzag.forward").foregroundColor(Color.blue)
        ////                    Text("Create Catalog") }
        ////                )   .buttonStyle(.plain)
        ////                    .padding(5)
        //
        //                Divider().padding([.leading, .trailing], 30)
        //            }
        //
        //
        ////            Group {
        ////                // MARK: --- Open Discriminators Sidebar
        ////                Button( action: {
        //////                    navigatorsViewState.selectedNavigator = .addDiscriminatorPolicies
        ////                    centralViewState.centralViewToDisplay = .fieldMapView
        ////                }, label: { Image(systemName: "aqi.medium" ).foregroundColor(Color.blue)
        ////                    Text("Open Create Discriminators sidebar") }
        ////                ).buttonStyle(.plain)
        ////                    .padding(5)
        ////
        ////
        ////                // MARK: --- Create FieldMap
        ////                Button( action: {
        ////                    centralViewState.centralViewToDisplay = .fieldMapView
        ////                }, label: { Image(systemName: "square.grid.3x3.fill" ).foregroundColor(Color.blue)
        ////                    Text("Create FieldMap") }
        ////                ).buttonStyle(.plain)
        ////                    .padding(5)
        ////
        ////                // MARK: --- Create JSON Catalog
        ////                Button( action: {
        ////                    centralViewState.centralViewToDisplay = .JSONView
        ////                }, label: { Image(systemName: "j.square.fill" ).foregroundColor(Color.blue)
        ////                    Text("Create JSON Catalog") }
        ////                ).buttonStyle(.plain)
        ////                    .padding(5)
        ////
        ////                // MARK: --- Test ProFormaEnumAccessibleModel
        ////                Button( action: {
        ////                    centralViewState.centralViewToDisplay = .testProFormaView
        ////                }, label: { Image(systemName: "j.square.fill" ).foregroundColor(Color.blue)
        ////                    Text("Test ProForma View") }
        ////                ).buttonStyle(.plain)
        ////                    .padding(5)
        ////
        ////                Divider().padding([.leading, .trailing], 30)
        ////            }
        //
        //            // MARK: --- Add SourceFile
        //            Group {
        //                Button( action: {
        //                    let panel = NSOpenPanel()
        //                    panel.allowsMultipleSelection = false
        //                    panel.canChooseDirectories = false
        //                    if panel.runModal() == .OK {
        //                        self.selectedFileName = panel.url?.lastPathComponent ?? "No Filename"
        //                        self.selectedFileURL = panel.url
        //                        self.selectedFileURLAsString = panel.url?.absoluteString ?? "No URL"
        //                        scVM.sourceStoreVM.addSourceAndProcess( sourceURLAsString: selectedFileURLAsString )
        //                    }
        //                }, label: { Image(systemName: "folder.badge.plus").foregroundColor(Color.blue)
        //                    Text("Add Source File") }
        //                ).buttonStyle(.plain)
        //                    .padding(5)
        //                Text(selectedFileURLAsString + selectedFileName)
        //                    .padding(5)
        //
        //                Divider().padding([.leading, .trailing], 30)
        //
        //                // MARK: --- Decode Compact Code
        //                TextField("Enter code to decode", text: $compactCodeToUnpack)
        //                    .onSubmit( ){
        //                        showCompactCodedDetailSheet.toggle()
        //                    }
        //                    .background(.white)
        //                    .padding(5)
        //            }
        //
        //             Spacer()
        //
        //        }  .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .green )}
        //           .frame( maxWidth: .infinity )
        //
        //        .sheet(isPresented: $showCompactCodedDetailSheet) {
        //            CompactCodedDetailSheet( xyGridContent: scVM.stampStoreVM[0], code: compactCodeToUnpack )
        //        }
        //    }
    }
}
