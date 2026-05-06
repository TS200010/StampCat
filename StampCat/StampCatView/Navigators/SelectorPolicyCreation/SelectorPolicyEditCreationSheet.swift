//
//  SelectorPolicyEditCreationSheet.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/08/2023.
//

import SwiftUI

struct SelectorPolicyEditCreationSheet: View {
    
    // MARK: --- Global State Properties
    
    @Environment(StampStores.self)              var stampStores
    @Environment(UIState.self)                  var uiState
    @Environment(SelectorPolicyStore.self)      var selectorPolicyStore
    @Environment(ModelFSM.self)                 var modelFSM
    
    @Environment(\.dismiss) var dismiss
    
    // MARK: --- Injected Properties
    @Binding    var selectorPolicyWIP: SelectorPolicy
    
    // MARK: --- Local State Properties
    @State      var selectorPolicySave: SelectorPolicy?
    @FocusState var selectorPolicyNameEntered: Bool

    // MARK: --- Static constants
    
    // MARK: --- Helpers

    // MARK: --- BODY
    var body: some View {
        
        Group {
            
            VStack (alignment: .leading, spacing: 0 ){
                
                Text(" Enter your Stamp Selector parameters:\n")
                
                VStack ( alignment: .leading ){
                    
                    HStack {
                        
                        Text("Name:")
                        
                        TextField("", text: $selectorPolicyWIP.name)
                            .frame( width: 150 )
                            .focused($selectorPolicyNameEntered, equals: false)
                            .background( Color ( nsColor: .textBackgroundColor ))
                            .padding(5)
                    }
                    
                    HStack {
                        
                        VStack {
                            
                            Group {
                                
                                Picker("Postally Mint/Used:", selection: $selectorPolicyWIP.mintUsed ) {
                                    
                                    Text("Mint")
                                        .tag( StampSelectorMintUsed.mint )
                                        .frame( maxWidth: .infinity, alignment: .leading )
                                        .background( Color( nsColor: .alternatingContentBackgroundColors[1] ))
                                    
                                    Text("Used")
                                        .tag( StampSelectorMintUsed.used )
                                        .frame( maxWidth: .infinity, alignment: .leading )
                                        .background( Color( nsColor: .alternatingContentBackgroundColors[0] ))
                                    
                                } .pickerStyle( .inline )
                                  .disabled( false )
                                      
                            } .padding(20)
                        }
                        
                        Divider( ).frame(maxHeight: 100)
                        
                        Group {
                            
                            Picker("Selector Level:", selection: $selectorPolicyWIP.depth) {
                                
                                Text("Minimal - For starting a collection")
                                    .tag(StampSelectorDepth.minimumDepth)
                                    .frame( maxWidth: .infinity, alignment: .leading )
                                    .background( Color( nsColor: .alternatingContentBackgroundColors[1] ))
                                
                                Text("Average - For the majority of collectors")
                                    .tag(StampSelectorDepth.averageDepth)
                                    .frame( maxWidth: .infinity, alignment: .leading )
                                    .background( Color( nsColor: .alternatingContentBackgroundColors[0] ))
                                
                                Text("Comprehensive - For in depth collectors")
                                    .tag(StampSelectorDepth.comprehensiveDepth)
                                    .frame( maxWidth: .infinity, alignment: .leading )
                                    .background( Color( nsColor: .alternatingContentBackgroundColors[1] ))
                                
                                Text("Maximum - Covers everything")
                                    .tag(StampSelectorDepth.maximumDepth)
                                    .frame( maxWidth: .infinity, alignment: .leading )
                                    .background( Color( nsColor: .alternatingContentBackgroundColors[1] ))
                                
                                Text("Custom - For collectors to roll their own")
                                    .tag(StampSelectorDepth.customDepth)
                                    .frame( maxWidth: .infinity, alignment: .leading )
                                    .background( Color( nsColor: .alternatingContentBackgroundColors[0] ))
                                
                            } .pickerStyle(.inline)

                        } .padding(20)
                        
                    } .border( Color( nsColor: .separatorColor ) )
                    
                    let allowFieldEditing = selectorPolicyWIP.depth != StampSelectorDepth.customDepth
                    
                    VStack ( alignment: .leading ) {
                        
                        Text ("Choose the fields for your Selector")
                        
                        HStack {
                            
                            // TODO: There has to be a better way of formatting than the technique below
                            let c = selectorPolicyWIP.selectedFields.count
                            let c1 = Int( c/4 )
                            let c2 = c1 + c1
                            let c3 = c2 + c1
                            let c4 = c3 + c1
                            let rem = Int( c%4 )
                            let c5 = c4 + rem
                            
                            FieldsView( stampSelectorPolicyWIP: $selectorPolicyWIP, start: 0, end: c1 )
                                .frame( minWidth: 160, maxWidth: 160 )
                            
                            FieldsView( stampSelectorPolicyWIP: $selectorPolicyWIP, start: c1, end: c2 )
                                .frame( minWidth: 160, maxWidth: 160 )
                            
                            FieldsView( stampSelectorPolicyWIP: $selectorPolicyWIP, start: c2, end: c3 )
                                .frame( minWidth: 160, maxWidth: 160 )
                            
                            FieldsView( stampSelectorPolicyWIP: $selectorPolicyWIP, start: c3, end: c4 )
                                .frame( minWidth: 160, maxWidth: 160 )
                            
     
                            FieldsView( stampSelectorPolicyWIP: $selectorPolicyWIP, start: c4, end: c5 )
                                .frame( minWidth: 160, maxWidth: 160 )
                 
                                
                            Spacer()
                            
                        } .disabled( allowFieldEditing )
                        
                        Spacer()
                        
                    } .padding(20)
                      .border( Color( nsColor: .separatorColor ) )
                }
                
            }
            
            HStack {
                Button( "Cancel" , role: .cancel ) {
                    selectorPolicyWIP.restoreFrom( selectorPolicySave! )
                    dismiss()
                }
                
                Spacer()
                
                Button( "Save" ) {
                    _saveStampSelectorPolicy( )
                    modelFSM.changeState(trigger: .addSelectorPolicy )
                    dismiss()
                } .disabled( !selectorPolicyWIP.isValid() )
                  .buttonStyle( .borderedProminent )
            }
            
        } .frame(minWidth: 1000, maxWidth: .infinity, minHeight: 200 )
          .padding(20)
          .onAppear() {
              selectorPolicySave = selectorPolicyWIP
          }
    }
    
    
    func _saveStampSelectorPolicy() -> Void {

        // Add faceValue to FieldsToConsider if user did not select in Custom fields
        if !selectorPolicyWIP.customFields.contains( .faceValue ) {
            selectorPolicyWIP.customFields.insert( .faceValue, at: 0)
        }
        
        // Add fields that need to be there for display purposes (features)
        selectorPolicyWIP.customFields.insert( .recordKey, at: 0)
        selectorPolicyWIP.customFields.append( .aliases )
        
        selectorPolicyStore.save( selectorPolicyWIP )
    }
}


struct FieldsView: View {
    
    @Binding var stampSelectorPolicyWIP: SelectorPolicy
    
    let start: Int
    let end: Int
    
    var body: some View {
        
        VStack( alignment: .leading ) {
            
            ForEach ( (start ..< end ), id: \.self ) { i in
                
                Toggle( isOn: $stampSelectorPolicyWIP.selectedFields[ i ] ) {
                    
                    Text( stampSelectorPolicyWIP.possibleFields[ i ].description )
                    
                } .toggleStyle(.checkbox)
                  .disabled( false )
            }
            
            Spacer()
        }
    }
}

