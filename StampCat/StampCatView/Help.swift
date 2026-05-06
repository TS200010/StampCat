//
//  Help.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/10/2023.
//

import Foundation
import SwiftUI

enum HelpID {
    case taxonomyEnterPatternDetails
    case createTaxonomyProForma
}

struct Help: View {
    
    var helpID: HelpID
    
    static let helpText: [ HelpID : String ] = [
        .taxonomyEnterPatternDetails :
            """
            This pattern inserts a Fixed String into the Taxonomy.

            The value of the string inserted is not dependent
            on the value of any of the Features
            """,
        .createTaxonomyProForma :
            """
            This pattern inserts a Fixed Integer into the Taxonomy.

            The value of the string inserted is not dependent
            on the value of any of the Features
            """
    ]

    @State var showHelp: Bool = false
    
    var body: some View {
        
        Spacer()
        
        VStack {
            Button (
                action: {
                    showHelp.toggle()
                },
                label: {
                    Image( systemName: "questionmark.circle")
                }
            ) .buttonStyle(RoundButtonStyle())
        }.sheet(isPresented: $showHelp ) {
            HelpSheet( helpID: helpID)
        }
    }
}

struct RoundButtonStyle: ButtonStyle {
    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .frame(width: 30, height: 30)
            .clipShape(Circle())
    }
}

struct HelpSheet: View {
    
    @Environment(\.dismiss) var dismiss

    var helpID: HelpID
    
    var body: some View {

        if Help.helpText[ helpID ] != nil {
            HStack{
                Text( Help.helpText[ helpID ]! )
                    .padding()
                Spacer()

            }
        } else {
            Text( "There is no Help for this item" )
                .padding()
            Spacer()

        }
        
        Button( "Done" ) {
            dismiss()
        } .frame( width: 200, height: 150 )
    }
}
