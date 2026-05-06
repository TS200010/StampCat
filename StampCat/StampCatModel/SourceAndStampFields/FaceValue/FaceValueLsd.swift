//
//  FaceValueLsd.swift
//  StampCat
//
//  Created by Anthony Stanners on 18/04/2023.
//

import Foundation

struct lsdValue: Equatable, Codable, Hashable {
    
    var pounds: Int = 0
    var shillings: Int = 0
    var pence: Int = 0
    var halfPenny: Bool = false
}

extension lsdValue {
    init( s: String ) /*throws*/ {
        var sIn = s

        var numWIP: Int = 0
        var char: Character = " "

        enum charStates {
            case isDigit
            case isSlash
            case isDash
            case isPoundSign
            case isPenceSign
            case isIllegalChar
            case isEndOfInput
        }
        
        enum lsdProgressStates {
            case processingL
            case processingS
            case processingD
        }
        
        func assignCharState( ch: Character )->charStates {
            if char >= "0" && char <= "9" { return .isDigit }
            if char == "/" { return .isSlash }
            if char == "-" { return .isDash }
            if char == "£" { return .isPoundSign }
            if char == "d" { return .isPenceSign }
            return .isIllegalChar
        }
        
        func assignAccumulatedValue() -> Void {
            switch lsdState {
            case .processingL:
                pounds = numWIP
                lsdState = .processingS
            case .processingS:
                shillings = numWIP
                lsdState = .processingD
            case .processingD:
                pence = numWIP
            }
            numWIP = 0
        }
        
        var state: charStates
        // We start assuming that we are processing just shillings and pence.
        // Only if we find a £ do we revert to processing pounds
        var lsdState: lsdProgressStates = .processingS

        if sIn=="1/2d" {
            // its a halfpenny so just process it
            halfPenny = true
            return
        }
        repeat {
            if sIn.count == 0{
                char = " "
                state = .isEndOfInput
            } else {
                char = sIn.removeFirst()
                state = assignCharState(ch: char)
            }
            switch state {
            case .isPoundSign:
                lsdState = .processingL
                break
            case .isDigit:
                numWIP = numWIP*10 + (Int(String(char)) ?? 0)
            case .isDash:
                numWIP = 0 // Should be 0 already
            case .isSlash:
                assignAccumulatedValue()
            case .isPenceSign:
                // Whatever we have been accumulating is pence
                lsdState = .processingD
            case .isIllegalChar:
                // FIXME: Better Error Handling needed
                // Should not be a Fatal Error try 1/2d decimal to provoke error
                // Errors occur trying to create lsd with decimal...?
                let s1 = "Invalid value at this character: \(char)\(sIn)"
                StampCatApp.gGlobalAlert.publish( alert: s1, type: .error)
            case .isEndOfInput:
                assignAccumulatedValue()
            }
        } while !(state == .isEndOfInput)
    }
}
