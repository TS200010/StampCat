//
//  StampsDB Tokens.swift
//  StampCat
//
//  Created by Anthony Stanners on 06/04/2023.
//

import Foundation

struct StampSourceCompilerTokenList : TokenListTraits {
    var tokens: [(String, (String) -> Token? )] = [
        ("#",                               { _          in return .terminalSymbol(.LineComment) }),
        ("::=",                             { _          in return .terminalSymbol(.ProductionEquals) }),
        (":",                               { _          in return .terminalSymbol(.EndOfProduction) }),
        ("END-OF-ENTRIES",                  { _          in return .terminalSymbol(.EndOfEntries) }),
        ("\"([^\"]+)\"",                    { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
        ("“([^”]+)”",                       { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
        ("\\u201C([^\"]+)\\u201D",          { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
        ("[0-9]mm",                         { (s:String) in return .terminalSymbol(.Width(s)) } ),
        ("[0-9].[0-9]mm",                   { (s:String) in return .terminalSymbol(.Width(s)) } ),
        ("1[0-9].[0-9]mm",                  { (s:String) in return .terminalSymbol(.Width(s)) } ),
        ("[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}",  { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("[0-9]{2}-[A-Z]{1}[a-z]{2}-(?:[0-9]{4}|[0-9]{2})",
                                            { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("[A-Z]{1}[a-z]{2}-(?:[0-9]{4}|[0-9]{2})",       { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("1[89][0-9]{2}",                      { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("2[01][0-9]{2}",                      { (s:String) in return .terminalSymbol(.Date(s)) } ),
        ("[A-Z][A-Za-z][0-9]{2}x[0-9]{2}",  { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // Sizes
        ("PERF[0-9]{2}x([0-9]){2}E*",       { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // For Perfs
        ("P[0-9]{2}x([0-9]){2}E*",          { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // For Perfs
        ("[0-9]B",                          { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // For Ph Bands
        ("S-[0-9]{6}(?=\\s|$|#)",           { (s:String) in return .terminalSymbol(.Identifier(s)) }), // For Machin source IDs
        ("[A-Za-z][a-z][a-zA-Z0-9\\&\\-]*", { (s:String) in return .terminalSymbol(.Identifier(s)) }),
        ("[A-Z][A-Z0-9][A-Z0-9\\-\\:]*",    { (s:String) in return .terminalSymbol(.ExactKeyword(s)) }),
        ("[A-Z](?=\\s|$|#|:)",              { (s:String) in return .terminalSymbol(.ExactKeyword(s)) }),
        ("£[0-9./-]*",                      { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9]{1,2} 1/2p",                 { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("1/2d",                            { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("1/2p",                            { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9-]{1,2}/[0-9-]{1,2}",         { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9]{1,2}d",                     { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9]{1,2}p",                     { (s:String) in return .terminalSymbol(.Amount(s)) } ),
        ("[0-9]+",                          { (r:String) in return .terminalSymbol(.NumericLiteral((r as NSString).intValue)) }),
        
        
    ]
}

//struct StampSourceCompilerTokenList : TokenListTraits {
//    var tokens: [(String, (String) -> Token? )] = [
//        ("#",                               { _          in return .terminalSymbol(.LineComment) }),
//        ("::=",                             { _          in return .terminalSymbol(.ProductionEquals) }),
//        (":",                               { _          in return .terminalSymbol(.EndOfProduction) }),
//        ("END-OF-ENTRIES",                  { _          in return .terminalSymbol(.EndOfEntries) }),
//        ("\"([^\"]+)\"",                    { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
//        ("“([^”]+)”",                       { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
//        ("\\u201C([^\"]+)\\u201D",          { (s:String) in return .terminalSymbol(.StringLiteral(s)) } ),
//        ("[0-9]mm",                         { (s:String) in return .terminalSymbol(.Width(s)) } ),
//        ("[0-9].[0-9]mm",                   { (s:String) in return .terminalSymbol(.Width(s)) } ),
//        ("[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}",  { (s:String) in return .terminalSymbol(.Date(s)) } ),
//        ("[A-Z][A-Za-z][0-9]{2}x[0-9]{2}",  { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // Sizes
//        ("PERF[0-9]{2}x[0-9]{2}E*",       { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // For Perfs
//        ("P[0-9]{2}x[0-9]{2}E*",            { (s:String) in return .terminalSymbol(.ExactKeyword(s)) } ), // For Perfs
//        ("[A-Za-z][a-z][a-zA-Z0-9\\-\\.]*",    { (s:String) in return .terminalSymbol(.Identifier(s)) }),
////        ("[A-Za-z][a-z][a-zA-Z0-9\\-]*",    { (s:String) in return .terminalSymbol(.Identifier(s)) }),
//        ("[A-Z][A-Z0-9][A-Z0-9\\-\\:]*",    { (s:String) in return .terminalSymbol(.ExactKeyword(s)) }),
//        ("£[0-9./-]*",                      { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("[0-9]{1,2} 1/2p",                 { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("1/2d",                            { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("1/2p",                            { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("[0-9-]{1,2}/[0-9-]{1,2}",         { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("[0-9]{1,2}d",                     { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("[0-9]{1,2}p",                     { (s:String) in return .terminalSymbol(.Amount(s)) } ),
//        ("[0-9]+",                          { (r:String) in return .terminalSymbol(.NumericLiteral((r as NSString).intValue)) }),
//
//    
//    ]
//}
