//
//  StackView.swift
//  StampCat
//
//  Created by Anthony Stanners on 09/10/2023.
//

import Foundation
import SwiftUI

struct FramedStack <T>: Codable, Equatable where T: Equatable & Codable & CustomStringConvertible {
    
    var stack: [ T ]
    
    private var ptr: Int
    
    mutating func incrementPtr() -> Void {
        
        if ptr < stack.count {
            ptr = ptr + 1
        }
    }
    
    
    mutating func decrementPtr() -> Void {
        if ptr > 0 {
            ptr -= 1
        }
    }
    
    
    var top: [T] { get {
        
        return Array( stack.prefix(through: ptr-1 ))
    }}

    
    var bottom: [T] { get {
        
        return Array( stack.suffix( from: ptr ))
    }}
    
    
    var count: Int { get {
        
        return stack.count
    }}
    
    
    init( stack: [ T ] ) {
        
        self.stack = stack
        ptr = 0
    }
    
    
    mutating func setFrame( ptr: Int ) -> Void {
        
        self.ptr = ptr
    }
    
    
    mutating func pop() -> [T] {
        
        let top  = Array( stack.prefix(through: ptr-1 ))
        stack = Array( stack.suffix( from: ptr ))
        ptr = 0
        return top
    }
    
    
    mutating func push( elements: [T] ) -> Void {
        
        stack = elements + stack
        ptr = elements.count
    }
    
    
    var isEmpty: Bool { get {
        return stack.isEmpty
    }}
    
    
    func asStrings() -> [ String ] {
        
        return stack.map { $0.description }
    }
}


struct StackFeatureSelector: View {
    
    @ObservedObject var taxonomyWIP: Taxonomy
    @Binding var rankIDWeAreEditing: UUID
    @Binding var stack: FramedStack< EnumAccessibleFieldID >
    
    var body: some View {
        
        let index  = taxonomyWIP.rankList.firstIndex( where: { $0.id == rankIDWeAreEditing } ) ?? 0

        VStack {
            CloseList( list: stack.top )
            
            Button(
                action: {
                    stack.decrementPtr()
                    taxonomyWIP.rankList[ index ].features = stack.top
                },
                label: {
                    Image( systemName: "arrowtriangle.down")
                }
            )
            
            Divider()
            
            Button(
                action: {
                    stack.incrementPtr()
                    taxonomyWIP.rankList[ index ].features = stack.top
                },
                label: {
                    Image( systemName: "arrowtriangle.up")
                }
            )
            
            CloseList( list: stack.bottom )

        }
    }
}
    
    



