//
//  Discriminator.swift
//  StampCat
//
//  Created by Anthony Stanners on 29/07/2023.
//

import Foundation
import SwiftUI

/// A type that models discriminating between stamps.
///
/// There are many features of stamps represented by the properties of  ``StampRecord``s.
/// Not all of these properties need to be examined to uniquely identify a stamp. Depending on the properties
/// of similar stamps, the properties that need to be examined to uniquely identify a stamp varies.
///
/// A ``Discriminator`` captures this functionality. One or more ``Discriminator`` (created  with different
/// ``DiscriminatorPolicies`` may be associated with any particular stamp.
///
struct Discriminator: Codable, Equatable, CustomStringConvertible, Hashable {
    
    // MARK: --- Public Static properties
    
    // MARK: --- Public properties
    
    var fields: [ EnumAccessibleFieldID ] = [ ]
    
    // MARK: --- Public methods
    
    mutating func determineDiscriminatorFIelds( usingPolicy policy: DiscriminatorPolicy, usingFields: [ EnumAccessibleFieldID ], forCandidate candidate: EnumAccessibleRecord, inTargets targets: [ EnumAccessibleRecord ] ) -> Void {
        
        fields = _determineDiscriminatorFields( usingPolicy: policy, usingFields: usingFields, forCandidate: candidate, inTargets: targets )
    }
    
    // MARK: --- CustomStringConvertible conformance
    
    var description: String { get {

        var s: String = ""
        for f in fields {
            if s != "" { s = s + "\n" }
            s = s + f.description
        }
        return s
    }}
    
    // MARK: --- Internal
    
    // MARK: --- Private
    
    mutating private func _determineDiscriminatorFields( 
                usingPolicy policy:              DiscriminatorPolicy,
                usingFields fieldsToConsider:    [ EnumAccessibleFieldID ],
                forCandidate candidate:          EnumAccessibleRecord,
                inTargets targets:               [ EnumAccessibleRecord ] )
                     -> [ EnumAccessibleFieldID ] {
        
        var fieldsWIP: [ EnumAccessibleFieldID ] = [ .faceValue ]
        
//        let fieldsToConsider = policy.fieldsToConsider()
        
        // We are trying to determine the set of fields to discriminate a candidate stamp
        // ... from all others in targets. So we need to determine the minimum set of fields
        // ... such that candidate matches none of the targets.
        // ... This set of fields thus discriminates candidate from among all the targets
        //
        // We start with one field and increase one field at a time until we either get a unique combination
        // ... of fields or run out of fields.
        //
        // If we run out of fields then we have two stamps that are from different sources but
        // ... given all the fields supplied cannot be discriminated.
        //
        // We enter this analysis with FaceValue already discriminated.
        
        var foundUniqueFieldSet = false

        var fieldsToTry: [ Bool ] = []
        
    fieldsCompareLoop: 
        for numFieldsBeingCompared in 1...fieldsToConsider.count {
            if foundUniqueFieldSet {
                break fieldsCompareLoop
            }
//            print("Num fields being compared \(numFieldsBeingCompared)")
            // Scan all combinations (provided by scan plans)
            var scanPlans = ScanPlanProvider(forNItems: numFieldsBeingCompared, inTotalItems: fieldsToConsider.count)
        
        scanPlanLoop: 
            for _ in 0...scanPlans.count-1 {

                if foundUniqueFieldSet {
                    break scanPlanLoop
                }
            
                // The plan is an array of Bools telling us which fields to try for a match
                // ... all fields need to result in true for there to be a match
                // ... If we DO get a match for any of the targets, we need to move on to the next plan
                // ... If we DON'T get a match for any of the targets we have found a discriminating
                // ... ... dombination for this candidate, by having found a combination of fields that
                // ... ... discriminate the candidate from the all the targets
                //
                // Each plan is all the valid combinations of n fields we must try
            
                fieldsToTry = scanPlans.getNextPlan()
                let b = _doesCandidateMatchNoTargets( candidate: candidate, targets: targets, tryingFields: fieldsToTry, usingFields: fieldsToConsider )
                if  b {
                    foundUniqueFieldSet = true
                    break scanPlanLoop // Break out of ScanPlan loop
                }
            
            } // End of ScanPlan loop
        
            // scanPlanLoop:
            if foundUniqueFieldSet {
                break fieldsCompareLoop // Break out of fields being compared increment loop
            }
        }
        
        // fieldsCompareLoop:
        if foundUniqueFieldSet {
            for i in 0...fieldsToTry.count-1 {
                if fieldsToTry[i] {
                    fieldsWIP.append( fieldsToConsider[i] )
                }
            }
        }
                         
//        print( fieldsWIP )
        return fieldsWIP
    }
    
    
    private func _doesCandidateMatchNoTargets(
                                candidate: EnumAccessibleRecord,
                                targets: [ EnumAccessibleRecord ],
                                tryingFields fieldsToTry: [ Bool ],
                                usingFields fieldsToCompare: [ EnumAccessibleFieldID ] ) -> Bool {
        
        // fieldCounts[i] is the count of the total number of times any field matched for target.
        // So if we are matching 3 fields then if fieldCounts[i]==3 then all fields matched for target i
                                    
        if targets.count == 0 {
            // This is inherently a match as there are no targets to match candidate against
            return false
        }
                                    
        for tgt in 0...targets.count-1 {
            var fieldsMatched: Int = 0
            for k in 0...fieldsToTry.count-1 {
                if fieldsToTry[ k ] {
                    
                    // Each element of fieldsToTry is telling us whether to compare the field
                    // ... of the same index. There is a 1:1 mapping between the arrays
                    // ... so we can use k as the index to both
                    
                    let temp1 = candidate.getFieldValueAsStringFromEnum(field: fieldsToCompare[k])
                    let temp2 = targets[ tgt ].getFieldValueAsStringFromEnum(field: fieldsToCompare[k])
                    
                    // Unset counts as a match because we cannot use this field to discriminate
                    
                    if temp1 == gUnset  || temp2 == gUnset || temp1 == temp2 {
                        fieldsMatched += 1
                    }
                }
            }
            
            if fieldsMatched == fieldsToTry.trueCount {
                
                // At least one target was the same as candidate so we failed to find a discriminating
                // ... combination of this number of fields
                
                return false
            }
        }
        return true
    }
}

