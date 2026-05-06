//
//  SourceListingInspector.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/11/2023.
//

import Foundation
import SwiftUI


extension URL {
    
    var createdDate: Date {
        let _ = self.startAccessingSecurityScopedResource()
        let attributes = try! FileManager.default.attributesOfItem(atPath: self.path)
        let creationDate = attributes[.creationDate] as? Date ?? Date()
        defer {
            self.stopAccessingSecurityScopedResource()
        }
        return creationDate
    }
    
    
    var modifiedDate: Date {
        let _ = self.startAccessingSecurityScopedResource()
        let attributes = try! FileManager.default.attributesOfItem(atPath: self.path)
        let modificationDate = attributes[.modificationDate] as? Date ?? Date()
        defer {
            self.stopAccessingSecurityScopedResource()
        }
        return modificationDate
    }
    
    
    var size: Double {
        let _ = self.startAccessingSecurityScopedResource()
        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: self.path)
            let size = attributes[.size] as? Double ?? 0
            defer {
                self.stopAccessingSecurityScopedResource()
            }
            return size
        } catch {
            return 0
        }
    }
}

struct SourceListingInspector : View {
    
    @Environment(UIState.self)    var uiState
    
    var body: some View {
        let a = uiState.selectedSourceFile
        let b = a?.size
        Text( b?.description ?? "fdggsf" )
        Spacer()
    }
}
