//
//  EditPatternsSheet.swift
//  StampCat
//
//  Created by Anthony Stanners on 09/10/2023.
//

import Foundation
import SwiftUI

// FIXME: ZXC Behavious is that in Cancel rankIDweAreEditing is set to a new value after its subject is deleted
// ... Dismiss() is then set. However, the view is re-rendered (but does not appear) with the the old value of rankWe..
// ... this causes crashes which are "fixed by the ZXC edits.
// ... This does not seem to be a problem as the view never appears and we move on just fine.
// ... But it should not happen this way

struct EditProFormaSheet: View {
    
    // MARK: --- Global State Properties
    @Environment(\.dismiss) var dismiss
    
    // MARK: --- Injected Properties
    @Binding var features: FramedStack< EnumAccessibleFieldID >
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    
    // MARK: --- Local State Properties
    @State private var multiSelection = Set<EnumAccessibleFieldID>()
    // TODO: Can we avoid initialising with a value we never use
    @State private var taxonomySave = Taxonomy( )
    @State private var featuresSave = FramedStack< EnumAccessibleFieldID >( stack: [] )
    @State private var errorMessage: String = ""
    
    // MARK: --- Static constants
    
    // MARK: --- Initialisers
    
    // MARK: --- Helpers
    func canSelectFeatures() -> Bool {
//        print("canSelectFeatures rankIDWeAreEditing: \( rankIDWeAreEditing)")
        return taxonomyWIP.canSelectFeatures( rankIDWeAreEditing )
    }
    

    func canDelete() -> Bool {
        
        return taxonomyWIP.canSelectFeatures( rankIDWeAreEditing ) && taxonomyWIP.isAtLeastOneRank()
    }

    // MARK: --- Body
    var body: some View {
        
        Text( "Create a Taxonomy ProForma:" )
            .frame( minWidth: 900, alignment: .leading )
            .padding( [.top, .leading], 10 )
        
        VStack {
            
            HStack {
                
                VStack (alignment: .leading){
                    
                    Text("Select Features")
                        .padding( [.top], 10 )
                    
                    StackFeatureSelector( taxonomyWIP: taxonomyWIP,
                                          rankIDWeAreEditing: $rankIDWeAreEditing,
                                          stack: $features
                    ) .disabled( !canSelectFeatures( ) )
                        .foregroundColor( !canSelectFeatures( )
                            ? Color( nsColor: .disabledControlTextColor) : Color( nsColor: .controlTextColor) )
                    
                } .frame( maxWidth: 150 )
                  .padding( [.leading ], 10 )
                  .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .cyan )}
                
                VStack {
                    
                    HStack ( alignment: .top ) {
                        
                        StackSelector( taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
                        
                        SeparatorPickerLeft( taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
                        
                        PatternPicker( taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
                        
                        SeparatorPickerRight( taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
                        
                    } .padding( [.top], 10 )
                    
                    Divider().padding([.top, .leading, .trailing], 10)

                    EditPattern( taxonomyWIP: taxonomyWIP, rankIDWeAreEditing: $rankIDWeAreEditing )
                    
                    Text( errorMessage )
                        .background( .red )
                    
                    Spacer()
                    
                } .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .red )}
                
            } .padding( [.leading, .trailing] , 10 )
            
            HStack {
                
                Button( "Cancel" , role: .cancel ) {
                    taxonomyWIP.restoreFrom( taxonomySave )
                    features = featuresSave
                    dismiss()
                }
                
                Button( "Delete" , role: .cancel ) {
//                    print("Start of Delete: rankIdWeAreEditing: \(rankIDWeAreEditing)")
                    taxonomyWIP.deleteRank( rankIDWeAreEditing )
//                    print("After deleting: rankIdWeAreEditing: \(rankIDWeAreEditing)")
                    rankIDWeAreEditing = taxonomyWIP.rankList[ 0 ].id  // Default to first element after deletion
//                    print("After re-assignment: rankIdWeAreEditing: \(rankIDWeAreEditing)")
                    taxonomyWIP.dump()
                    
                    dismiss()
//                    print("After dismiss: rankIdWeAreEditing: \(rankIDWeAreEditing)")
                    
                } .disabled( !canDelete() )
                  .buttonStyle( .borderedProminent )
                  .tint( .red )
                
                Spacer()
                
                Button( "Save" ) {
//                    let index = taxonomyWIP.indexOf( rankIDWeAreEditing )
//                    taxonomyWIP.rankList[ index ].features = features.pop()
//                    print( "\(taxonomyWIP.rankList[index].features)" )
                    
                    taxonomyWIP.rankList[ rankIDWeAreEditing ]!.features = features.pop()
//                    print( "\(taxonomyWIP.rankList[ rankIDWeAreEditing ]!.features)" )
                    
                    dismiss()
                } .disabled( false )
                  .buttonStyle(.borderedProminent )
                
            } .padding(20)
            
        } .frame( width: 900, height: 500)
//            .onChange(of: taxonomyWIP, perform:{ newValue in })
//            .onChange( of: taxonomyWIP.rankList[ index ].features, perform:  { newValue in
//                taxonomyWIP = newValue
//                let index = taxonomyWIP.indexOf( rankIDWeAreEditing )
//                if ( taxonomyWIP.rankList[ index ].features.count > 0 ) {
//                    errorMessage = "Cannot assign a fixed string to Features, remove features from list to the left."
//                } } )
          .onAppear() {
//              print("EditProFormaSheet .onAppear() called")
              taxonomySave = taxonomyWIP
              featuresSave = features
              features.push( elements: taxonomyWIP.rankList[ rankIDWeAreEditing ]!.features )
        }
    }
}

