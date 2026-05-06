//
//  Stack.swift
//  PoGoPVP
//
//  Created by Anthony Stanners on 26/08/2022.
//

import Foundation

struct Stack<T>: CustomStringConvertible where T:CustomStringConvertible {
    
    private var items: [T]=[]
    
    var description: String{
        return "--- Stack Begin ---\n" +
//            items.map({"\($0)"}).joined(separator: "\n") +
        items.map({"\($0.description)"}).joined(separator: "\n") +
            "\n--- Stack End ---\n"
    }
    
    init(){}
    
    init( anyItems: [ T ] ){
        
        items = anyItems
    }
    
    
    mutating  func push( _ item: T ){
        
        self.items.insert(item, at: 0)
    }
    
    
    func dump() -> Void {
        
        print( description )
    }
    

    @discardableResult mutating func pop() -> T? {
        
        if items.isEmpty { return nil }
        return self.items.removeFirst()
    }
    
    
    func peek() -> T? {
        
        if items.isEmpty { return nil }
        return self.items.first
    }
    
    
    mutating func discardTop() -> Void {
        pop()
    }
    
    
    mutating func popAsString() -> String{
        
        return pop()?.description ?? "Pop failed"
    }
    
    func getItemsAsArray() -> [ T ] {
        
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


