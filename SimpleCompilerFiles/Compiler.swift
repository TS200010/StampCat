//
//  Compiler.swift
//
//  Created by Anthony Stanners on 29/08/2022.
//

import Foundation

protocol CompilerConstructable {
    
    var name: String { get set }
    
    func dump()->Void
}

class Compiler {
    
    public var  fileBeingCompiled:      String
    public var  grammerToUse:           Grammer
    public var  parser:                 Parser
    public var  lexer:                  Lexer
    public var  semAnalyser:            SemAnalyser
    public var  semStack:               TokenStack = TokenStack()
    
    private var _firstError:            Bool = true
    private var _stringToParse:         String = ""

    init( fileBeingCompiledName: String, url: URL?, stringToParse: String, tokenListToUse: TokenListTraits, grammerToUse: Grammer, semAnalyser: SemAnalyser ) {
        
        self.fileBeingCompiled      = fileBeingCompiledName
        self.grammerToUse           = grammerToUse
        self._stringToParse         = stringToParse
        self.lexer                  = Lexer( stringToParse: stringToParse, tokenList: tokenListToUse)
        self.parser                 = Parser( grammerToUse: grammerToUse, lexer: lexer )
        self.semAnalyser            = semAnalyser
    }
      
    public func getResult() -> CompilerConstructable? {
        
        let result = semAnalyser.getTargetAsConstructed()
        if gDumpCompilerOutput { if let result { result.dump() } }
        return result
    }
 
    public func compile( ) throws -> Void {
        
        compilerTrace( s:"COM: \(#function)" )
        try parser.parse( compiler: self )
    }
}
