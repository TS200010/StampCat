//
//  MoselFSM.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/09/2023.
//

import Foundation
import SwiftUI

struct Override <T> {
    
    var overridden: Bool
    var overriddenValue: T

    mutating func set( overrideValue: T ) {
        
        overridden = true
        self.overriddenValue = overrideValue
    }
}

@Observable
class ModelFSM {

    var canStart: Bool = true
    var canReset: Bool = false
    var canChooseSources: Bool = false
    var canBacktrackChooseSources: Bool = false
    var canCreateMasterSourcesList: Bool = false
    var canBackTrackMasterSourcesList: Bool = false
    var canCreateMasterStampsList: Bool = false
    var canBacktrackMasterStampsList: Bool = false
    var canAddStampSelectorPolicies: Bool = false
    var canUndoStampSelectorPolicies: Bool = false
    var canGenerateStampLists: Bool = false
    var canUndoGenerateStampLists: Bool = false
    var canStartStampSelection: Bool = false
    var canStartNumberingSystem: Bool = false
    var canAddTaxonomy: Bool = false
    var canUndoTaxonomy: Bool = false
    var canCreateCatalogs: Bool = false
    
    var selectorPolicyStore: SelectorPolicyStore?
    
    var navigatorToShow: Navigators = .startupNavigator
    var centralViewToShow: CentralViews = .workflowView
    var inspectorToShow: Inspectors = .contextInspector
    
    var navigatorOverride = Override<Navigators>( overridden: false, overriddenValue: .startupNavigator )
    var centralViewOverride = Override<CentralViews>( overridden: false, overriddenValue: .emptyView )
    var inspectorOverride = Override<Inspectors>( overridden: false, overriddenValue: .contextInspector )
    
    private var _state: ModelFSMStates = .startingUp
    
    private func _updateVars() {
    // TODO: Replace with computed properites once available for @Published variables Sonoma?
        
        canStart                        = (   _state == .startingUp || _state == .awaitingSources )
        canReset                        = !(  _state == .startingUp )
        canChooseSources                = ( ( _state == .awaitingSources ) || ( _state == .editingSources ) )
        canBacktrackChooseSources       = (   _state == .editingSources )
        canCreateMasterSourcesList      = (   _state == .editingSources )
        canBackTrackMasterSourcesList   = (   _state == .masterSourceListGenerated )
        canCreateMasterStampsList       = (   _state == .masterSourceListGenerated )
        canBacktrackMasterStampsList    = (   _state == .masterStampListGenerated )
        canStartStampSelection          = (   _state == . masterStampListGenerated )
        canAddStampSelectorPolicies     = ( ( _state == .awaitingStampSelectorPolicies )
                                            || ( _state ==  .editingStampSelectorPolicies ) )
        canUndoStampSelectorPolicies    = ( ( _state == .awaitingStampSelectorPolicies )
                                            || ( _state ==  .editingStampSelectorPolicies ) )
        canGenerateStampLists           = (   _state == .editingStampSelectorPolicies )
        canUndoGenerateStampLists       = (   _state == .allStampListsGenerated )
        canStartNumberingSystem         = (   _state == .allStampListsGenerated )
        canAddTaxonomy                  = ( ( _state == .awaitingTaxonomies ) || ( _state == .editingTaxonomies) )
        canUndoTaxonomy                 = ( ( _state == .awaitingTaxonomies ) || ( _state == .editingTaxonomies) )
        canCreateCatalogs               = (   _state == .editingTaxonomies )
        
        centralViewToShow = _determineCentralViewToShow()
        navigatorToShow   = _determineNavigatorToShow()
        inspectorToShow   = _determineInspectorToShow()
    }
    
