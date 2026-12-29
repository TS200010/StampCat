//
//  UIState.swift
//  StampCat
//
//  Created by Anthony Stanners on 28/11/2023.
//

import Foundation

@Observable
class UIState {
    
    static let defaultURL: String = "\\NoSourceFile"

    var selectedNavigator: Navigators = .startupNavigator
    
    var selectedSourceFile: URL? = URL(string: defaultURL)
    
    let sourceSelection = GridSelection()
    
    var selectedStampStoreID: StampStore.ID?
      
    let stampSelection = GridSelection()

    var selectedTaxonomyId: Taxonomy.ID?
    
    var selectedSelectorPolicyID: SelectorPolicy.ID?
    
    var selectedDiscriminatorPolicyID: DiscriminatorPolicy.ID?
    
    var fieldSelectionDataStore: [ UUID :  FieldsSelectionData ] = [ : ]

    func reset() -> Void {
        
        selectedNavigator = .startupNavigator
        selectedSourceFile = URL(string: UIState.defaultURL)
        sourceSelection.selected = nil
        selectedStampStoreID = nil
        stampSelection.selected = nil
        selectedTaxonomyId = nil
        selectedSelectorPolicyID = nil
        selectedDiscriminatorPolicyID = nil
    }
}
