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
                  .alert(alertTypes.fatalError.rawValue, isPresented: $gGlobalAlert.isFatalAlert) {
                     Button("OK", role: .cancel ) {
                        gGlobalAlert.reset()
                        modelFSM.overrideInspector(inspector: .log)
                    }
                } message: {
                    Text(verbatim: gGlobalAlert.fatalMessage)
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



