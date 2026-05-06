//
//  Array+SafeIndex.swift
//  StampCat
//
//  Created by Anthony Stanners on 01/12/2023.
//

import Foundation


extension Array {
  subscript(safe index: Index) -> Element? {
    0 <= index && index < count ? self[index] : nil
  }
}
