//
//  URL+IsDirectory.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/09/2023.
//

import Foundation

extension URL {

    var isDirectory: Bool { get {
        return (try? self.resourceValues(forKeys: [.isDirectoryKey]))?.isDirectory == true
    }}
    
    // This does almost the same as isDirectory but the function is needed because isDirectory does
    // ... not always seem to work :(
    var fileExistsAtPath: Bool { get {
        let path = self.path
        if ( FileManager.default.fileExists(atPath: path) ) {
            return true
        } else {
            return false
        }
    }}
    
    // Neither always seem to work so we try this!
    var isTextFile: Bool { get {
//        print( self )
//        print( self.pathExtension )
//        print( self.lastPathComponent)
        return self.pathExtension == "txt"
    }}
    
    // Neither always seem to work so we try this!
    var isCSVFile: Bool { get {
//        print( self )
//        print( self.pathExtension )
//        print( self.lastPathComponent)
        return pathExtension.lowercased() == "csv"
    }}
    
}

