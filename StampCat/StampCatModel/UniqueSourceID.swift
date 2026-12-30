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
    
    final class Registry {
        fileprivate var used = Set<String>()
    }

    static func isOpenMachinID(_ id: String) -> Bool {
        id.count == 8 && id.hasPrefix("S-") && id.dropFirst(2).allSatisfy { $0.isASCII && $0.isNumber }
    }

    init?(from candidateID: String, in registry: Registry) {
        guard !candidateID.contains(".") else { return nil }
        if registry.used.insert(candidateID).inserted {
            value = candidateID
            return
        }

        // Only legacy references may be disambiguated by adding a suffix.
        guard !Self.isOpenMachinID(candidateID) else { return nil }
        for suffix in "123456789abcdefghijklmnopqrstuvwxyz" {
            let decorated = candidateID + "." + String(suffix)
            if registry.used.insert(decorated).inserted {
                value = decorated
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
