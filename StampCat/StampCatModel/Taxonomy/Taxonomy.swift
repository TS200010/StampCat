//
//  Taxonomy.swift
//  StampCat
//
//  Created by Anthony Stanners on 10/10/2023.
//

import Foundation
import SwiftUI

@Observable
class Taxonomy: SCListRecord, ObservableObject, Identifiable, Codable, Equatable, HasAName {
    
    // MARK: --- Initialisers
    

//    
//    init(name: String, rankList: [ Rank ], classifyingFeatures: FramedStack< EnumAccessibleFieldID > ) {
//        self.name = name
//        self.rankList = rankList
//        self.classifyingFeatures = classifyingFeatures
//    }

    // MARK: --- Equatable Conformance
    
    static func == (lhs: Taxonomy, rhs: Taxonomy) -> Bool {
        
        return  lhs === rhs
    }
    
    // static let defaault1: Taxonomy = Taxonomy(name: "Default1",
    //                                          rankList: [ Rank() ],
    //                                          classifyingFeatures: FramedStack<EnumAccessibleFieldID>(stack: [.aliases]))
    
    // MARK: --- Hashable Conformance
    
    func hash(into hasher: inout Hasher) {
        
        return hasher.combine( ObjectIdentifier( self ) )
    }
      
    
    // MARK: --- Public properties
    
    var name: String = gUnset
    
    var rankList: [ Rank ] = [ Rank() ]  // There must be at least one Rank

    var classifyingFeatures: FramedStack< EnumAccessibleFieldID >
    
    var isLocked: Bool = false
    
    
    // MARK: --- Identifiable conformance
    
    var id = UUID()
    
    
    // MARK: --- CustomStringConvertible conformance
    
    var description: String { get {
        
        if rankList.count == 0 {
            return ""
        }
        return rankList.reduce( "" ) { (wip, next) in  wip + next.description }
    }}
    
    
    // MARK: --- Initialisers
    
    init( featureStack: FramedStack< EnumAccessibleFieldID > ) {
        
        self.name = gUnset
        self.classifyingFeatures = featureStack
        id = UUID()
    }
    
    
    init(){
        
        self.name = gUnset
        self.classifyingFeatures = FramedStack( stack: [] )
        id = UUID()
    }
    
    
    // MARK: --- Public methods
    
    func nameIsValid() -> Bool {
        
        return name != gUnset
    }
    
    func isAtLeastOneRank( /*rankID: UUID*/ ) -> Bool {
        
        return rankList.count > 1
    }
    
    
    // FIXME: Can we dispense with this now
    func indexOfRankWithID( _ inputID: UUID ) -> Int {
        
        isValidID( inputID )
        let index = rankList.firstIndex( where: { $0.id == inputID } )
//        print( "Input ID \(inputID)" )
//        for i in rankList { print( "\(i.id)")}
        // FIXME: Ignore for now ZXC
        if index == nil {
            return 0
        } else {
            return index!
        }
    }
    
    
    func indexOf( _ inputID: UUID ) -> Int {
        
        let index = rankList.firstIndex( where: { $0.id == inputID } )
        // FIXME: Ignore for now ZXC
        if index == nil {
            return 0
        } else {
            return index!
        }
    }
    
