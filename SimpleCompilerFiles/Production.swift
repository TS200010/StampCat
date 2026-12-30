//
//  Production.swift
//
//  Created by Anthony Stanners on 03/09/2022.
//

class Production {
    public var name: String
    private weak var myCompiler: Compiler?
    private weak var myGrammer: Grammer?
    private weak var myLexer:   Lexer?
    private weak var myParser:  Parser?
    private var mySemanticAnalyser: SemAnalyser?
    private var elementList: [ Token ]

    var firstElement: Token? { elementList.first }
    private static var errorWIP = false

    init( _ name: String, elements: Token...){
        self.name = "@"+name
        self.elementList = elements
    }
    
    init( _ name: String ){
        self.name = "@"+name
        self.elementList = []
    }
    
    public func dump() -> Void {
        print("\t", name)
        for e in elementList {
            print ( "\t\t", e.asString2() )
        }
    }

    public func insertElementAtStart( item: Token ){
        elementList.insert(item, at: 0 )
    }
    
    public func setPlumbing( compiler: Compiler ){
        parserTrace( s:"PRO: \(#function)" )
        myCompiler = compiler
        myGrammer  = compiler.grammerToUse
        myLexer    = compiler.lexer
        myParser   = compiler.parser
        mySemanticAnalyser = compiler.semAnalyser /*as? MetaGrammerSemantics*/
    }

    // parseElements
    // =============
    // Cycles through all the elements of the PRODUCTION.
    // In the case we are looking at, The PRODUCTION will start with a RULE (skipping any SEM_ACTIONS)
    // but this is not checked its just the way it is as we have examined the syntax tree for that case.
    //
    public func parseElements( ) throws -> Bool {
        
        parserTrace( s:"PRO: \(#function)" )
        
        var currToken = myLexer?.getCurrentToken()
        
        for t in elementList {
            currToken = myLexer?.getCurrentToken()
            if gParserTrace { print( "EXPECTING: \(String(describing: t)) EXAMINING: \(String(describing: currToken))", t==currToken) }
            
            switch t {
                
            case .terminalSymbol(_):
                if t==currToken {
                    myCompiler?.semStack.push( currToken! )
                    currToken = myLexer?.advanceToNextToken()
                    continue
                } else {
                    let s = "FATAL ERROR 02: \"" + t.asString2() + "\" expected \"\(currToken ?? .noToken)\" found\n"
                    StampCatApp.gGlobalAlert.publish( alert: s, type: .error)
                    // TODO: WIP ERROR RECOVERY
                    myCompiler?.semStack.push( currToken! )
//                    throw CompilerError.FatalError2( s )
                }
                
            case .ruleReference( let s ):
                var r: ProductionRule?
                try r = myGrammer!.getRuleNamed(string: s)
                var keepOnTrying: Bool = true
                while keepOnTrying {
                    do {
                        try r?.parseProductionRule()
                        keepOnTrying = false
                    } catch {
                        let s1 = "FATAL ERROR 04: \(error)\n" + "Production \(s) failed to parse at (\(currToken ?? .noToken))\n"
                        StampCatApp.gGlobalAlert.publish( alert: s1, type: .fatalError)
                        let t: Token?  = myLexer?.advanceToNextToken()
                        if t == .noToken {
                            keepOnTrying = false
 //                           throw CompilerError.FatalError4( s1 )
                        }
                    }
                }
//                do {


//                    try (myGrammer!.getRuleNamed(string: s))!.parseProductionRule()

//                } catch {
//                    if !Production.errorWIP{
//                        let s1 = #"\(error)\n"# + #"Production \#(s) failed to parse at \#(currToken ?? .noToken))"#
//                        myCompiler?.logError(errorToLog: s1)
//                        Production.errorWIP = true
//                        throw CompilerError.SyntaxError4( s1 )
//                    }
//                }

            case .semanticActionReference( let s ):
                // FIXME: check forced unwrapping OK
                do {
                    try mySemanticAnalyser!.semDispatch( name: s )
                    continue
                } catch {
                    let s: String = "\(error)\n" + "FATAL ERROR 07: semDispatch() failed\n"
                    StampCatApp.gGlobalAlert.publish( alert: s, type: .fatalError)
                    throw CompilerError.FatalError7( s )
                }
                
            case .noToken:
                let s: String = "FATAL ERROR 08: .noToken found unexpectedly"
                StampCatApp.gGlobalAlert.publish( alert: s, type: .fatalError)
                throw CompilerError.FatalError8( s )
            }
        }
        return true
    }
    
    public func doesProductionStartWithARuleReference( ) -> ( success:Bool, nextRuleRef:String ) {
        parserTrace( s:"PRO: \(#function) \(self)" )
        // TODO: Skip over Semantic Actions more elegantly here - we do not advance LEXER as we will process it later
        var i = 0
        switch elementList[0] {
        case .semanticActionReference(_):
            i = 1
            if elementList.count<=1 {
                return (false, "")
            }
        default:
            break
        }
        
        switch elementList[i] {
        case .ruleReference(let s):
            return (true, s)
        default:
            return (false, "")
        }
    }
    
    public func doesCurrentTokenStartMe( ) -> Bool {
        parserTrace( s:"PRO: \(#function) \(self)" )
        let t = myLexer!.getCurrentToken()
        var i = 0
        switch elementList[0] {
        case .semanticActionReference(_):
            i = 1
            if elementList.count<=1 {
                return false
            }
        default:
            break
        }
        if gParserTrace { print( "LOOKING FOR: \(t) AT: \( elementList[i])", t==elementList[i]) }
        if elementList[i] == t {
            myParser!.unwindingLookingForToken = false
            return true
        }
        return false
    }
}
    


