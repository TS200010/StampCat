//
//  StampRecordsColl+FeatureMap.swift
//  StampCat
//
//  Created by Anthony Stanners on 23/06/2023.
//

import Foundation


// Colour every Feature/Stamp "square" as follows
// RED: Need to know the value of this feature of this stamp to differentiate it from all the others
// GREEN: Do not need to know this feature of this stamp to differentiate it.

extension StampRecordsCollection{
    
    func createStampfieldMap(  ) -> EnumAccessibleFieldMap {
        
        if records.count==0 {
            return EnumAccessibleFieldMap(nRows: 0, nCols: 0)
        }
        
        let fieldsToMap: [ EnumAccessibleFieldID ] = EnumAccessibleFieldID.comprehensiveFieldsDepthMint
//        var recordsCopy: [ EnumAccessibleRecord ]
//        recordsCopy = records
        var mapWIP = EnumAccessibleFieldMap(numberOfRows: EnumAccessibleFieldID.comprehensiveFieldsDepthMint.count, numberOfColumns: records.count, rowHeadingsFrom: fieldsToMap, colHeadingsFrom: records )
        
        // Create from Discriminators
        for i in 0...records.count-1 {
            let record: StampRecord = records[i]
            // FIXME: Make parameter programatic here rather than hard coded.
//            var policy = DiscriminatorPolicy(type: .runFewestTests, depth: .minimalDepth)
            let discriminator = record.discriminator
            // FIXME: This forced unwrap needs be handled as we will DEFINATELY get nil values returned
            let fields = discriminator.fields
            // FIXME: Would otherwise craah if fields is empty... but this is not a good fix
            if fields.count == 0 {
                return EnumAccessibleFieldMap(nRows: 0, nCols: 0)
            }
            for k in 0...fields.count-1 {
                let j = _getPosition( from: fields[k], using: EnumAccessibleFieldID.comprehensiveFieldsDepthMint )
                mapWIP.map[j][i] = true
            }

       }

        return mapWIP
    }
    
    private func _createMap( input: [ EnumAccessibleRecord ], fieldsToCompare: [ EnumAccessibleFieldID ] ) -> EnumAccessibleFieldMap {
        
        let hmaWIP = EnumAccessibleFieldMap(numberOfRows: fieldsToCompare.count, numberOfColumns: input.count, rowHeadingsFrom: fieldsToCompare, colHeadingsFrom: input )
        
        // TODO: Create from Discriminators
        
        return hmaWIP
    }
                                                      
    private func _getPosition( from field: EnumAccessibleFieldID , using fields: [ EnumAccessibleFieldID ] ) -> Int {
        for i in 0...fields.count-1 {
            if field == fields[i] {
                return i
            }
        }
        return 0
    }
    
}
