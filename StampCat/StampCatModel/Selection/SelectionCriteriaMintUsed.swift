//
//  DiscriminatorMintUsed.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/08/2023.
//

import Foundation


enum StampSelectorMintUsed: Codable, CustomStringConvertible {
    
    case unset
    
    case mint
    
    case used
    
    init(){self = .unset}
    
    var description: String { get {
        switch self {
        case .unset:
            return "Not Set"
        case .mint:
            return "Mint"
        case .used:
            return "Used" /*"Used Mint/Used"*/
        }
    }}
}
