//
//  SimpleCompilerGlobals.swift
//  SimpleCompiler
//
//  Created by Anthony Stanners on 12/09/2024.
//

import Foundation

var gRegexTrace = false
var gLexerTrace = false
var gParserTrace = false
var gSemanticsTrace = false
var gCompilerTrace = false
var gDumpCompilerOutput = false


// MARK: GLOBAL DEBUG FUNCTIONS ONLY COMPILED FOR DEBUG
//       WIll be optimised out in release builds

func lexerTrace( s: String ){
#if DEBUG
    if gLexerTrace { print( s ) }
#endif
}

func parserTrace( s: String ){
#if DEBUG
    if gParserTrace { print( s ) }
#endif
}

func semanticsTrace( s: String ){
#if DEBUG
    if gSemanticsTrace { print( s ) }
#endif
}

func compilerTrace( s: String ){
#if DEBUG
    if gCompilerTrace { print( s ) }
#endif
}


