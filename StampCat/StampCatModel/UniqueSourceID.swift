//
//  UniqueSourceID.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/06/2024.
//

import Foundation

class UniqueSourceID: CustomStringConvertible {
    
    var description: String {
        return value
    }
    
    var value: String = ""
    
    private static var _USIDDict: [ String : Bool ] = [:]
    
    init?( from candidateID: String ) {
        
        let separator = "."
        // We are going to use "." as a deliminter to separate our USID decoration from the base ID
        // ... so we cannot accept candidateID's that already contain a "."
        if candidateID.contains( separator ) {
            return nil
        }
        
        if let _ = UniqueSourceID._USIDDict[ candidateID ]  {
            // We fall right through and decorate the supplied candidateID until we get something unique
        } else {
            UniqueSourceID._USIDDict[ candidateID ] = true
            value = candidateID
            return
        }
        
        for char in "123456789abcdefghijklmnopqrstuvwxyz" {
            let attemptedID = candidateID + "." + String( char )
            if let _ = UniqueSourceID._USIDDict[ attemptedID ]  {
                // We fall through and try again
            } else {
                UniqueSourceID._USIDDict[ attemptedID ] = true
                value = attemptedID
                return
            }
        }
        return nil
    }
    
    
    static func getBaseID( id: String ) -> String {
        
        return id.components(separatedBy: ".").first ?? ""
    }
}


typealias USID = UniqueSourceID
