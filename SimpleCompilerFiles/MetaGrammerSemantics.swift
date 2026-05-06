//
//  MetaGrammerSemantics.swift
//
//  Created by Anthony Stanners on 19/08/2022.
//

import Foundation

// This Semantic Analyser is for doing the semantics for MetaGrammers
class MetaGrammerSemantics : SemAnalyser {
    
    func setCompiler( compiler: Compiler ) {
        self.myCompiler = compiler
    }
    
    func getTargetAsConstructed() -> CompilerConstructable? {
        return gWIP
    }
    
    var myCompiler: Compiler?
    var semActions: [String: ( )throws ->Void ] = [:]
    var pWIP: Production?
    var rWIP: ProductionRule?
    var gWIP = Grammer()
    
    init( /*compiler: Compiler*/ ){
        self.myCompiler = nil
        semActions["SemGrammerStart"]        = { ()->() in self.semGrammerStart( ) }
        semActions["SemGrammerEnd"]          = { ()->() in self.semGrammerEnd( ) }
        semActions["SemRuleStart"]           = { ()->() in self.semRuleStart( ) }
        semActions["SemRuleEnd"]             = { ()->() in self.semRuleEnd( ) }
        semActions["SemProductionListStart"] = { ()->() in self.semProductionListStart( ) }
        semActions["SemProductionListEnd"]   = { ()->() in self.semProductionListEnd( ) }
        semActions["SemProductionStart"]     = { ()->() in self.semProductionStart( ) }
        semActions["SemProductionEnd"]       = { ()->() in self.semProductionEnd( ) }
    }
    
//    func getXXXAsConstucted()->CompilerConstructable?{
//        return gWIP
//    }

    func semGrammerStart(  )->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        var root = ""
//        if case .terminalSymbol(.StringInSquareBrackets(let s)) = myCompiler!.popSem() {
        if case .terminalSymbol(.StringInSquareBrackets(let s)) = myCompiler!.semStack.pop() {
                root = s
        }
        
        var name = ""
//        if case .terminalSymbol(.StringInSquareBrackets(let s)) = myCompiler!.popSem() {
        if case .terminalSymbol(.StringInSquareBrackets(let s)) = myCompiler!.semStack.pop() {
               name = s
        }
        
        gWIP = Grammer(name, rootRuleName: root )
    }
    
    func semGrammerEnd()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        // Just pop END-OF-GRAMMER
//        myCompiler!.popSem()
        myCompiler!.semStack.pop()
    }
    
    func semRuleStart()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        var name = ""
//        if case .terminalSymbol(.StringInAngledBrackets(let s)) = myCompiler!.popSem() {
        if case .terminalSymbol(.StringInAngledBrackets(let s)) = myCompiler!.semStack.pop() {
               name = s
        }
        rWIP = ProductionRule( name )
    }
    
    func semRuleEnd()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        // Pop EndOfRule
//        myCompiler!.popSem()
        myCompiler!.semStack.pop()
        gWIP.addRule( &rWIP! )
        rWIP = nil
    }
    
    func semProductionListStart()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        // There will just be ::= on the stack, all we need to do is pop it
//        myCompiler!.popSem()
        myCompiler!.semStack.pop()
    }
    
    func semProductionListEnd()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
    }
    
    func semProductionStart()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        pWIP = Production( rWIP!.name )
    }
    
    func semProductionEnd()->Void {
        semanticsTrace( s:"SEM:------------------------ \(#function)" )
        // We pop here first to remove the COLON we do not need
//        myCompiler!.popSem()
        myCompiler!.semStack.pop()
//        while myCompiler!.peekSem() != nil {
        while myCompiler!.semStack.peek() != nil {
//            let tIn: Token = myCompiler!.popSem()!
            let tIn: Token = myCompiler!.semStack.pop()!
            var tOut: Token = tIn
                
            // The MetaGrammer setup is rather fragile as we are manually plugging the symbols
            // needed to parse a MetaGrammer. So which is better... manually coding the
            // the MetaGrammer syntax (which takes many attempts to get right) or going through
            // these machinations to allow the flexibility of changing the MetaGrammerSyntax...!
            
            // MetaParserGrammer requires special symbols that are hard to create in the input string
            //  .. this will insert them into the output grammer
            // MetaParserGrammer also requires some Token edits...
            
            switch   tIn {
            case Token.terminalSymbol(TerminalSymbol.InjectSymbols):

                var t = Token.terminalSymbol(.EndOfRule)
                var p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
                t = Token.terminalSymbol(.EndOfProduction)
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.ProductionEquals)
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.StringInAngledBrackets("SinAB"))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
                t = Token.terminalSymbol(.StringInSquareBrackets("SinAB"))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
                t = Token.terminalSymbol(.StringInCurlyBraces("SinCB"))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.EndOfGrammer)
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.EndOfEntries)
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.Identifier(""))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.AnyKeyword(""))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.StringLiteral(""))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
                t = Token.terminalSymbol(.NumericLiteral(0))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
                t = Token.terminalSymbol(.Date(""))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)

                t = Token.terminalSymbol(.Amount(""))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
                t = Token.terminalSymbol(.Width(""))
                p = Production( rWIP!.name )
                p.insertElementAtStart(item: t)
                rWIP?.addProduction(production: p)
                
            case .terminalSymbol(.StringInAngledBrackets(let s)):
                // Convert anything in <> to RULE-REFERENCES
                // FIXME: Fix this GLORIOUS HACK!
                // What this does is prevent conversion to a RuleReference the one and only time when "SIAB" needs
                //   to stay as an "SIAB". See also MetaParserGrammer.
                if s != "DoNotChangeThisStringOrParserWillBreak" {
                    tOut = Token.ruleReference( s )
                }
                
            case .terminalSymbol(.StringInCurlyBraces(let s)):
                // Convert anything in {} to SEMANTIC-ACTIONS
                tOut = Token.semanticActionReference( s )
                
            case .terminalSymbol(.AnyKeyword(let s)):
                // We accept AnyKeyword, but the resulting Grammer has to do an exact match
                tOut = Token.terminalSymbol(.ExactKeyword( s ))
                
            default:
                // Just use tIn as tOut (already so assigned at the start of this function)
                break
            }
            pWIP?.insertElementAtStart(item: tOut)
        }
        
        rWIP?.addProduction(production: pWIP!)
        pWIP = nil
    }
}
