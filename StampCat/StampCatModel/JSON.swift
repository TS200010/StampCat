//
//  JSON.swift
//  StampCat
//
//  Created by Anthony Stanners on 24/07/2023.
//

import Foundation
import SwiftUI

// MARK: --- createJSON()->String

extension EnumAccessibleRecordsCollection {
    
    func createJSON() -> String {
        var jsonString: String = ""
        NSCursor.operationNotAllowed.push()

        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            let jsonData = try encoder.encode(records)
            jsonString = String(data: jsonData, encoding: .utf8)!
//            print(jsonString)

            // and decode it back
//            let decodedSentences = try JSONDecoder().decode([EnumAccessibleRecord].self, from: jsonData)
//            print(decodedSentences)
        } catch { print(error) }
        NSCursor.pop()
        return jsonString
    }
    
}
