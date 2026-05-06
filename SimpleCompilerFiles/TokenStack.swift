//
//  TokenStack.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/01/2024.
//

import Foundation

struct TokenStack: CustomStringConvertible {
    
    private var items: [ Token ]=[]
    
    var description: String{
        return "--- Stack Begin ---\n" +
            //            items.map({"\($0)"}).joined(separator: "\n") +
        items.map({"\($0.description2)"}).joined(separator: "\n") +
        "\n--- Stack End ---\n"
    }
    
    init(){}
    
    init( anyItems: [ Token ] ){
        
        items = anyItems
    }
    
    
    mutating  func push( _ item: Token ){
        
        self.items.insert(item, at: 0)
    }
    
    
    func dump() -> Void {
        
        print( description )
    }
    
    
    @discardableResult mutating func pop() -> Token? {
        
        if items.isEmpty { return nil }
        return self.items.removeFirst()
    }
    
    
    func peek() -> Token? {
        
        if items.isEmpty { return nil }
        return self.items.first
    }
    
    
    mutating func discardTop() -> Void {
        pop()
    }
    
    
    mutating func popAsString() -> String{
        
        return pop()?.description ?? "Pop failed"
    }
    
    func getItemsAsArray() -> [ Token ] {
        
        return items
    }
    
        //    func getAsStringArray() -> [ String ] {
        //
        //        var saWIP: [ String ] = []
        //
        //        guard !isEmpty() else {
        //            return saWIP
        //        }
        //
        //        for item in items {
        //            saWIP.append( item.description )
        //        }
        //        return saWIP
        //    }
        //
    
    var isEmpty:Bool { get {
        
        return items.isEmpty
    }}
}


