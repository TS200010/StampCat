//
//  EZCompiler.swift
//  StampCatTests
//
//  Created by Anthony Stanners on 02/01/2024.
//

import XCTest

final class EZCompiler: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }


    func testEZCompiler()->Void {
        do {
                // First set of tests are True if both are keywords
            var t1:Token = .terminalSymbol(TerminalSymbol.AnyKeyword(""))
            var t2:Token = .terminalSymbol(TerminalSymbol.AnyKeyword(""))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.AnyKeyword(""))
            t2 = .terminalSymbol(TerminalSymbol.AnyKeyword("ABC"))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.AnyKeyword("ABC"))
            t2 = .terminalSymbol(TerminalSymbol.AnyKeyword(""))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.AnyKeyword("ABC"))
            t2 = .terminalSymbol(TerminalSymbol.AnyKeyword("ABC"))
            XCTAssert(t1 == t2)
            
                // Deep compare
            t1 = .terminalSymbol(TerminalSymbol.ExactKeyword(""))
            t2 = .terminalSymbol(TerminalSymbol.ExactKeyword(""))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.ExactKeyword(""))
            t2 = .terminalSymbol(TerminalSymbol.ExactKeyword("ABC"))
            XCTAssert(t1 != t2)
            
            t1 = .terminalSymbol(TerminalSymbol.ExactKeyword("ABC"))
            t2 = .terminalSymbol(TerminalSymbol.ExactKeyword(""))
            XCTAssert(t1 != t2)
            
            t1 = .terminalSymbol(TerminalSymbol.ExactKeyword("ABC"))
            t2 = .terminalSymbol(TerminalSymbol.ExactKeyword("ABC"))
            XCTAssert(t1 == t2)
            
            
        }
        
        do {
                // First set of tests are True if both are Numbers
            var t1:Token = .terminalSymbol(TerminalSymbol.NumericLiteral(0))
            var t2:Token = .terminalSymbol(TerminalSymbol.NumericLiteral(0))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.NumericLiteral(0))
            t2 = .terminalSymbol(TerminalSymbol.NumericLiteral(999))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.NumericLiteral(999))
            t2 = .terminalSymbol(TerminalSymbol.NumericLiteral(0))
            XCTAssert(t1 == t2)
            
            t1 = .terminalSymbol(TerminalSymbol.NumericLiteral(999))
            t2 = .terminalSymbol(TerminalSymbol.NumericLiteral(999))
            XCTAssert(t1 == t2)
            
        }
        
        do {
            let s1 = """
# Comment
::= : <A> {C} [D]
END-OF-GRAMMER
END-OF-RULE


"""
            let tl = MetaParserTokenList()
            let l = Lexer(stringToParse: s1, tokenList: tl )
            var tok1, tok2: Token
            tok1 = .noToken
            tok2 = l.getCurrentToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ProductionEquals )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .EndOfProduction )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .StringInAngledBrackets("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .StringInCurlyBraces("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .StringInSquareBrackets("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .EndOfGrammer )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .EndOfRule )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            

        }
        
        
        
        // MARK: StampSourceCompilerTokenList Tokens Test
        // Note that the CURLY and STRAIGHT quotes are both tested
        do {
            var s1 = """
# Comment
::= : 
END-OF-ENTRIES
"String" “CurlyQuoteString”
2mm 4.5mm
1992-12-09 1899-1-1 1977-1-97
ABC
PERF12x24E P12x24E
identifier1 idenTIFier2
EXACTKEYWD EXACT0KEYWD E0XACTKEYWD EXACT-KEYWD EXACT---KEYWD
£1/0/-
1 1/2p
1/2d
1/2p
1/6
12d
12p
9875
"""


            var tok1, tok2: Token
            var tl = StampSourceCompilerTokenList()
            var l = Lexer(stringToParse: s1, tokenList: tl )
            
            // MARK: Line Comment
            // MARK: Production Equals
            tok1 = .noToken
            tok2 = l.getCurrentToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ProductionEquals )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            // MARK: EndOfProduction
            tok1 = .terminalSymbol( .EndOfProduction )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            // MARK: EndOfEntries
            tok1 = .terminalSymbol( .EndOfEntries )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .StringLiteral("") )
            tok2 = l.advanceToNextToken()
