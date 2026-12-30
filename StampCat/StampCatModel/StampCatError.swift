//
//  StampCatError.swift
//  StampCat
//
//  Created by Anthony Stanners on 29/09/2023.
//

import Foundation

enum StampCatError : Error {
    case aStampSourcesDBCouldNotBeCreated( String )
    case attemptedToCreateStampsFromNoSourceRecords
    case cannotGetURLForResource
    case cannotReadResource( String )
    case couldNotInitialiseStampCatModel( String )
    case directoryWhereFileExpected( String )
    case errorAttemptingToCreateStampSourcesList
    case errorAttemptingToInitiateStampSourcesCreation
    case invalidURL( String )
    case invalidDate( String )
    case invalidID( String )
    case noHeadersDefined
    case invalidDirectiveBlock(String, row: Int, reason: String)
    case unknownImportDirective(String, row: Int)
    case invalidCSVHeaders([String])
    case unavailableCSVGrammar
    case noSourceIDDefined
    case missingSourceIDColumn(String)
    case noContentsDefined
    
    var description: String { get {
        switch self {
            
        case .aStampSourcesDBCouldNotBeCreated( let s ):
            return "A Stamp Sources DataBase could not be created. (\(s))\n"
            
        case .attemptedToCreateStampsFromNoSourceRecords:
            return "Attempted to create Stamps from no Source Records.\n"
            
        case .cannotGetURLForResource:
            return "Cannot get URL for Resource.\n"
            
        case .cannotReadResource( let s ):
            return "Cannot read Resource: (\(s)).\n"
            
        case .couldNotInitialiseStampCatModel( let s ):
            return "Could not initialise Stamp Catalog model: (\(s)).\n"
            
        case .directoryWhereFileExpected( let s ):
            return "Directory where file was expected: (\(s)).\n"
            
        case .errorAttemptingToInitiateStampSourcesCreation:
            return "Error attempting to initiate Stamp Sources creation.\n"
            
        case .errorAttemptingToCreateStampSourcesList:
            return "Error attempting to create Stamp Sources List.\n"
            
        case .invalidURL( let s ):
            return "Invalid URL: (\(s)).\n"
            
        case .invalidDate( let s ):
            return "Invalid Date: (\(s)).\n"
            
        case .invalidID( let s ):
            return "Stamp/Source IDs cannot contain a '.'. (\(s)).\n "
            
        case .noHeadersDefined:
            return "Error: No headers have been defined."

        case .invalidDirectiveBlock(let directive, let row, let reason):
            return "Row \(row) - Invalid \(directive) block. \(reason) Import stopped."

        case .unknownImportDirective(let directive, let row):
            return "Row \(row) - Unknown import directive '\(directive)'. Import stopped."

        case .invalidCSVHeaders(let problems):
            return "Invalid CSV *HEADERS:\n" + problems.joined(separator: "\n")

        case .unavailableCSVGrammar:
            return "Cannot validate CSV headers because the stamp grammar could not be loaded."

        case .noSourceIDDefined:
            return "Error: Missing or empty *SOURCEID directive."

        case .missingSourceIDColumn(let column):
            return "Error: Column '\(column)' specified by *SOURCEID was not found in *HEADERS."

        case .noContentsDefined:
            return "Error: No *CONTENTS preprocessor directive."
            
        }
        
    }}
}