    // MARK: --- Override Central View
    func overrideCentralView( centralView: CentralViews ) -> Void {
        
        centralViewOverride.overridden = true
        centralViewOverride.overriddenValue = centralView
        // IMPORTANT: The following call has to occur after overridden value is set above
        centralViewToShow = _determineCentralViewToShow()
    }
    
    
    func isCentralViewSelected( centralView: CentralViews ) -> Bool {
        
        return ( _determineCentralViewToShow() == centralView )
    }
    

    private func _determineCentralViewToShow() -> CentralViews {
        
        if centralViewOverride.overridden {
            //            centralViewOverride.overridden = false
            return centralViewOverride.overriddenValue
        }
        
        switch _state {
            
        case .startingUp:
            return .workflowView
            
        case .awaitingSources:
            return .sourceListingView
            
        case .editingSources:
            return .sourceListingView
            
        case .masterSourceListGenerated:
            return .sourceRecordsView
            
        case .masterStampListGenerated:
            return .masterStampsView
            
        case .awaitingStampSelectorPolicies:
            return .selectorPolicyView
            
        case .editingStampSelectorPolicies:
            return .selectorPolicyView
            
        case .allStampListsGenerated:
            return .selectedStampsView
            
        case .awaitingTaxonomies:
            return .taxonomiesView
            
        case .editingTaxonomies:
            return .taxonomiesView
            
        case .catalogGenerated:
            return .catalogView

        }
    }
    
