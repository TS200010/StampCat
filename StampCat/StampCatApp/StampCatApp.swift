//
//  StampCatApp.swift
//  StampCat
//
//  Created by Anthony Stanners on 03/04/2023.
//
import Foundation
import SwiftUI

// MARK: - The App

//final class AppDelegate: NSObject, NSApplicationDelegate, ObservableObject {
//    
//    // This handles closing App with Quit
//    func applicationShouldTerminate(_ sender: NSApplication) -> NSApplication.TerminateReply {
//            lastRites()
//        return .terminateNow
//    }
//    
//    // This handles closing App with Red X
//    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
//            lastRites()
//        return true
//    }
//    
//    func lastRites () {
//        // Save User Defaults
//        
//        
//    }
//}

@main
struct StampCatApp: App {
//    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
//    let persistenceController = PersistenceController.shared
    
    // MARK: --- Global Variabless
    @ObservedObject static  var gGlobalAlert = GlobalAlert()
//    @StateObject    private var userSettings = UserSettings()
    
    // MARK: --- Data Stores
    @State private var taxonomyStore = TaxonomyStore()
    
    @State private var selectorPolicyStore = SelectorPolicyStore()
    
    @State private var discriminatorPolicyStore = DiscriminatorPolicyStore()
    
    @State private var sourceStore = SourceStore(
        recordsCollection: SourceRecordsCollection( name: "MasterSourceStore"),
        fieldsSelectionData: FieldsSelectionData(highlightColour: Color("TableBlue"), selectedFieldsDefault: EnumAccessibleFieldID.averageFieldsDepthMint ) )
    
    
    @State private var stampStores = StampStores()
    
    // MARK: --- Model State
    @State private var modelFSM = ModelFSM( )

    // MARK: --- User Interface State
    // MARK: --- Tracks Global UI states between NavigatorView, CentralView and InspectorView
    @State private var uiState = UIState()
    
    var body: some Scene {
        
        WindowGroup {
            
            SCView( )
                .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .blue )}
            
                .environmentObject( StampCatApp.gGlobalAlert )
//                .environmentObject( userSettings )
            
                .environment( taxonomyStore )
                .environment( selectorPolicyStore )
                .environment( discriminatorPolicyStore )
                .environment( sourceStore )
                .environment( stampStores )
            
                .environment( modelFSM )
                .environment( uiState )
            
                .onAppear(){
                    
//                    print(UserDefaults.standard.dictionaryRepresentation().keys)
//                    print(UserDefaults.standard.dictionaryRepresentation().values)
//                    print(UserDefaults.standard.dictionaryRepresentation()) // Keys and Values
                    
                    // MARK: --- Injections
//                    modelFSM.selectorPolicyStore = selectorPolicyStore
                    
                    // MARK: --- Load UserDefaults
                    let defaults = UserDefaults.standard
                    if let savedTaxonomy = defaults.object(forKey: "Taxonomy1") as? Data {
                        let decoder = JSONDecoder()
                        if let loadedTaxonomy = try? decoder.decode(Taxonomy.self, from: savedTaxonomy) {
                            taxonomyStore.records.append( loadedTaxonomy )
                        }
                    }
                    
                    if let savedSourcesSelectedFields = defaults.object( forKey: "SourcesSelectedFields") as? Data {
                        let decoder = JSONDecoder()
                        if let loadedSourcesSelectedFields = try? decoder.decode(FieldsSelectionData.self, from: savedSourcesSelectedFields) {
                            sourceStore.fieldsSelectionData = loadedSourcesSelectedFields
                        }
                    }
                }
                .onDisappear(){
                    // MARK: Save UserDefaults
                }
        }

        .commands {
            CommandMenu("Defaults") {
                
                Button("Reset") {
                    print(Array(UserDefaults.standard.dictionaryRepresentation().keys).count)
                    let defaults = UserDefaults.standard
                    let dictionary = defaults.dictionaryRepresentation()
                    dictionary.keys.forEach { key in
                        defaults.removeObject(forKey: key)
                    }
                    print(Array(UserDefaults.standard.dictionaryRepresentation().keys).count)
//                    let domain = Bundle.main.bundleIdentifier!
//                    print(Array(UserDefaults.standard.dictionaryRepresentation().keys).count)
//                    UserDefaults.standard.removePersistentDomain(forName: domain)
//                    UserDefaults.standard.synchronize()
//                    print(Array(UserDefaults.standard.dictionaryRepresentation().keys).count)
                }
                
                Button("Print Values") {
                    print(UserDefaults.standard.dictionaryRepresentation().values)
                }
                
                Button("Print Keys") {
                    print(UserDefaults.standard.dictionaryRepresentation().keys)
                }
                
                Button("Print Both") {
                    print(UserDefaults.standard.dictionaryRepresentation())
                }
                
            }
            SidebarCommands()
            
        }

        WindowGroup("Sub-Source Records", for: SubSourceWindow.self) { $request in
            if let request {
                SubSourceRecordsView(sourceKey: request.sourceKey)
                    .environment(sourceStore)
            } else {
                ContentUnavailableView("No source selected", systemImage: "rectangle.grid.2x2")
            }
        }
        .defaultSize(width: 820, height: 480)
        .commandsRemoved()

        Settings {
            SettingsView()
        }

    }
}



