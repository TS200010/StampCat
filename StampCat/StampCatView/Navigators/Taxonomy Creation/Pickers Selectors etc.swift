//
//  SeperatorPickers.swift
//  StampCat
//
//  Created by Anthony Stanners on 09/10/2023.
//

import Foundation
import SwiftUI

// MARK: --- CloseListRow

struct CloseListRow: View {

    var item: EnumAccessibleFieldID
    
    var body: some View {
        HStack {
            Text( item.description )
                .padding( [.leading], 10 )
                .if( gViewCheck ) { view in view.border( .green )}
            Spacer()
        }
    }
}

// MARK: --- CloseList

struct CloseList: View {
    
    var list: [ EnumAccessibleFieldID ]
    
    var body: some View {
        
        ScrollView {
            VStack {
                ForEach ( list ) { feature in
                    CloseListRow( item: feature)
                }
            }
        } .if( gViewCheck ) { view in view.border( .red )}
    }
}

// MARK: --- StackSelector

struct StackSelector: View {
    
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    
    var body: some View {
        
        let features = taxonomyWIP.rankList[ rankIDWeAreEditing ]!.features
        
        VStack {

            HStack {
                
                if features.count == 0 {
                    VStack {
                        LeftAlignedTextHeading( text: "Selected Features" )
                        Spacer()
                        Text("<-- Select Features")
                        Spacer()
                    }
                } else {
                    VStack {
                        LeftAlignedTextHeading( text: "Selected Features" )
                        HStack {
                            CloseList( list: features )
                                .frame( width: 130 )
                                .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .blue )}
                            Spacer()
                        } .padding( [.leading, .bottom], 10 )
                    }
                }
            } .if( gViewCheck ) { view in view.border( .green )}

        } .frame( maxWidth: 150, maxHeight: 200 )
          .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .yellow )}
    }
}

// MARK: --- LeftAlignedTextHeading

struct LeftAlignedTextHeading: View {
    var text: String
    var body: some View {
        HStack {
            Text( text )
                .padding( [.top, .leading], 10 )
            Spacer()
        }
    }
}

// MARK: --- SeparatorPickerLeft

struct SeparatorPickerLeft: View {
    
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    
    var body: some View {
        

        
        VStack ( alignment: .leading) {
            
            LeftAlignedTextHeading( text: "Left Separator" )

            HStack {
                
                // FIXME: We still have this unweildy indexing with bindings.
                let index = taxonomyWIP.indexOf( rankIDWeAreEditing )
                Picker( "", selection: $taxonomyWIP.rankList[ index ].leftSeparator ) {
                    
                    Group {
                        SeperatorPickerText( text: "Hyphen",    tag: .hyphen,   evenRow: true )
                        SeperatorPickerText( text: "Space",     tag: .space,    evenRow: false )
                        SeperatorPickerText( text: "Full Stop", tag: .fullStop, evenRow: true )
                        SeperatorPickerText( text: "Asterix",   tag: .asterix,  evenRow: false )
                        SeperatorPickerText( text: "None",      tag: .none,     evenRow: true )
                    } .frame( maxWidth: 100 )
                    
                } .padding( [.top, .bottom], 5 )
                  .disabled( false )
                  .pickerStyle(.inline)
                  .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .green )}
                
            } .padding( [.leading], 10 )
            
            Spacer()
        }
        .frame( maxWidth: 150, maxHeight: 200 )
        .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .blue )}

    }
}

