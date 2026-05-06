//
//  CanHaveChildren.swift
//  StampCat
//
//  Created by Anthony Stanners on 07/09/2023.
//

import Foundation

protocol CanHaveChildren: Identifiable, Codable, Equatable {
    
    var name: String { get set }
    var children: [ Self ]? { get set }
    var id: UUID { get set }
    var numLeaves: Int { get }
    var hasChildren: Bool { get }
    
    mutating func addChild( child: Self ) -> Void
    mutating func deleteChild( id: UUID ) -> Bool
    func          getChild( id: UUID ) -> Self?

}

extension CanHaveChildren {
    
    static func == ( lhs: Self, rhs: Self ) -> Bool {
        
        // Ignore the IDs, they may be different
        return lhs.children == rhs.children
    }
    
    
    var hasChildren: Bool { get {
        
        if children==nil {
            return false
        }
        return children!.count != 0
    }}
    
    
    mutating func addChild( child: Self ) -> Void {
    
        if children==nil {
            children = []
        }
        
        let c = child
        children!.append( c )
    }
    
    
    func getChild( id: UUID ) -> Self? {
        
        if hasChildren {
            let children = self.children!
            for i in 0...children.count-1 {
                if children[ i ].id == id {
                    return children[ i ]
                }
                if hasChildren {
                    if let child = children[ i ].getChild( id: id ) {
                        return child
                    }
                }
            }
        }
        return nil
    }
    
    
    mutating func deleteChild( id: UUID ) -> Bool {
        
        if hasChildren {
            for i in 0...children!.count-1 {
                if children![ i ].id == id {
                    children!.remove( at: i )
                    return true
                }
                if hasChildren {
                    if children![ i ].deleteChild( id: id ) {
                        return true
                    }
                }
            }
        }
        return false
    }
    
    var isLeaf: Bool { get {
        
        if children == nil {
            return true
        }
        if children!.count == 0 {
            return true
        }
        return false
    }}
    
    
    var numLeaves: Int { get {
        
        // Number of branches with no children ( isLeaf = true )
        if children == nil {
            return 1 // Thats us
        }
        if children!.count == 0 {
            return 1 // Thats us
        }
        var n: Int = 0
        for i in 0...children!.count-1 {
            if children![i].isLeaf  {
                n += 1
            } else {
                n += children![i].numLeaves
            }
        }
        return n
    }}
}


// For Unit Testing
#if DEBUG
final class UnitTestCanHaveChildren: CanHaveChildren, Identifiable, Codable, Equatable {

    var children: [ UnitTestCanHaveChildren ]? = []
    var id = UUID()
    var name = "For Unit Test"
    
}
#endif
