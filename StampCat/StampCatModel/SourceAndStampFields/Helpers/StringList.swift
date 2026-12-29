//
//  RefCatList.swift
//  StampCat
//
//  Created by Anthony Stanners on 19/06/2024.
//

import Foundation

struct StringList: CustomStringConvertible, Codable, Hashable {
    
    var description: String {
        get {
            if _stringList.count == 0 { return "List Empty" }
            var sWIP = _stringList[0].description
            if _stringList.count == 1 { return sWIP }
            for i in 1..._stringList.count-1 {
                sWIP += ", " + _stringList[i].description
            }
            return sWIP
        }
    }
    
    init(){}
    
    init( from: String ) {
        // Need to think about if we need to implement this as we need to create an [String] from String
        assert(true)
    }

    private var _stringList: [ String ] = []
    var elements: [String] { _stringList }
    
    func isSet() -> Bool {
        return !( _stringList.count == 0 )
    }
    
    mutating func add( element: String ) {
        if !_findString( element: element ) {
            _stringList.append( element )
        }
    }
    
    private func _findString ( element: String ) -> Bool {
        for item in _stringList {
            if item == element {
                return true
            }
        }
        return false
    }
    

}
