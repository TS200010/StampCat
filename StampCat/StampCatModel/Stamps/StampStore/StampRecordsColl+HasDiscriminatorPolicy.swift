//
//  StampRecordsColl+Discrimination.swift
//  StampCat
//
//  Created by Anthony Stanners on 16/12/2023.
//

import Foundation

// MARK: --- HasDiscriminatorPolicy Conformance (Required functions)

extension StampRecordsCollection {
    
    func getDiscriminatorAsString( row: Int ) -> String {
        
        var strWIP = ""
        if records.indices.contains( row ) {
            strWIP =  records[ row ].discriminator.description
        }
        return strWIP
    }

    func discriminateStamps( ) -> Void {
        
        if discriminatorPolicy == nil {
            return
        }
        
        if discriminatorPolicy!.type == .unset {
            return
        }
        
        // MARK: --- Remove Duplicates and set Aliases
        //        var seen: Set< String > = []
        //        var result: [ StampRecord ] = []
        //        for element in records {
        //            if seen.insert( element.getAllFieldValuesForEquatable() ).inserted {
        //                result.append(element)
        //            } else {
        //                for i in 0...result.count-1 {
        //                    if element == result[ i ] {
        //                        result[ i ].aliases.append(stamp: element.recordKey)
        //                    }
        //                }
        //            }
        //        }
        //        records = result
        
        // MARK: --- Determine the Discriminators
        let fvList = getFaceValuesList()
        if ( fvList.isEmpty ) {
            return
        }
        
        for v in fvList {
            let recs = getRecordsForFaceValue( faceValue: v )
            for i in 0...recs.count-1 {
                // Create targets for this candidate
                var targets: [ EnumAccessibleRecord ] = []
                // Can we not do this without having to use an index?
                for j in 0...recs.count-1 {
                    if j != i {
                        targets.append( recs[ j ] )
                    }
                }
                var d = Discriminator()
                d.determineDiscriminatorFIelds( usingPolicy: discriminatorPolicy!, usingFields: selectorPolicy!.fieldsToConsider(), forCandidate: recs[ i ], inTargets: targets )
                for (index, item) in records.enumerated() {
                    if item.recordKey == recs[ i ].recordKey {
                        records[ index ].discriminator = d
                    }
                }
            }
        }
        
        
        //        // MARK: --- Identify Indiscriminatable Stamps given the fields
        //        for i in 0...records.count-2 {
        //            for j in i+1...records.count-1 {
        //                if records[i].discriminator.fields == records[j].discriminator.fields {
        //                    if StampRecord.selectedCompare(lhs: records[i], rhs: records[j], fields: records[i].discriminator.fields ) {
        //                            records[ i ].aliases.append( stamp: records[ j ].recordKey )
        //                            records[ j ].tag = true
        //                            print ( "Record \(i) equal to record \(j)")
        //
        //                    }
        //                }
        //            }
        //        }
        //
        //        // MARK: --- Remove Duplicates
        //        records = records.filter( ) { $0.tag == false }
        
        stampsHaveBeenDiscriminated = true
    }
    
}

