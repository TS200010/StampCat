//
//  GrammerTokenList.swift
//  StampCat
//
//  Created by Anthony Stanners on 11/09/2024.
//

import Foundation

struct StampSourceGrammerTokenList : TokenListTraits {
    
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
        ("[A-Z](?=\\s|$|#|:)",    { (s:String) in return .terminalSymbol(.AnyKeyword(s)) }),
        ("£[0-9./-]*",                      { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9]mm",                         { (s:String) in return .terminalSymbol(.Width(s)) } ),
        ("[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}",  { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("[0-9]+",                          { (r:String) in return .terminalSymbol(.NumericLiteral((r as NSString).intValue)) }),
        ("[A-Za-z][a-zA-Z0-9\\&\\-]*",        { (s:String) in return .terminalSymbol(.Identifier(s)) }),
        
    ]
}

    // Note for Amount, Width, Date only a single Regex is needed so we can recognise one in the grammer and generate the correct token


