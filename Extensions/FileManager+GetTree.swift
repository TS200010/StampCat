//
//  FileManager+GetTree.swift
//  StampCat
//
//  Created by Anthony Stanners on 14/09/2023.
//

import Foundation

extension FileManager {
    
    func getTree( url: URL? ) -> [ Tree<String> ] {
        
        if url==nil {
            return []
        }
        
        if !url!.isDirectory {
            let fileName = url!.lastPathComponent
            return [ Tree( value: fileName, id: url!, children: nil ) ]
        }
        
        var entries: [URL] = []
        var root = Tree<String>( value: url!.lastPathComponent, id: url! , children: nil )

        do {
            entries = try contentsOfDirectory(at: url!, includingPropertiesForKeys: [ .isDirectoryKey ], options: [ .skipsHiddenFiles ] )
        }
        catch {
            return []
        }
        
        for entry in entries {
            var newEntry:  Tree<String>
            if entry.isDirectory {
                newEntry = getTree( url: entry )[ 0 ]
            } else {
                newEntry = Tree( value: entry.lastPathComponent, id: entry, children: nil )
            }
            
            // Conditional below is required to add the optional children array with its first child
            // ... some obscure SWIFT behaviour with these wretched Optionals
            if ( root.children?.append( newEntry ) == nil ) {
                root.children = [ newEntry ]
            }
        }

        return [ root ]
    }
}
