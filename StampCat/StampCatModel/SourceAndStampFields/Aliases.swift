//
//  Aliases.swift
//  StampCat
//
//  Created by Anthony Stanners on 26/09/2023.
//

import Foundation

struct Aliases: StampList, Hashable {
    
    var description: String { get {
    
        if stampList.count == 0 {
            return "No Aliases"
        }
        var strWIP = stampList[0].description
        if stampList.count == 1 { return strWIP }
        for i in 1...stampList.count-1 {
            strWIP += ", " + stampList[i].description
        }
        return strWIP
    }}
    
    var stampList: [ String ] = []
    
}
