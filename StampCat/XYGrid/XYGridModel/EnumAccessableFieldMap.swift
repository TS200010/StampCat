//
//  EnumAccessibleFieldMap.swift
//  StampCat
//
//  Created by Anthony Stanners on 30/07/2023.
//

import Foundation

struct EnumAccessibleFieldMap {
    
    // MARK: --- Public
    
    // MARK: --- Conformance
    
    // MARK: --- Intenal Properties
    
    var map: [ [ Bool ] ] = [ [] ]
    
    var colHeadings: [ String ] = []
    
    var rowHeadings: [ String ] = []

    var rowCount: Int { get { map.count } }

    var columnCount: Int { get { map[0].count } }
    
    // MARK: --- Initialisers
    
    init( numberOfRows: Int, numberOfColumns: Int, rowHeadingsFrom: [ EnumAccessibleFieldID ], colHeadingsFrom: [ EnumAccessibleRecord ] ){
        
        map = Array( repeating: Array( repeating: false, count: numberOfColumns ), count: numberOfRows )
        for i in 0...numberOfColumns-1 {
            colHeadings.append(
                colHeadingsFrom[ i ].getFieldValueAsStringFromEnum( field: .faceValue )
                + " "
                + colHeadingsFrom[ i ].getFieldValueAsStringFromEnum( field: .colour )
                + " "
                + colHeadingsFrom[ i ].getCompactCodedRepresentation( form: .full )
            )
        }
        for i in 0...numberOfRows-1 {
            rowHeadings.append( rowHeadingsFrom[ i ].description )
        }
    }
    
    
    init( nRows: Int, nCols: Int ){
        
        map = Array( repeating: Array( repeating: false, count: nCols ), count: nRows )
        if ( nCols==0 || nRows==0 ){
            return
        }
        for _ in 0...nCols-1 {
            colHeadings.append("Empty")
        }
        for _ in 0...nRows-1 {
            rowHeadings.append("Empty")
        }
    }
    
    // MARK: --- Private properties
    
    // MARK: --- Private methods
    
    // FIXME: We are not using this method.
    private mutating func updateMap( from mapIn: EnumAccessibleFieldMap, atRow: Int, atCol: Int){
        
        assert( map.count >= mapIn.rowCount + atRow )
        assert( map[0].count >= mapIn.columnCount + atCol )
        for i in 0...mapIn.rowCount-1 {
            for j in 0...mapIn.columnCount-1 {
                map[i+atRow][j+atCol] = mapIn.map[i][j]
            }
        }
    }
    
    
    // FIXME: We are not using this method.
    private mutating func updateMap2( atCol: Int, fields: [ Bool ] ) {
        
        for i in 0...fields.count-1 {
            map[ i ][ atCol ] = fields [ i ]
        }
    }
    
    
    // FIXME: We are not using this method.
    private mutating func append( from: EnumAccessibleFieldMap ) -> Void {
        
        if from.map.count==0 {
            return
        }
        for i in 0...from.map.count-1 {
            map.append( from.map[i] )
        }
        for i in 0...from.colHeadings.count-1 {
            colHeadings.append( from.colHeadings[i] )
        }
        if rowHeadings.count == 0 {
            for i in 0...from.rowHeadings.count-1 {
                rowHeadings.append( from.rowHeadings[i] )
            }
        }
    }
}
