//
//  StampList.swift
//  StampCat
//
//  Created by Anthony Stanners on 22/06/2023.
//

import Foundation

// TODO: Refactor with SourceList - code is exactly the same

protocol StampList: CustomStringConvertible, Codable {
    
    var stampList: [ String ] { get set }
    
    var description: String { get }
}

extension StampList {
    
    var description: String { get {
        if stampList.count == 0 { return "List Empty" }
        var sWIP = stampList[0].description
        if stampList.count == 1 { return sWIP }
        for i in 1...stampList.count-1 {
            sWIP += ", " + stampList[i].description
        }
        return sWIP
    } }
    
    mutating func append( stamp: String ) {
        if !_findStamp( stamp: stamp ) {
            stampList.append( stamp )
        }
    }
    
    private func _findStamp( stamp: String ) -> Bool {
        for item in stampList {
            if item == stamp {
                return true
            }
        }
        return false
    }
}

struct StampsCreated: StampList, Hashable {
    
    var description: String = ""
    
    var stampList: [ String ] = []
    
}