    func dump() {
        
        print("\nDump of Taxonomy")
        print("\(name)")
        print("My Id: \(id)")
        for i in rankList {
            i.dump()
        }
        print("\(rankList)")
        print("\(classifyingFeatures)")
    }
    
    
    func isValidID( _ inputID: UUID ) -> Bool {
        
        // FIXME: Ignore for now ZXC
        return true
        let index = rankList.firstIndex( where: { $0.id == inputID } )
        if index == nil {
            assert( false )
            return false
        }
        return true
    }
    
    
    func isValid() -> Bool {
        // FIXME: Just for now
        return true
        
        if classifyingFeatures.count == 0 {
            return false
        } else {
            var resultWIP = classifyingFeatures.count == rankList.reduce( 0 ) { (wip, next) in wip + next.features.count }
            if resultWIP == false {
                return false
            }
        }
        
        if name == gUnset {
            return false
        }
        
        for r in rankList {
            if !r.isValid() {
                return false
            }
        }
        // FIXME: Other Validity Tests
        
        return true
    }
    
    
    func addRank( _ rank: Rank ) {
        
        rankList.append( rank )
    }
    
    
    func deleteRank( _ rankID: UUID ) {
        
        if rankList.count == 1 {
            return
        }
        
        for i in 0...rankList.count-1 {
            if rankList[ i ].id == rankID {
                rankList.remove(at: i)
                break
            }
        }
    }
    
    
    func getName() -> String {
        
        return name
    }
    
    
    func addRank( rank: Rank ) -> Bool {
        
        // TODO: Check Fields in rank passed are contiguous in the fields order
        // FIXME: Not implemented properly yet
        var lookingForMatch: Bool = false
        var foundEnd: Bool = false
        for e in classifyingFeatures.stack {
            for f in rank.features {
                if ( e != f ) {
//                    if lookingForMatch {
//                        return false
//                    }
                    break
                }
                // We have found first character
                if !lookingForMatch {
                    lookingForMatch = true
                }
                
                if lookingForMatch && ( e == f ) {
                    continue
                } else {
                    
                }
            }
        }
        rankList.append( rank )
        return true
    }
    
    
    func deleteRank( rank: Rank ) -> Bool {
        
        if rankList.last!.isEqualTo( rank ) {
            rankList.removeLast( )
            return true
        } else {
            return false
        }
    }
    
    
    func restoreFrom( _ copy: Taxonomy ) -> Void {
        
        assert( self.id == copy.id )
        self.name = copy.name
        self.rankList = copy.rankList
        self.classifyingFeatures = copy.classifyingFeatures
    }
    
    
    // MARK: --- "CanUseXxx" Methods
    
    func canUseFixedString( rank: UUID ) -> Bool {
        
        if gIgnoreCanUseXXX {
            return true
        }
        
        // FixedStrings only allowed if there are no Features
        return rankList[ rank ]!.features.isEmpty
    }
    
    
    func canUseFaceValue( rank: UUID ) -> Bool {
        
        if gIgnoreCanUseXXX {
            return true
        }
        
        // FaceValue must be the only Feature selected
        return rankList[ rank ]!.features.count == 1
        && rankList[ rank ]!.features[0] == .faceValue
    }
    
    
    func canUseShortDescription( rank: UUID ) -> Bool {
        
        if gIgnoreCanUseXXX {
            return true
        }
        
        // ShortDescriptions must be the sole Feature
        // ... and that Feature must support HasShortDescription
        // ... unlikely to be a problem as if not included in the list below we will not be able access it
        // Only one feature is allowed in Features array for shortDescription Pattern
        if rankList[ rank ]!.features.count == 1 {
            let f = rankList[ rank ]!.features[0]
            if f == .country {
                return true
            }
        }
        return false
        
// FIXME: None of this works - some does not even compile
//        if rankList[ rank ]!.features.count == 1 {
//            let v = rankList[ rank ]!.features[0]
//            let conforms: Bool = v is (any HasShortDescription)
//            if let _ = v.Self as? any HasShortDescription.Type {
//                return true
//            }
//            return false
//        }
//
//        var v = rankList[ rank ]!.features[0]
//        let a = v as Any
//        let conforms: Bool = (v as Any) is (any HasShortDescription)
//        if let _ = rankList[ rank ]!.features[0] as? (any HasShortDescription) {
//        }


    }
    
    
    func canUseSequence( rank: UUID ) -> Bool {
        
        if gIgnoreCanUseXXX {
            return true
        }
        
        // Sequence can only be used on lists of Features >= 1
        return rankList[ rank ]!.features.count > 0
    }
    
    
    func canUseInteger( rank: UUID ) -> Bool {
        
        if gIgnoreCanUseXXX {
            return true
        }
        
        // FIXME: I think this is redundent
        // Integer only allowed if there are no Features
        return rankList[ rank ]!.features.isEmpty
    }
    
    
    func canSelectFeatures( _ rank: UUID ) -> Bool {
        
        isValidID( rank )
    
        // We can edit the features of a Rank if there are no features
        // ... selected "to the right"
        
//        print ( rankList )
        let a = rankList.suffix(from: indexOfRankWithID( rank ) + 1 )
//        print (a)
        let b = a.reduce( 0 ) { (wip, next) in wip + next.features.count}
//        print (b)
        if b == 0 {
            return true
        }

        return false
    }
}

