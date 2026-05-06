//
//  SemAnalyser.swift
//
//  Created by Anthony Stanners on 30/09/2022.
//

import Foundation

protocol SemAnalyser{
    var  myCompiler: Compiler? {get set}
    var  semActions: [String: ( ) throws ->Void ] {get set}
    func getTargetAsConstructed()->CompilerConstructable?
    func setCompiler( compiler: Compiler )->Void
    func semDispatch( name: String ) throws -> Void
}

extension SemAnalyser{
    func semDispatch( name: String ) throws -> Void {
        semanticsTrace( s:"SEM:------------------------ \(#function) dispatching \( name )" )
        if let semActionToCall = semActions[ name ] {
            try semActionToCall( )
        } else {
            let s: String = "FATAL ERROR 05: semAction \(name) not found\n"
            StampCatApp.gGlobalAlert.publish( alert: s, type: .fatalError)
            throw CompilerError.FatalError5( s )
        }
//        myCompiler!.dumpSemStack()
    }
}