//            print (tok1, tok2, tok1==tok2 )
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .StringLiteral("CurlyQuoteString") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Width("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Width("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Date("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )

            tok1 = .terminalSymbol( .Date("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )

            tok1 = .terminalSymbol( .Date("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
        
            tok1 = .terminalSymbol( .ExactKeyword( "ABC") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "NOT") )
//            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 != tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "PERF12x24E") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "P12x24E") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            

            tok1 = .terminalSymbol( .Identifier("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Identifier("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "EXACTKEYWD") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "EXACT0KEYWD") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "E0XACTKEYWD") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "EXACT-KEYWD") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .ExactKeyword( "EXACT---KEYWD") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .Amount("") )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
            
            tok1 = .terminalSymbol( .NumericLiteral(1) )
            tok2 = l.advanceToNextToken()
            XCTAssert( tok1 == tok2 )
        }
    }
    
    func testFullCompile() -> Void {
        
        var c = Constructor()
        c.setSubjectMatterGrammer(input: "MetaParserGrammer", type: .resource )
        
        // MARK: Test Constructor works
        var testGrammerDef1 = 
"""
[SimpleGrammer] [SimpleRoot]
<SimpleRoot>    ::= ABCDE {SemDumpSemStack} :
                END-OF-RULE
END-OF-GRAMMER
"""
        var c1 = Constructor()
        c1.setSubjectMatterGrammer(input: testGrammerDef1, type: .string)
        

        var testGrammerDef2 = 
"""
StringLiteral
"""
        var r = c1.constructSomething(input: testGrammerDef2, type: .string, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: TestSemAnalyser())
        
            // MARK: Test string Token
        testGrammerDef1 = 
"""
[SimpleGrammer] [SimpleRoot]
<SimpleRoot>    ::= "ABCDE" {SemDumpSemStack} :
                END-OF-RULE
END-OF-GRAMMER
"""
        c1 = Constructor()
        c1.setSubjectMatterGrammer(input: testGrammerDef1, type: .string)
        
        testGrammerDef2 = 
"""
"string test"
"""
        r = c1.constructSomething(input: testGrammerDef2, type: .string, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: TestSemAnalyser())
        
        testGrammerDef2 =
"""
"String test"
"""
        r = c1.constructSomething(input: testGrammerDef2, type: .string, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: TestSemAnalyser())
        
        testGrammerDef1 =
"""
[SimpleGrammer] [SimpleRoot]
<SimpleRoot>    ::= "abcde" {SemDumpSemStack} {SemStringTest} :
                END-OF-RULE
END-OF-GRAMMER
"""
        c1 = Constructor()
        c1.setSubjectMatterGrammer(input: testGrammerDef1, type: .string)
        
        testGrammerDef2 =
"""
"string test"
"""
        r = c1.constructSomething(input: testGrammerDef2, type: .string, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: TestSemAnalyser())
        
        testGrammerDef2 =
"""
“String with different quotes” 
"""
        r = c1.constructSomething(input: testGrammerDef2, type: .string, tokenListToUse: StampSourceCompilerTokenList(), semAnalyserToUse: TestSemAnalyser())
        
        
        
    }
}


class TestSemAnalyser: SemAnalyser {
    
    var myCompiler: Compiler?
    
    var semActions: [String : () throws -> Void] = [:]
    
    func setCompiler( compiler: Compiler ) {
        self.myCompiler = compiler
    }
    
    func getTargetAsConstructed() -> CompilerConstructable? {
        return gWIP
    }
    

    var pWIP: Production?
    var rWIP: ProductionRule?
    var gWIP = Grammer()
    
    init( /*compiler: Compiler*/ ){
        self.myCompiler = nil
        semActions["SemDumpSemStack"]        = { ()->() in self.semDumpSemStack( ) }
        semActions["SemStringTest"]          = { ()->() in self.semStringTest( ) }
    }
    
    func semDumpSemStack()->Void {
        myCompiler?.semStack.dump()
    }
        
    func semStringTest()->Void {
        let t = myCompiler?.semStack.peek()
        assert( t! == .terminalSymbol(.StringLiteral("")) )
    }
    
}
