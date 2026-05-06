//
//  URL＋AsString.swift
//  StampCat
//
//  Created by Anthony Stanners on 21/11/2023.
//

import Foundation
    
extension URL {
    
    func asString( ) -> String {

        var data = Data()
        
        do { data = try Data( contentsOf: self )
        } catch {
            return ""
        }
        
        if let string = String(data: data, encoding: .utf8){
            return string
        }
        
        return ""
    }
    
}
