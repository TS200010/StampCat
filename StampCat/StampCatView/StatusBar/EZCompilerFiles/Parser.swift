//
//  Parser.swift
//
//  Created by Anthony Stanners on 26/08/2022.
//

class Parser{
    
    public let grammerInUse: Grammer
    private var myLexer: Lexer
    
    init(  grammerToUse: Grammer, lexer: Lexer ){
        
        self.grammerInUse = grammerToUse
        self.myLexer = lexer
    }
    
    public func parse( compiler: Compiler ) throws -> Void {

        parserTrace( s:"PAR: \(#function)" )
        myLexer.advanceToNextToken()
        if let root = grammerInUse.getRoot() {
            try root.parseProductionRule( )
        } else {
            let s: String = "FATAL ERROR 06: Root Rule has no productions\n"
            StampCatApp.gGlobalAlert.publish( alert: s, type: .fatalError)
            throw CompilerError.FatalError6( s )
        }
    }
}


