//
//  Compiler.swift
//
//  Created by Anthony Stanners on 29/08/2022.
//

import Foundation

protocol CompilerConstructable{
    func dump()->Void
}

class Compiler {
    public var  fileBeingCompiled:      String
//    public var  fileBeingCompiledURL:   URL?
    public var  grammerToUse:           Grammer
    public var  parser:                 Parser
    public var  lexer:                  Lexer
    public var  semAnalyser:            SemAnalyser
    private var stringToParse:          String = ""
    public var  semStack:               Stack<Token> = Stack<Token>()
    private var firstError:             Bool = true


    init( fileBeingCompiled: String, url: URL?, stringToParse: String, tokenListToUse: TokenListTraits, grammerToUse: Grammer, target: Grammer, semAnalyser: SemAnalyser ) {
        self.fileBeingCompiled      = fileBeingCompiled
//        self.fileBeingCompiledURL   = url
        self.grammerToUse           = grammerToUse
        self.stringToParse          = stringToParse
        self.lexer                  = Lexer  (stringToParse: stringToParse, tokenList: tokenListToUse)
        self.parser                 = Parser( grammerToUse: grammerToUse, lexer: lexer )
        self.semAnalyser            = semAnalyser
    }
    
    public func dumpGrammer()-> Void{
        grammerToUse.dump()
    }
      
    public func getResult()->CompilerConstructable?{
        return semAnalyser.getTargetAsConstructed()
    }
 
    public func compile( ) throws -> Void {
        compilerTrace( s:"COM: \(#function)" )
        try parser.parse( compiler: self )
    }
}
