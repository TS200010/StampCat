//
//  UserDefaults.swift
//  StampCat
//
//  Created by Anthony Stanners on 07/05/2023.
//

import Foundation

extension UserDefaults {
    
    // Use:
    //   print( UserDefaults.taxonomy1 )
    //   UserDefaults.taxonomy1 = ...

    private enum Keys {
        
        static let taxonomy1 = "Taxonomy1"
        static let taxonomy2 = "Taxonomy2"
        static let taxonomy3 = "Taxonomy3"
        static let sourceSelectedFields = "SourcesSelectedFields"
    }
    
    func reset(){

        removeObject(forKey: Keys.taxonomy1)
        removeObject(forKey: Keys.taxonomy2)
        removeObject(forKey: Keys.taxonomy3)
        removeObject(forKey: Keys.sourceSelectedFields)
    }
    
    func valueExists(forKey key: String) -> Bool {
        return object(forKey: key) != nil
    }
    
    static func keyIsValid( key: String ) -> Bool {
        return
            key == Keys.taxonomy1 ||
            key == Keys.taxonomy2 ||
            key == Keys.taxonomy3 ||
            key == Keys.sourceSelectedFields
    }
    
    class var taxonomy1: Bool {
        get {
            return UserDefaults.standard.bool(forKey: Keys.taxonomy1)
        }
        set{
            UserDefaults.standard.set(newValue, forKey: Keys.taxonomy1)
        }
    }
    
    class var sourcesSelectedFields: Bool {
        get {
            return UserDefaults.standard.bool(forKey: Keys.sourceSelectedFields)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Keys.sourceSelectedFields)
        }
    }
}
