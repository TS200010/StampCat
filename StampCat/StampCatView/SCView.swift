//
//  StampCatView.swift
//  StampCat
//
//  Created by Anthony Stanners on 03/04/2023.
//

import SwiftUI
import CoreData
import AppKit


@MainActor
struct SCView: View {
    
    @EnvironmentObject var gGlobalAlert: GlobalAlert
    @Environment(ModelFSM.self) var modelFSM
    
    @State fileprivate var showingNavigators = true
    @State fileprivate var showingInspectors = true
    @State fileprivate var showingStatusbar = true

    // MARK: --- Body
    var body: some View {
            
            VStack ( spacing: 0 ) {

                HStack ( spacing: 0 ) {
                    
                    NavigationSplitView {
                        NavigatorsHomeView()
                            .navigationSplitViewColumnWidth( min: 300, ideal: 300, max: gNavigatorMaxWidth )
                        
                    } detail: {
                        CentralViewsHomeView()
                            .inspector( isPresented: $showingInspectors ) {
                                InspectorsHomeView()
                                    .inspectorColumnWidth(min: 250, ideal: 300, max: gInspectorMaxWidth)
                            }
                    }
                } .toolbar {
                    
                    ToolbarItem( placement: .confirmationAction ) {
                        
                        Button ( action: { withAnimation { showingInspectors.toggle() } },
                                 label:  { Image( systemName: "sidebar.trailing") }
                        )
                    }
                } .if( gViewCheck ) { view in view.border( .red )}
                .alert("Import completed with errors", isPresented: $gGlobalAlert.showImportErrors) {
                    Button("Show Log") {
                        modelFSM.overrideCentralView(centralView: .logView)
                    }
                    .keyboardShortcut(.defaultAction)
                    Button("Close", role: .cancel) {}
                } message: {
                    Text("Check the log for details and the results of the import.")
                }
                .sheet(isPresented: $gGlobalAlert.isFatalAlert, onDismiss: {
                    gGlobalAlert.reset()
                    modelFSM.overrideInspector(inspector: .log)
                }) {
                    VStack(alignment: .leading, spacing: 16) {
                        Label(alertTypes.fatalError.rawValue, systemImage: "exclamationmark.triangle.fill")
                            .font(.headline)
                            .symbolRenderingMode(.multicolor)

                        let message = Text(verbatim: gGlobalAlert.fatalMessage)
                            .textSelection(.enabled)
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ViewThatFits(in: .vertical) {
                            message
                            ScrollView { message }
                        }
                        .frame(maxHeight: 320)

                        Button("OK") { gGlobalAlert.isFatalAlert = false }
                            .keyboardShortcut(.defaultAction)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    .padding(24)
                    .frame(width: 560)
                }
                
                Spacer()
                
                if showingStatusbar {
                    StatusBarView( status: "To Implement ... Status Bar" )
                        //.frame( minHeight: 30 )
                }
            }
//            .safeAreaInset(edge: .bottom){
//                if showingStatusbar {
//                    StatusBarView( status: "To Implement ... Status Bar" )
//                        .frame( minHeight: 30, alignment: .top )
//                        .background( Color( nsColor: .green ) )
//                }
                    
//            }//.frame( minHeight: 50 )
        
//        .frame( minHeight: 200 )
        }
    }