// MARK: --- SeparatorPickerRight
struct SeparatorPickerRight: View {
    
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    
    var body: some View {
        
        VStack ( alignment: .leading ) {
            
            LeftAlignedTextHeading( text: "Right Separator" )
            
            HStack {
                
                // FIXME: We still have this unweildy indexing with bindings.
                let index = taxonomyWIP.indexOf( rankIDWeAreEditing )
                Picker( "", selection: $taxonomyWIP.rankList[ index ].rightSeparator ) {
                    
                    Group {
                        SeperatorPickerText( text: "Hyphen",    tag: .hyphen,   evenRow: true )
                        SeperatorPickerText( text: "Space",     tag: .space,    evenRow: false )
                        SeperatorPickerText( text: "Full Stop", tag: .fullStop, evenRow: true )
                        SeperatorPickerText( text: "Asterix",   tag: .asterix,  evenRow: false )
                        SeperatorPickerText( text: "None",      tag: .none,     evenRow: true )
                    } .frame( maxWidth: 100 )
                    
                } .padding( [.top, .bottom], 5 )
                  .disabled( false )
                  .pickerStyle(.inline)
                  .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .yellow )}
                
            } .padding( [.leading], 10 )
            
            Spacer()
            
        } .frame( maxWidth: 150, maxHeight: 200 )
          .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .green )}

    }
}

// MARK: --- PatternPicker
struct PatternPicker: View {
    
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    
    var body: some View {
        
//        let index = taxonomyWIP.indexOf( rankIDWeAreEditing )

        VStack ( alignment: .leading ) {
            
            LeftAlignedTextHeading( text: "Pattern" )
            
            HStack {
                
                // FIXME: We still have this unweildy indexing with bindings.
                let index = taxonomyWIP.indexOf( rankIDWeAreEditing )
                // FIXME: ... .pattern below has to be an Enum I think, is not working as a struct....
                Picker( "", selection: $taxonomyWIP.rankList[ index ].pattern.patternType ) {
                    
                    Group {
                        
                        // FIXME: Also need to cater for situations where changing the features stack cause invalidity
                        
                        if taxonomyWIP.canUseFixedString( rank: rankIDWeAreEditing ) {
                            PatternPickerText( text: "Fixed String",     tag: .fixedString,     evenRow: true )
                        }
                        
                        if taxonomyWIP.canUseShortDescription( rank: rankIDWeAreEditing ) {
                            PatternPickerText( text: "Assigned String",  tag: .shortDescription,  evenRow: false )
                        }
                        
                        if taxonomyWIP.canUseSequence( rank: rankIDWeAreEditing ) {
                            PatternPickerText( text: "Sequence",         tag: .sequence,        evenRow: true )
                        }
                        
                        if taxonomyWIP.canUseInteger( rank: rankIDWeAreEditing ) {
                            PatternPickerText( text: "Integer",          tag: .fixedInteger,         evenRow: false )
                        }
                        
                        if taxonomyWIP.canUseFaceValue(rank: rankIDWeAreEditing ) {
                            PatternPickerText( text: "Face Value",       tag: .faceValue,       evenRow: true )
                        }
                        
                    } .frame( maxWidth: 100 )
                    
                } .padding( [.top, .bottom], 5 )
                    .pickerStyle(.inline)
                    .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .yellow )}
                
            } .padding( [.leading], 10 )
            
            Spacer()
            
        } .frame( maxWidth: 150, maxHeight: 200 )
          .border( Color( nsColor: .separatorColor ) ) .if( gViewCheck ) { view in view.border( .red )}
    }
}

// MARK: --- SeperatorPickerText

struct SeperatorPickerText: View {
    var text: String
    var tag: Separator
    var evenRow: Bool
    
    var body: some View {
        Text(text)
            .tag( tag )
            .frame( maxWidth: .infinity, alignment: .leading )
            .background( Color( nsColor: .alternatingContentBackgroundColors[ evenRow ? 1 : 0 ] ))
    }
}

// MARK: --- PatternPickerText

struct PatternPickerText: View {
    var text: String
    var tag: PatternType
    var evenRow: Bool
    
    var body: some View {
        Text(text)
            .tag( tag )
            .frame( maxWidth: .infinity, alignment: .leading )
            .background( Color( nsColor: .alternatingContentBackgroundColors[ evenRow ? 1 : 0 ] ))
    }
}
