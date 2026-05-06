//
//  File.swift
//  StampCat
//
//  Created by Anthony Stanners on 08/06/2023.
//

import Foundation

extension String {
    func isSet() -> Bool {
        return !(self == gUnset || self == "")
    }
}
