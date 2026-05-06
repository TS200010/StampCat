//
//  Tokens.swift
//
//  Created by Anthony Stanners on 19/08/2022.
//

import Foundation

public enum Token : Equatable, CustomStringConvertible {
    
    case terminalSymbol (TerminalSymbol)
    case ruleReference (String)
    case semanticActionReference (String)
    case noToken

    public var description: String {
        
        get {
            return self.asString()
        }
    }
    
    
    public func asString()->String{
        
        switch self {
            case .terminalSymbol( let t):
                return  t.description
            case .ruleReference( let s ):
                return  s
            case .semanticActionReference( let s ):
                return  s
            case .noToken:
                return "No Token"
        }
    }
    
    
    // FIXME: This "2" nonesense is because .description value is actually used by the Parser
    // so we had to invent "2" versions to quickly print meaningful dumps of the objects.
    
    public var description2: String {
        
        get {
            return self.asString2()
        }
    }
    

    public func asString2()->String{
        
        switch self {
            case .terminalSymbol( let t):
                return  t.description2
            case .ruleReference( let s ):
                return  "RULE: " + s
            case .semanticActionReference( let s ):
                return  "SEMA: " + s
            case .noToken:
                return "No Token"
        }
    }
    
    
    public static func == (lhs: Token, rhs: Token) -> Bool {
        
        switch (lhs, rhs){
        case (let .terminalSymbol(t1), let .terminalSymbol(t2)):
            // For these Tokens, equality is considered to mean a Token of the same type. The associated
            //    value is not compared.
            if case .StringInSquareBrackets(_) = t1, case .StringInSquareBrackets(_) = t2 {
                return true
            }
            if case .StringInAngledBrackets(_) = t1, case .StringInAngledBrackets(_) = t2 {
                return true
            }
            if case .StringInCurlyBraces(_) = t1, case .StringInCurlyBraces(_) = t2 {
                return true
            }
            if case .AnyKeyword(_) = t1, case .AnyKeyword(_) = t2 {
                return true
            }
            if case .StringLiteral(_) = t1, case .StringLiteral(_) = t2 {
                return true
            }
            if case .Identifier(_) = t1, case .Identifier(_) = t2 {
                return true
            }
            if case .NumericLiteral(_) = t1, case .NumericLiteral(_) = t2 {
                return true
            }
            if case .Date(_) = t1, case .Date(_) = t2 {
                return true
            }
            if case .Amount(_) = t1, case .Amount(_) = t2 {
                return true
            }
            if case .Width(_) = t1, case .Width(_) = t2 {
                return true
            }
            
            // For all other cases, the associated value is compared too.
            return t1==t2
            
        case (.noToken, .noToken):
            return true

        default:
            return false
        }
    }
}


public enum TerminalSymbol : Equatable{
    
    case    Amount(String)
    case    AnyKeyword(String)
    case    Date(String)
    case    EndOfEntries
    case    EndOfGrammer
    case    EndOfProduction
    case    EndOfRule
    case    ExactKeyword(String)
    case    Identifier(String)
    case    InjectSymbols
    case    LineComment
    case    NumericLiteral(Int32)
    case    ProductionEquals
    case    Punctuation
    case    SingleNewLine
    case    StringInAngledBrackets(String)
    case    StringInCurlyBraces(String)
    case    StringInSquareBrackets(String)
    case    StringLiteral(String)
    case    Width(String)
}


extension TerminalSymbol : CustomStringConvertible {
    
    public var description2: String {
        switch self {
            case .Amount(let s):
                return "AMOUNT: " + s
            case .AnyKeyword(let s):
                return "ANY-KEYWORD: " + s
            case .Date(let s):
                return "DATE: " + s
            case .EndOfEntries:
                return "END-OF-ENTRIES"
            case .EndOfGrammer:
                return "END-OF-GRAMMER"
            case .EndOfProduction:
                return "END-OF-PRODUCTION"
            case .EndOfRule:
                return "END-OF-RULE"
            case .ExactKeyword(let s):
                return "EXACT-KEYWORD: " + s
            case .Identifier(let s):
                return "IDENTIFIER: " + s
            case .InjectSymbols:
                return "INJECT-SYMBOLS"
            case .LineComment:
                return "LINE-COMMENT"
            case .NumericLiteral(let i):
                return "NUMERIC-LITERAL: " + i.description
            case .ProductionEquals:
                return "::= SYMBOL"
            case .Punctuation:
                return "PUNCTUATION"
            case .SingleNewLine:
                return "SINGLE NEWLINE"
            case .StringInAngledBrackets(let s):
                return "SIAB: " + s
            case .StringInCurlyBraces(let s):
                return "SICB: " + s
            case .StringInSquareBrackets(let s):
                return "SISB: " + s
            case .StringLiteral(let s):
                return "STRING-LITERAL: " + s
            case .Width(let s):
                return "WIDTH: " + s
        }
    }
        
    
    public var description: String {
        
        switch self {
            case .Amount(let s):
                return s
            case .AnyKeyword(let s):
                return s
            case .Date(let s):
                return s
            case .EndOfEntries:
                return "END-OF-ENTRIES"
            case .EndOfGrammer:
                return "END-OF-GRAMMER"
            case .EndOfProduction:
                return "END-OF-PRODUCTION"
            case .EndOfRule:
                return "END-OF-RULE"
            case .ExactKeyword(let s):
                return s
            case .Identifier(let s):
                return s
            case .InjectSymbols:
                return "INJECT-SYMBOLS"
            case .LineComment:
                return "LINE-COMMENT"
            case .NumericLiteral(let i):
                return i.description
            case .ProductionEquals:
                return "::= SYMBOL"
            case .Punctuation:
                return "PUNCTUATION"
            case .SingleNewLine:
                return "SINGLE NEWLINE"
            case .StringInAngledBrackets(let s):
                return s
            case .StringInCurlyBraces(let s):
                return s
            case .StringInSquareBrackets(let s):
                return s
            case .StringLiteral(let s):
                return s
            case .Width(let s):
                return s
        }
    }
}


protocol TokenListTraits {
    
    var tokens: [(String, (String) -> Token? )] { get set }
}


struct MetaParserTokenList : TokenListTraits {
    
    var tokens: [(String, (String) -> Token? )] = [
        ("#",                               { _          in return .terminalSymbol(.LineComment) }),
        ("::=",                             { _          in return .terminalSymbol(.ProductionEquals) }),
        (":",                               { _          in return .terminalSymbol(.EndOfProduction) }),
        ("<[A-Z][A-Za-z\\-]*>",             { (s:String) in return .terminalSymbol(.StringInAngledBrackets(s)) }),
        ("\\{[A-Z][a-zA-Z\\-]*\\}",         { (s:String) in return .terminalSymbol(.StringInCurlyBraces(s)) }),
        ("\\[[A-Z][a-zA-Z\\-]*\\]",         { (s:String) in return .terminalSymbol(.StringInSquareBrackets(s)) }),
        ("END-OF-GRAMMER",                  { _          in return .terminalSymbol(.EndOfGrammer) }),
        ("END-OF-RULE",                     { _          in return .terminalSymbol(.EndOfRule) }),
        ("\\*INJECT-SYMBOLS\\*",            { _          in return .terminalSymbol(.InjectSymbols) }),
    ]
}


