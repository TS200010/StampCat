//
//  EditPattern.swift
//  StampCat
//
//  Created by Anthony Stanners on 19/10/2023.
//

import SwiftUI

struct EditPattern: View {
    
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    
//    @FocusState private var focussedPattern: PatternType?
    
    var body: some View {
        
        let index = taxonomyWIP.indexOf( rankIDWeAreEditing )
        let target = taxonomyWIP.rankList[ rankIDWeAreEditing ]!.pattern.patternData
        
        HStack {
            Text("Enter Pattern details:")
                .padding( [.top, .leading], 10 )
            
            Help( helpID: .taxonomyEnterPatternDetails )
        }
        
        switch target {
            
        case let .fixedString( str ):
            HStack {
                Text("Edit Fixed String")
                TextField( "", text:
                            Binding( get: { str },
                                     set: { taxonomyWIP.rankList[ index ].pattern.patternData = .fixedString( $0 )
 //                                           print("FixedString")
                                    } )
                ) .frame( width: 50 )
                Spacer()
            } .padding( [.leading], 10 )
            
        case let .shortDescription( e ):
            HStack {
//                let f = taxonomyWIP.rankList[ rankIDWeAreEditing ]!.features[0] // The should be just the one
                Text("Edit Short Description \(e.description)")
//                let v = countries.greatBritain
                VStack {
                    ForEach( countries.allCases, id: \.rawValue ) { c in
                        Text(" [ \(c.description), \(c.shortDescription) ]")
                    }
                }
            }
            
        case let .integer( i ):
            HStack {
                Text("Edit Fixed Integer")
                TextField( "", text:
                            Binding( get: { String( i ) },
                                     set: { taxonomyWIP.rankList[ index ].pattern.patternData = .integer( Int($0) ?? 73 )
//                                            print( "\(target.description)" )
//                                            print ("\(taxonomyWIP.rankList)")
//                                            print("Integer")
                                    } )
                ) .frame( width: 50 )
                Spacer()
            } .padding( [.leading], 10 )
            
        default:
            Text("Default")
        }
 
        

//        switch target {
//        case .fixedString( let s ):
//            HStack {
//                Text("Edit Fixed String")
//                TextField( "", text: $taxonomyWIP.rankList[ index ].pattern.patternData.text )
//                    .frame( width: 50 )
////                    .focused( $focussedPattern, equals: .fixedString )
//                Spacer()
//            } .padding( [.leading], 10 )
// //           Text("Remove")
//
//        case .shortDescription:
//            // TODO: Allow editing of the defaults
//            Text("Case Assigned String \n Allow editing of the defaults ")
//            
//        case .sequence( let seq ):
//             Text("Edit Sequence \( seq.description )")
//            Text("asd")
//            
////            Picker ( "", selection: $seqElementWIP.brackets ) {
////            Picker ( "", selection: $taxonomyWIP.rankList[ index ].pattern.patternData.text ) {
////                ForEach( BracketTypes.allCases ) { bracket in
////                    Text(bracket.rawValue).tag(bracket)
////                }
////            } .pickerStyle( .inline )
//               
//        case .integer:
//            Text("Remove")
//            HStack {
//                Text("Edit Fixed Integer")
//                TextField("", text: $taxonomyWIP.rankList[ index ].pattern.patternData.text)
////                .focused( $focussedPattern, equals: .integer )
//                    .frame( width: 50 )
//                Spacer()
//            } .padding( [.leading], 10 )
//                
//        case .faceValue( let fv ):
//            Text("Edit FaceValue \(fv.description)")
//            Text("asdasd")
//        }
 
        
    }
}
