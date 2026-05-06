//
//  WorkflowSteps.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/09/2023.
//

import Foundation


enum ModelFSMStates {
    case startingUp
    
    case awaitingSources
    
    case editingSources
    
    case masterSourceListGenerated
    
    case masterStampListGenerated
    
    case awaitingStampSelectorPolicies
    
    case editingStampSelectorPolicies
    
    case allStampListsGenerated
    
    case awaitingTaxonomies
    
    case editingTaxonomies
    
    case catalogGenerated
}

enum modelFSMTriggers {
    case reset
    
    case start
    
    case addSource
    
    case deleteLastSource
    
    case generateMasterSourcesList
    
    case generateMasterStampList
    
    case startStampSelection
    
    case addSelectorPolicy
    
    case deleteSelectorPolicy
    
    case generateAllStampLists

    case addDiscriminatorPolicy
    
    case deleteDiscriminatorPolicy
    
    case startTaxonomies
    
    case addTaxonomy
    
    case deleteTaxonomy
    
    case generateCatalog
    
    case undo
    
}