    // MARK: --- Override Navigators
    func overrideNavigator( navigator: Navigators ) {
        
        navigatorOverride.overridden = true
        navigatorOverride.overriddenValue = navigator
        // IMPORTANT: The following call has to occur after overridden value is set above
        navigatorToShow = _determineNavigatorToShow()
    }
    
    
    func isNavigatorSelected( navigator: Navigators ) -> Bool {
        
        return ( _determineNavigatorToShow() == navigator )
    }
    
    
    private func _determineNavigatorToShow() -> Navigators {
        
        if navigatorOverride.overridden {
            return navigatorOverride.overriddenValue
        }
        
        switch _state {
            
        case .startingUp:
            return .startupNavigator
            
        case .awaitingSources:
            return .sourcesNavigator
            
        case .editingSources:
            return .sourcesNavigator
            
        case .masterSourceListGenerated:
            return .sourcesNavigator

        case .masterStampListGenerated:
            return .sourcesNavigator
            
        case .awaitingStampSelectorPolicies:
            return .stampSelectionNavigator
            
        case .editingStampSelectorPolicies:
            return .stampSelectionNavigator
            
        case .allStampListsGenerated:
            return .stampSelectionNavigator

        case .awaitingTaxonomies:
            return .numberingSystemsNavigator
            
        case .editingTaxonomies:
            return .numberingSystemsNavigator
            
        case .catalogGenerated:
            return .catalogNavigator
        }
    }
    
    
    // MARK: --- Override Inspectors
    func overrideInspector( inspector: Inspectors ) {
        
        inspectorOverride.overridden = true
        inspectorOverride.overriddenValue = inspector
        // IMPORTANT: The following call has to occur AFTER overridden value is set above
        inspectorToShow = _determineInspectorToShow()
    }
    
    
    func isInspectorSelected( inspector: Inspectors ) -> Bool {
        
        return ( _determineInspectorToShow() == inspector )
    }
    
    
    private func _determineInspectorToShow() -> Inspectors {
        
        if inspectorOverride.overridden {
            return inspectorOverride.overriddenValue
        } else {
            return .contextInspector
        }
    }
        
    
    // MARK: --- Change State
    func changeState( trigger: modelFSMTriggers ) {
        
        navigatorOverride.overridden = false
        centralViewOverride.overridden = false
        inspectorOverride.overridden = false
        
        switch _state {
            
        case .startingUp:
            switch trigger {
            case .reset:
                _state = .startingUp
                
            case .start:
                _state = .awaitingSources
                
            case .addSource:
                _state = .editingSources
                
            default:
                assert(false)
            }

        case .awaitingSources:
            switch trigger {
            case .reset:
                _state = .startingUp
                
            case .start:
                _state = .awaitingSources
                
            case .addSource:
                _state = .editingSources
                
            case .undo:
                _state = .startingUp
                
            default:
                assert(false)
            }
            
            
        case .editingSources:
            switch trigger {
            case .reset:
                _state = .startingUp
                
            case .addSource:
                _state = .editingSources
                
            case .generateMasterSourcesList:
                _state = .masterSourceListGenerated
                
            case .undo:
                _state = .awaitingSources
                
            default:
                assert(false)
            }
            
        case .masterSourceListGenerated:
            switch trigger {
            case .reset:
                _state = .startingUp
                
            case .generateMasterStampList:
                _state = .masterStampListGenerated
                
            case .undo:
                _state = .editingSources
                
            default:
                assert(false)
            }
            
            
        case .masterStampListGenerated:
            switch trigger{
            case .reset:
                _state = .startingUp

            case .startStampSelection:
                _state = .awaitingStampSelectorPolicies

            case .undo:
                _state = .masterSourceListGenerated
                
            default:
                assert(false)
            }
            
            
        case .awaitingStampSelectorPolicies:
            switch trigger {
            case .reset:
                _state = .startingUp

            case .addSelectorPolicy:
                _state = .editingStampSelectorPolicies

            case .undo:
                _state = .masterStampListGenerated
                
            default:
                assert(false)
            }
            

        case .editingStampSelectorPolicies:
            switch trigger {
            case .reset:
                _state = .startingUp
                
            case .addSelectorPolicy:   
                _state = .editingStampSelectorPolicies
                
            case .deleteDiscriminatorPolicy:
                _state = .editingStampSelectorPolicies

            case .generateAllStampLists:
                _state = .allStampListsGenerated

            case .undo:
                _state = .awaitingStampSelectorPolicies
                
            default:
                assert(false)
            }
            
            
        case .allStampListsGenerated:
            switch trigger {
            case .reset:
                _state = .startingUp
                
            case .startTaxonomies:
                _state = .awaitingTaxonomies

            case .undo:
                _state = .editingStampSelectorPolicies
                
            default:
                assert(false)
            }
            
            
        case .awaitingTaxonomies:
            switch trigger {
            case .reset:
                _state = .startingUp
            
            case .startTaxonomies:
                _state = .awaitingTaxonomies
                
            case .addTaxonomy:
                _state = .editingTaxonomies
                
            case .undo:
                _state = .allStampListsGenerated
                
            default:
                assert(false)
            }
            
            
        case .editingTaxonomies:
            switch trigger {
            case .reset:
                _state = .startingUp

            case .addTaxonomy:
                _state = .editingTaxonomies
                
            case .deleteTaxonomy:
                _state = .editingTaxonomies
                
            case .undo:
                _state = .awaitingTaxonomies
                
            default:
                assert(false)
            }
            
        case .catalogGenerated:
            switch trigger{
            case .reset:
                _state = .startingUp
            case .start:
                assert(false)
            case .addSource:
                assert(false)
            case .deleteLastSource:
                assert(false)
            case .generateMasterSourcesList:
                assert(false)
            case .generateMasterStampList:
                assert(false)
            case .startStampSelection:
                assert(false)
            case .addSelectorPolicy:
                assert(false)
            case .deleteDiscriminatorPolicy:
                assert(false)
            case .generateAllStampLists:
                assert(false)
            case .startTaxonomies:
                assert(false)
            case .addTaxonomy:
                assert(false)
            case .deleteTaxonomy:
                assert(false)
            case .generateCatalog:
                assert(false)
            case .undo:
                _state = .editingTaxonomies
            default:
                assert(false)
            }
        }
        
//        print("Current State: \(saveState) Trigger: \(trigger) New State: \(state)")
        
        // TODO: Replace with computed properites once available for @Published variables
        _updateVars()
    }
}
