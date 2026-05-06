//
//  DiscriminatorPolicyEditCreationSheet.swift
//  StampCat
//
//  Created by Anthony Stanners on 07/12/2023.
//

import SwiftUI

struct DiscriminatorPolicyEditCreationSheet: View {
    
    // MARK: --- Global State Properties
    
    @Environment(StampStores.self)              var stampStores
    @Environment(UIState.self)                  var uiState
    @Environment(DiscriminatorPolicyStore.self) var discriminatorPolicyStore
    @Environment(ModelFSM.self)                 var modelFSM
    
    @Environment(\.dismiss) var dismiss
    
    // MARK: --- Injected Properties
    @Binding    var discriminatorPolicyWIP: DiscriminatorPolicy
    
    // MARK: --- Local State Properties
    @State      var discriminatorPolicySave: DiscriminatorPolicy?
    @FocusState var discriminatorPolicyNameEntered: Bool

    // MARK: --- Static constants
    
    // MARK: --- Helpers

    // MARK: --- BODY
    var body: some View {
        
        Group {
            
            VStack (alignment: .leading, spacing: 0 ){
                
                Text(" Enter your Discriminator parameters:\n")
                
                VStack ( alignment: .leading ){
                    
                    HStack {
                        
                        Text("Name:")
                        
                        TextField("", text: $discriminatorPolicyWIP.name)
                            .frame( width: 150 )
                            .focused($discriminatorPolicyNameEntered, equals: false)
                            .background( Color ( nsColor: .textBackgroundColor ))
                            .padding(5)
                    }
                    
                    HStack {
                        
                        VStack {
                            
                            Group {
                                
                                Picker("Discriminator Type:", selection: $discriminatorPolicyWIP.type) {
                                    
                                    Text("Default")
                                        .tag( DiscriminatorType.runDefaultTests )
                                        .frame( maxWidth: .infinity, alignment: .leading )
                                        .background( Color( nsColor: .alternatingContentBackgroundColors[1] ))
                                    
                                    Text("Fewest set of tests to identify a stamp")
                                        .tag( DiscriminatorType.runFewestTests )
                                        .frame( maxWidth: .infinity, alignment: .leading )
                                        .background( Color( nsColor: .alternatingContentBackgroundColors[0] ))
                                    
                                    Text("Fastest set of tests to identify a stamp")
                                        .tag( DiscriminatorType.runFastestTests )
                                        .frame( maxWidth: .infinity, alignment: .leading )
                                        .background( Color( nsColor: .alternatingContentBackgroundColors[1] ))
                                    
                                } .pickerStyle( .inline )

                            } .padding(20)
                            
                            Divider( ).frame(maxHeight: 100)
                            
                        }
                        
                        Divider( ).frame(maxHeight: 100)
                        
                        
                        
                    } .border( Color( nsColor: .separatorColor ) )
                    
                }
                
            }
            
            HStack {
                Button( "Cancel" , role: .cancel ) {
                    discriminatorPolicyWIP.restoreFrom( discriminatorPolicySave! )
                    dismiss()
                }
                
                Spacer()
                
                Button( "Save" ) {
                    _saveDiscriminatorPolicy( )
                    modelFSM.changeState(trigger: .addSelectorPolicy )
                    dismiss()
                } .disabled( !discriminatorPolicyWIP.isValid() )
                  .buttonStyle( .borderedProminent )
            }
            
        } .frame(minWidth: 800, maxWidth: .infinity, minHeight: 100 )
          .padding(20)
          .onAppear() {
              discriminatorPolicySave = discriminatorPolicyWIP
          }
    }
    
    
    func _saveDiscriminatorPolicy() -> Void {

        discriminatorPolicyStore.save( discriminatorPolicyWIP )
    }
}

