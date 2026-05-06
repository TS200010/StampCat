//
//  Tokens.swift
//
//  Created by Anthony Stanners on 19/08/2022.
//

import Foundation

public enum Token : Equatable, CustomStringConvertible {
    
    public var description: String {
        get {
            return asString()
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
    
    case terminalSymbol (TerminalSymbol)
    case ruleReference (String)
    case semanticActionReference (String)
    case noToken
    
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
            return  s
        case .Identifier(let s):
            return  s
        case .InjectSymbols:
            return  "INJECT-SYMBOLS"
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

struct GrammerTokenList : TokenListTraits {
    var tokens: [(String, (String) -> Token? )] = [
        ("#",                               { _          in return .terminalSymbol(.LineComment) }),
        ("::=",                             { _          in return .terminalSymbol(.ProductionEquals) }),
        (":",                               { _          in return .terminalSymbol(.EndOfProduction) }),
        ("\"([^\"]+)\"",                    { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
        ("“([^”]+)”",                       { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
        ("\\u201C([^\"]+)\\u201D",          { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
        ("<[A-Z][A-Za-z\\-]*>",             { (s:String) in return .terminalSymbol(.StringInAngledBrackets(s)) }),
        ("\\{[A-Z][a-zA-Z\\-]*\\}",         { (s:String) in return .terminalSymbol(.StringInCurlyBraces(s)) }),
        ("\\[[A-Z][a-zA-Z\\-]*\\]",         { (s:String) in return .terminalSymbol(.StringInSquareBrackets(s)) }),
        ("END-OF-ENTRIES",                  { _          in return .terminalSymbol(.EndOfEntries) }),
        ("END-OF-GRAMMER",                  { _          in return .terminalSymbol(.EndOfGrammer) }),
        ("END-OF-RULE",                     { _          in return .terminalSymbol(.EndOfRule) }),
        ("\\*INJECT-SYMBOLS\\*",            { _          in return .terminalSymbol(.InjectSymbols) }),
//        ("PERF[0-9]{2}[A-Z-a-z][0-9]{2}E*",      { (s:String) in return .terminalSymbol(.AnyKeyword(s)) } ), // For Perfs
//        ("P[0-9]{2}[Xx][0-9]{2}E*",         { (s:String) in return .terminalSymbol(.AnyKeyword(s)) } ), // For Perfs
        ("PERF[0-9]{2}x([0-9]){2}E*",       { (s:String) in return .terminalSymbol(.AnyKeyword(s)) } ), // For Perfs
        ("P[0-9]{2}x([0-9]){2}E*",          { (s:String) in return .terminalSymbol(.AnyKeyword(s)) } ), // For Perfs
        ("[A-Z][A-Za-z][0-9]{2}x[0-9]{2}",  { (s:String) in return .terminalSymbol(.AnyKeyword(s)) } ), // For Sizes
        ("[A-Z][A-Z0-9][A-Z0-9\\-\\:]*",    { (s:String) in return .terminalSymbol(.AnyKeyword(s)) }),
        ("£[0-9./-]*",                      { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9]mm",                         { (s:String) in return .terminalSymbol(.Width(s)) } ),
        ("[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}",  { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("[0-9]+",                          { (r:String) in return .terminalSymbol(.NumericLiteral((r as NSString).intValue)) }),
        ("[A-Za-z][a-zA-Z0-9\\-]*",         { (s:String) in return .terminalSymbol(.Identifier(s)) }),

    ]
}

// Note for Amount, Width, Date only a single Regex is needed so we can recognise one in the grammere and generate the correct token




