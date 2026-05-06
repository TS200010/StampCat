//
//  String+Normalised.swift
//  StampCat
//
//  Created by Anthony Stanners on 12/07/2023.
//

import Foundation

extension String {
    func normalised( ) -> String {
        return self.lowercased().replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "-", with: "")
    }
}
