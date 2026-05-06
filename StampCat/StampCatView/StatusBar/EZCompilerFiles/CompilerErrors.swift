//
//  CompilerErrors.swift
//
//  Created by Anthony Stanners on 03/09/2022.
//

import Foundation

enum CompilerError : Error {
    case CouldNotReadFile( String )
    case CouldNotReadResource ( String )
    case CurrencyNotSet( String )
    case DidNotGetURLForResource ( String )
    case DidNotGetURLForFile ( String )
    case DidNotCompile( String )
    case FatalError1( String )
    case FatalError2( String )
    case FatalError3( String )
    case FatalError4( String )
    case FatalError5( String )
    case FatalError6( String )
    case FatalError7( String )
    case FatalError8( String )
    case FatalError9( String )
    case FatalError10( String )
    case NoTokenFoundUnexpectedly( String )
    case NotImplemented( String )
    case NoSourceRecords( String )
    case ParserError( String )
    case ParserErrorRuleNotFound ( String )
    case PhosphorWidthInvalid( String )
    case phTypeHadNoValue(String)
    case ProductionNotFound( String )
    case RuleHasNoProductions( String )
    case SemanticActionNotFound( String )
    case SemanticsError( String )
    case StampGrammerCouldNotBeCreated( String )
    case StampSourceNotCreated( String )
    case SourceLayoutError( String )
    case ValueError( String )
}
