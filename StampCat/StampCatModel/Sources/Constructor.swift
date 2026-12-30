//
//  Constructor.swift
//  StampCat
//
//  Created by Anthony Stanners on 05/01/2024.
//

import Foundation


class Constructor {

    // ItemsDataOpts refers to one rule per field. Each alternative of that
    // rule starts with an accepted spelling, including aliases.
    static let sourceFieldNames: Set<String> = {
        let constructor = Constructor()
        constructor.setSubjectMatterGrammer(input: "StampsGrammer", type: .resource)
        guard let grammar = constructor._subjectMatterGrammer as? Grammer,
              let options = grammar.getRule(name: "ItemsDataOpts") else { return [] }

        var fields = Set<String>()
        for case .ruleReference(let name) in options.productionStarts {
            guard let rule = grammar.getRule(name: name) else { continue }
            for case .terminalSymbol(.ExactKeyword(let field)) in rule.productionStarts {
                fields.insert(field)
            }
        }
        return fields
    }()

    
    // MARK: --- Static properties and methods
    
    // MARK: --- Public properties and methods
    
    // MARK: --- createSourceRecordsCollection(). Create a sources model from an input
    func construct( input: String, type: inputType, tokenListToUse: TokenListTraits, grammerToUse: Grammer, semAnalyserToUse: SemAnalyser ) throws -> CompilerConstructable {
        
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
        
        var result: CompilerConstructable?
        
        try result = _compile(
            input:             input,
            type:              type,
            tokenListToUse:    tokenListToUse,
            grammerToUse:      grammerToUse,
            semAnalyserToUse:  semAnalyserToUse )
        
        
        if ( result == nil ) {
            let error = StampCatError.aStampSourcesDBCouldNotBeCreated("\(input)")
            StampCatApp.gGlobalAlert.publish(alert: error.description, type: .fatalError )
            throw error
        }
        return result! // Should only get here if we HAVE created something
    }
    
    
    // MARK: --- Initialiser
    //    func initialseConstructorWithMetaGrammer( ) throws -> Void {
    //
    //        try _metaGrammer = _createMetaGrammer( tokenListToUse: TokenListTraits, grammerToUse: Grammer, semAnalyserToUse: SemAnalyser)
    //    }
    
    
    // MARK: --- Private Proiperties
    
    private var _subjectMatterGrammer: CompilerConstructable?
    
    private var _stringToParse: String = ""
    
    
    // MARK: --- Private Methods
    
    // MARK: --- initialseSubjectMatterGrammer()
    func setSubjectMatterGrammer( input: String,                     // eg "StampsGrammer"
                                  type: inputType ) {                // eg .resource
                        
        // MARK: --- We bootstrap the grammer creation process
        // First create the MetaParserGrammer from the HardCodedGrammer
        // This Grammer is created from a simple grammer that is hard coded.
        // Note that the Tokens recognised are extended in the compiled version versus
        // the hard-coded version to keep the hard coded grammer to an absolute minimum.
        // The hard-coded grammer will only compile the MetaParserGrammer
        
        // MARK: --- First Compile the MetaGrammer using hard coded grammer
        let hardCodedGrammer = Grammer.CreateHardCodedGrammer( )
        var metaParserGrammer: Grammer?
        do {
            try metaParserGrammer = _compile( input:             "MetaParserGrammer",
                                              type:              .resource,
                                              tokenListToUse:    MetaParserTokenList(),
                                              grammerToUse:      hardCodedGrammer,
                                              semAnalyserToUse:  MetaGrammerSemantics() ) as? Grammer
            
            //        metaParserGrammer!.dump()
            
            // Commented out code recompiles the MetaGrammer using the hardcoded grammer
            // This is a good test but not a necessary step
            //        g!.dump()
            //        try g = parseGrammer( input: "MetaParserGrammer",
            //                              type: .resource,
            //                              tokenListToUse: MetaParserTokenList(),
            //                              grammerToUse: g as! Grammer,
            //                              semAnalyserToUse:  MetaGrammerSemantics() )
            
            // MARK: --- Compile the SubjectMatterGrammer
            if let metaParserGrammer {
                try _subjectMatterGrammer = _compile( input:            input,             // SubjectMatterGrammer definition
                                                      type:             type,
                                                      tokenListToUse:   StampSourceGrammerTokenList(),
                                                      grammerToUse:     metaParserGrammer,
                                                      semAnalyserToUse: MetaGrammerSemantics() )!
            }
            
        } catch {
            
        }
//        print("+++++++++++++++++++++++++++++++++")
//        _subjectMatterGrammer?.dump()
    }
    
    func constructSomething( input: String, type: inputType, tokenListToUse: TokenListTraits, semAnalyserToUse: SemAnalyser ) -> CompilerConstructable? {
        
        var result: CompilerConstructable?
        do {
            try result = _compile(input: input,
                                  type: type,
                                  tokenListToUse: tokenListToUse,
                                  grammerToUse: _subjectMatterGrammer as! Grammer,
                                  semAnalyserToUse: semAnalyserToUse)
        } catch {
            let error = "Compiler Fatal Error"
            StampCatApp.gGlobalAlert.publish(alert: "\(error)", type: .fatalError )
        }
        
        return result
    }
    
    // MARK: --- _compile()
    private func _compile( input: String, type: inputType, tokenListToUse: TokenListTraits, grammerToUse: Grammer, semAnalyserToUse: SemAnalyser ) throws -> CompilerConstructable? {
        
        var inputName: String
        
        switch type{
            case .string:
                inputName = "Text in Test Mode" // This is empty as is only used in Test Mode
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
        var result: CompilerConstructable? = compiler.getResult()
            //        if gDumpCompilerOutput { r!.dump() }
        if result != nil {
            result!.name = inputName
        }
        return result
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




