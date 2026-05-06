//
//  NumberingSystemCreationSheet.swift
//  StampCat
//
//  Created by Anthony Stanners on 01/10/2023.
//

import Foundation
import SwiftUI

struct TaxonomyEditCreationSheet: View {
    
    // MARK: --- Global State Properties

    @Environment(StampStores.self)      var stampStores
    @Environment(TaxonomyStore.self)    var taxonomyStore
    @Environment(ModelFSM.self)         var modelFSM
    @Environment(UIState.self)          var uiState
    
    @Environment(\.dismiss)             var dismiss
    
    // MARK: --- Injected Properties
    @Binding    var taxonomyWIP: Taxonomy
//    @State      var inputFeatureStack: FramedStack<EnumAccessibleFieldID>

    // MARK: --- Local State Properties
    @State      var taxonomySave: Taxonomy?
    @FocusState var taxonomyNameEntered: Bool
    
    
    @State var showProFormasSheet: Bool = false
    @State var rankIDWeAreEditing: UUID = UUID()
    
    // MARK: --- Static constants
    
    // MARK: --- Initialisers
    
    // MARK: --- Helpers
    
//    private var canCreate: Bool { get {
//        
//        return taxonomyWIP.isValid()
//    }}
//    
    
    // MARK: --- BODY
    var body: some View {
        
        HStack {
            
            Text("Create a Taxonomy ProForma:")
                .frame( minWidth: 800, alignment: .leading )
                .padding( [.top, .leading], 10 )
            
            Help( helpID: .createTaxonomyProForma )
        }
        
        VStack {
            
            HStack {
                
                Text("Name:")
                
                TextField("", text: $taxonomyWIP.name)
                    .onSubmit( ){
                        // FIXME: Make focus on text field work
                        taxonomyNameEntered = false
                    }
                    .frame( width: 150 )
                    .focused( $taxonomyNameEntered, equals: true )
                    .padding(5)
                
                Spacer()
            }
            
            HStack {
                
                VStack ( alignment: .leading ) {
                    
                    Text("\u{2460} Sort Order")
                        .padding( [.top], 10 )
                    
                    Text("(Drag to change order)")
                    
//                    List( $inputFeatureStack.stack, id: \.id, editActions: .move ) { $field in
                    List( $taxonomyWIP.classifyingFeatures.stack, id: \.id, editActions: .move ) { $field in
                        HStack {
                            Text(field.description)
                        } .frame(height: 10)
                    } .environment( \.defaultMinListRowHeight, 5 )
                    
                } .frame( maxWidth: 150 )
                  .padding( [.leading ], 10 )
                  .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .cyan )}
                
                VStack {
                    
                    HStack ( alignment: .center ) {
                        
                        Text("The Taxonomy ProForma identifier looks like this:" )
                        
                        Text( "  \(taxonomyWIP.description)" )
                            .frame( width: 100, alignment: .center )
                            .font(.system( size: 15 ))
                            .background( Color( nsColor: .textBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .yellow )}
                            .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .yellow )}
                        
                    } .padding( [.top], 10)
                      .if( gViewCheck ) { view in view.border( .yellow )}
                    
                    Divider()
                    
                    HStack {
                        
                        Text("\u{2461} Edit the Patterns")
                            .padding([.leading], 10 )
                            .padding([.top,.bottom], 5)
                            .if( gViewCheck ) { view in view.border( .cyan )}
                        
                        ForEach( $taxonomyWIP.rankList ) { $taxonomyWIP in
                            
                            Button(
                                action: {
                                    taxonomyNameEntered = false
                                    rankIDWeAreEditing = taxonomyWIP.id
                                    showProFormasSheet.toggle()
                                },
                                label: {
                                    Text(taxonomyWIP.decoratedDescription)
                                        .font( .system( size: 15 ) )
                                }
                            ) .controlSize( .large )
                        }
                        
                        Button(
                            action: {
                                taxonomyNameEntered = false
                                taxonomyWIP.addRank( Rank() )
                            },
                            label: {
                                Image( systemName: "plus.circle")
                            }
//                        ) .disabled( !( inputFeatureStack.count > 0 ) )
                        ) .disabled( !( taxonomyWIP.classifyingFeatures.count > 0 ) )
                          .buttonStyle( RoundButtonStyle() )
                        
                        Spacer()
                        
                    }
                    
                    Spacer()
                    
                } .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .cyan )}
                
            } .padding( [.leading, .trailing], 10 )
            
            HStack {
                
                Button( "Cancel" , role: .cancel ) {
                    taxonomyWIP.restoreFrom( taxonomySave! )
                    dismiss()
                }
                
                Spacer()
                
                Button( "Save" ) {
                    _saveTaxonomy()
                    modelFSM.changeState(trigger: .addTaxonomy)
                    dismiss()
                } .disabled( !taxonomyWIP.isValid() )
                  .buttonStyle( .borderedProminent )
                
            } .padding(20)
            
        } .frame( width: 800, height: 500)
          .onAppear() {
                taxonomySave = taxonomyWIP
            }
          .sheet(isPresented: $showProFormasSheet ) {
//                EditProFormaSheet( features: $inputFeatureStack, taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
              EditProFormaSheet( features: $taxonomyWIP.classifyingFeatures, taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
            } .padding( [.leading, .trailing], 10)
              .if( gViewCheck ) { view in view.border( .red )}
        
    }
    
    func _saveTaxonomy() -> Void {
        
        let index = taxonomyStore.indexOf( taxonomyWIP.id )
        if index == nil {
            taxonomyStore.records.append( taxonomyWIP )
        }
        stampStores[ uiState.selectedStampStoreID ]?.recordsCollection.taxonomy = taxonomyWIP
    }
}
