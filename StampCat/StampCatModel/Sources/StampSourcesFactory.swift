//
//  StampSourcesFactory.swift
//  StampCat
//
//  Created by Anthony Stanners on 31/05/2023.
//

import Foundation

// MARK: --- inputType enum
enum inputType {
    
    case string         // A string containing the sources definition
    case resource       // The name of a resource in the app bundle containing the sources definition
    case url            // The URL of a file or directory containing the sources file(s) definition(s)
}


class StampSourcesFactory {
    
    // MARK: --- Static properties and methods
    
    // MARK: --- Public properties and methods

    // MARK: --- createSourceRecordsCollection(). Create a sources model from an input
    func createSourceRecordsCollection( input: String, type: inputType ) throws -> SourceRecordsCollection {
        
        if type == .url {
            guard let url = URL( string: input ) else {
                let error = StampCatError.invalidURL("\(input)")
                StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
                throw error
            }
            guard url.fileExistsAtPath else {
                let error = StampCatError.directoryWhereFileExpected("\(input)")
                StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
                throw error
            }
        }
            
        var sourceRecordsCollection: SourceRecordsCollection?
        
        try sourceRecordsCollection = _compile(
                         input:             input,
                         type:              type,
                         tokenListToUse:    StampSourceCompilerTokenList(),
                         grammerToUse:      _stampGrammer as! Grammer,
                         semAnalyserToUse:  StampSourceCompilerSemantics( ) ) as? SourceRecordsCollection
        
        
            if ( sourceRecordsCollection == nil ) {
                let error = StampCatError.aStampSourcesDBCouldNotBeCreated("\(input)")
                StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
                throw error
            }
        return sourceRecordsCollection! // Should only get here if we HAVE created something
    }
    
    
    // MARK: --- Initialiser
    func initStampSourcesFactory() throws -> Void {
    
        try _stampGrammer = _createStampGrammer()
    }
    
        
    // MARK: --- Private Proiperties
    
    private var _stampGrammer: CompilerConstructable?
    
    private var _stringToParse: String = ""
    

    // MARK: --- Private Methods
    
    // MARK: --- _createStampGrammer()
    private func _createStampGrammer() throws -> CompilerConstructable? {
        
        // We need to bootstrap the grammer creation process
        // First reate the META-PARSER-GRAMMER
        // It is CORRECT that we parse the Grammer ITSELF with the MetaParserTokenList
        // ... think about it!
        
        // MARK: --- First Compile the MetaGrammer using hard coded grammer
        let hardCodedGrammer: CompilerConstructable = Grammer.CreateHardCodedGrammer( )
        
        var metaParserGrammer: CompilerConstructable?
        try metaParserGrammer = _compile( input:             "MetaParserGrammer",
                                          type:              .resource,
                                          tokenListToUse:    MetaParserTokenList(),
                                          grammerToUse:      hardCodedGrammer as! Grammer,
                                          semAnalyserToUse:  MetaGrammerSemantics() )
        
//        metaParserGrammer!.dump()
        
// Commented out code recompiles the MetaGrammer using the hardcoded grammer
// This is a good test but not a necessary step
//        g!.dump()
//        try g = parseGrammer( input: "MetaParserGrammer",
//                              type: .resource,
//                              tokenListToUse: MetaParserTokenList(),
//                              grammerToUse: g as! Grammer,
//                              semAnalyserToUse:  MetaGrammerSemantics() )
        
        // MARK: --- Compile the StampDB Grammer - StampsGrammer
        var stampsGrammer: CompilerConstructable?
        try stampsGrammer = _compile( input:            "StampsGrammer",
                                      type:             .resource,
                                      tokenListToUse:   StampSourceGrammerTokenList(),
                                      grammerToUse:     metaParserGrammer as! Grammer,
                                      semAnalyserToUse: MetaGrammerSemantics() )
        return stampsGrammer
    }
    
    // MARK: --- _compile()
    private func _compile( input: String, type: inputType, tokenListToUse: TokenListTraits, grammerToUse: Grammer, semAnalyserToUse: SemAnalyser ) throws -> CompilerConstructable? {
        
        var inputName: String
        
        switch type{
        case .string:
            inputName = "" // This is empty as is only used in Test Mode
            _stringToParse = input
            
        case .resource:
            inputName = input
            try _stringToParse = _getStringToParse( from: input, type: type )
            
        case .url:
            let url = URL( string: input )
            inputName = url!.lastPathComponent
            try _stringToParse = _getStringToParse( from: input, type: type )
        }
        
        guard _stringToParse != "" else {
            let error = "Input is empty: \(inputName)"
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .information )
            return nil
        }
        
        let compiler = Compiler( fileBeingCompiledName: inputName,
                                 url:               URL( string:"\\NoURL" ),
                                 stringToParse:     _stringToParse,
                                 tokenListToUse:    tokenListToUse,
                                 grammerToUse:      grammerToUse,
                                 semAnalyser:       semAnalyserToUse )
        semAnalyserToUse.setCompiler( compiler: compiler )
        grammerToUse.setPlumbing( from: compiler )
        try compiler.compile()
        let r: CompilerConstructable? = compiler.getResult()
//        if gDumpCompilerOutput { r!.dump() }
        return r
    }
    
    // MARK: --- _getStringToParse()
    private func _getStringToParse( from: String, type: inputType ) throws -> String {
        
        compilerTrace( s:"COM: \(#function) \(from)" )
        
        var sWIP: String = ""
        var fileURL: URL?
        
        switch type {
        case .string:
            assert( false )
        case .resource:
            fileURL = Bundle.main.url( forResource: from, withExtension: ".txt" )
        case .url:
            fileURL = URL( string: from )
        }
        
        guard fileURL != nil else {
            let error = StampCatError.cannotGetURLForResource
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
            throw error
        }
        
        do {
            try sWIP = String( contentsOf: fileURL!, encoding: .utf8 )
        } catch {
            let error = StampCatError.cannotReadResource( "\(from)" )
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError)
            throw error
        }

        return sWIP
    }
}



