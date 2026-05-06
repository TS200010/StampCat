//
//  StampCatEnum.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/05/2023.
//

import Foundation

protocol StampCatEnum: CaseIterable, CustomStringConvertible {
    static var unset: Self { get }
    var description: String { get }
}
 
extension StampCatEnum { init(){ self = .unset } }

