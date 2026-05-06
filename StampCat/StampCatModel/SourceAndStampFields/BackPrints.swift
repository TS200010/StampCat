//
//  BackPrints.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/06/2023.
//

import Foundation

enum SortStrategies{
    case unset
    case numericAscendint
    case numericDescending
    case nameAscending

}

enum backPrints: String, Comparable, EnumAccessible {
    
    static func < (lhs: backPrints, rhs: backPrints) -> Bool {
        switch sortStrategy {
            
        case .unset:
            return false
        case .numericAscendint:
            return false
        case .numericDescending:
            return false
        case .nameAscending:
            return false
        }
    }
    
    typealias T = Self
    
    case unset = "Unset"
    case letterD = "Letter D"
    case star10pt = "10pt Star"
    case star5pt = "5pt Star"
    case notRelavent = "Not Relavent"

    static var sortStrategy: SortStrategies = .unset
}


// FIXME: WIP for StampCatNumber
extension backPrints {
    
    var i: Int { set {  } get { 0 } }
    
//    func pattern( someVar: Any ) -> String {
//        return "Some string dependent on someVar and the enum itself"
//    }
}

extension backPrints {
    
    init(){
        self = .unset
    }
}

extension backPrints {
    
    func isSet() -> Bool {
        return self != .unset
    }
}

extension backPrints: CustomStringConvertible{
    
    var description: String { return self.rawValue }
}


extension backPrints {
    static func createEnum( from: String ) -> backPrints {
        switch from {
        case "LETTER-D":        return .letterD
        case "Letter D":        return .letterD
            
        case "STAR-10":         return .star10pt
        case "10pt Star":       return .star10pt
            
        case "STAR-5":          return .star5pt
        case "5pt Star":        return .star5pt
            
        case "NOT-RELAVENT":    return .notRelavent
        case "NOTRELAVENT":     return .notRelavent
        default: return.unset
        }
    }
}
